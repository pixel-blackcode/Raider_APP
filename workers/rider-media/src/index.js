// Worker « rider-media » : photos de Rider Group stockées dans Cloudflare R2.
//
// Le Worker ne détient aucun secret. Chaque requête porte le jeton de session
// Supabase de l'utilisateur ; le Worker le transmet aux fonctions SQL
// media_* (migration 20261205000000_media_r2.sql), qui vérifient le jeton et
// appliquent les mêmes règles que les politiques Storage d'origine.
//
//   GET    /o/<bucket>/<chemin>   lire une photo
//   PUT    /o/<bucket>/<chemin>   envoyer une photo (corps = image)
//   POST   /delete                {bucket, paths[]}  supprimer
//   POST   /list                  {bucket, folder}   contenu d'un dossier
//   GET    /health

const BUCKETS = new Set([
  'avatars', 'club-media', 'post-media', 'listing-media', 'ride-media',
  'event-media', 'shop-media', 'garage-media', 'message-media',
]);
const MAX_BYTES = 5 * 1024 * 1024;
const AUTH_TTL_MS = 2 * 60 * 1000;
const AUTH_CACHE_MAX = 5000;

const CORS = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Methods': 'GET, PUT, POST, OPTIONS',
  'Access-Control-Allow-Headers': 'Authorization, Content-Type, apikey',
  'Access-Control-Expose-Headers': 'ETag',
  'Access-Control-Max-Age': '86400',
};

// Décisions de lecture récentes (par instance du Worker) : évite d'appeler
// Supabase pour chaque affichage d'une même photo.
const authCache = new Map();

export default {
  async fetch(request, env) {
    try {
      return await handle(request, env);
    } catch (error) {
      console.error('rider-media', error && error.stack ? error.stack : error);
      return json({ code: 'unknown' }, 500);
    }
  },
};

export async function handle(request, env) {
  const url = new URL(request.url);
  if (request.method === 'OPTIONS') {
    return new Response(null, { status: 204, headers: CORS });
  }
  if (url.pathname === '/health') {
    return json({ ok: true });
  }

  const auth = request.headers.get('Authorization') || '';
  if (!/^Bearer [\w.-]+$/.test(auth)) {
    return json({ code: 'not_authenticated' }, 401);
  }

  if (url.pathname.startsWith('/o/')) {
    const target = parseObjectPath(url.pathname);
    if (!target) return json({ code: 'not_found' }, 404);
    if (request.method === 'GET' || request.method === 'HEAD') {
      return read(request, env, auth, target);
    }
    if (request.method === 'PUT') {
      return upload(request, env, auth, target);
    }
    return json({ code: 'method_not_allowed' }, 405);
  }

  if (request.method === 'POST' && url.pathname === '/delete') {
    const body = await readJson(request);
    if (!body || !BUCKETS.has(body.bucket) || !Array.isArray(body.paths)
        || body.paths.length > 100 || !body.paths.every(validPath)) {
      return json({ code: 'invalid_input' }, 400);
    }
    const res = await rpc(env, auth, 'media_delete',
      { p_bucket: body.bucket, p_names: body.paths });
    if (!res.ok) return rpcError(res);
    const deleted = res.data || [];
    if (deleted.length) {
      await env.MEDIA.delete(deleted.map((p) => `${body.bucket}/${p}`));
      for (const p of deleted) forget(body.bucket, p);
    }
    return json({ deleted });
  }

  if (request.method === 'POST' && url.pathname === '/list') {
    const body = await readJson(request);
    if (!body || !BUCKETS.has(body.bucket) || !validPath(body.folder)) {
      return json({ code: 'invalid_input' }, 400);
    }
    const res = await rpc(env, auth, 'media_list_folder',
      { p_bucket: body.bucket, p_folder: body.folder });
    if (!res.ok) return rpcError(res);
    return json({ paths: res.data || [] });
  }

  return json({ code: 'not_found' }, 404);
}

async function read(request, env, auth, { bucket, path }) {
  const source = await readSource(env, auth, bucket, path);
  if (source instanceof Response) return source;
  if (source === 'r2') {
    const object = await env.MEDIA.get(`${bucket}/${path}`, {
      onlyIf: request.headers,
    });
    if (!object) return json({ code: 'not_found' }, 404);
    const headers = new Headers(CORS);
    object.writeHttpMetadata(headers);
    headers.set('ETag', object.httpEtag);
    // Chemins uniques (horodatés) : le contenu ne change jamais.
    headers.set('Cache-Control', 'private, max-age=31536000, immutable');
    if (!('body' in object) || object.body === undefined) {
      return new Response(null, { status: 304, headers });
    }
    return new Response(request.method === 'HEAD' ? null : object.body, { headers });
  }
  // Ancien fichier encore dans Supabase Storage : relayé tel quel, Supabase
  // applique ses propres règles d'accès.
  const legacy = await fetch(
    `${env.SUPABASE_URL}/storage/v1/object/authenticated/${bucket}/${encodePath(path)}`,
    { headers: { Authorization: auth, apikey: env.SUPABASE_KEY } },
  );
  const headers = new Headers(CORS);
  for (const h of ['Content-Type', 'Content-Length', 'ETag']) {
    const v = legacy.headers.get(h);
    if (v) headers.set(h, v);
  }
  if (legacy.ok) headers.set('Cache-Control', 'private, max-age=86400');
  const status = legacy.ok ? 200 : legacy.status === 400 ? 404 : legacy.status;
  return new Response(legacy.ok && request.method !== 'HEAD' ? legacy.body : null,
    { status, headers });
}

async function readSource(env, auth, bucket, path) {
  const key = `${await sha256(auth)}:${bucket}/${path}`;
  const hit = authCache.get(key);
  if (hit && hit.expires > Date.now()) return hit.source;
  const res = await rpc(env, auth, 'media_read_source',
    { p_bucket: bucket, p_name: path });
  if (!res.ok) return rpcError(res);
  const source = res.data;
  if (source !== 'r2' && source !== 'supabase') {
    return json({ code: 'not_allowed' }, 403);
  }
  if (authCache.size >= AUTH_CACHE_MAX) authCache.clear();
  authCache.set(key, { source, expires: Date.now() + AUTH_TTL_MS });
  return source;
}

function forget(bucket, path) {
  const suffix = `:${bucket}/${path}`;
  for (const key of authCache.keys()) {
    if (key.endsWith(suffix)) authCache.delete(key);
  }
}

async function upload(request, env, auth, { bucket, path }) {
  const declared = Number(request.headers.get('Content-Length') || '0');
  if (declared > MAX_BYTES) return json({ code: 'image_too_large' }, 413);
  const mime = (request.headers.get('Content-Type') || '').split(';')[0].trim().toLowerCase();
  const bytes = new Uint8Array(await request.arrayBuffer());
  if (bytes.length === 0) return json({ code: 'invalid_input' }, 400);
  if (bytes.length > MAX_BYTES) return json({ code: 'image_too_large' }, 413);
  if (sniff(bytes) !== mime) return json({ code: 'unsupported_image' }, 415);

  const begin = await rpc(env, auth, 'media_begin_upload', {
    p_bucket: bucket, p_name: path, p_size: bytes.length, p_mime: mime,
  });
  if (!begin.ok) return rpcError(begin);
  try {
    await env.MEDIA.put(`${bucket}/${path}`, bytes, {
      httpMetadata: { contentType: mime, cacheControl: 'private, max-age=31536000, immutable' },
    });
  } catch (error) {
    await rpc(env, auth, 'media_abort_upload', { p_bucket: bucket, p_name: path });
    throw error;
  }
  return json({ path }, 201);
}

// Type réel d'après les premiers octets (le nom de fichier ne suffit pas).
export function sniff(b) {
  if (b.length >= 3 && b[0] === 0xff && b[1] === 0xd8 && b[2] === 0xff) return 'image/jpeg';
  if (b.length >= 8 && b[0] === 0x89 && b[1] === 0x50 && b[2] === 0x4e && b[3] === 0x47
      && b[4] === 0x0d && b[5] === 0x0a && b[6] === 0x1a && b[7] === 0x0a) return 'image/png';
  if (b.length >= 12 && ascii(b, 0, 4) === 'RIFF' && ascii(b, 8, 12) === 'WEBP') return 'image/webp';
  return null;
}

function ascii(b, from, to) {
  return String.fromCharCode(...b.slice(from, to));
}

export function parseObjectPath(pathname) {
  const parts = pathname.slice(3).split('/');
  const bucket = parts.shift();
  if (!BUCKETS.has(bucket) || parts.length === 0) return null;
  let path;
  try {
    path = parts.map(decodeURIComponent).join('/');
  } catch {
    return null;
  }
  return validPath(path) ? { bucket, path } : null;
}

function validPath(p) {
  return typeof p === 'string' && p.length > 0 && p.length <= 512
    && !p.startsWith('/') && !p.includes('..') && !p.includes('\\')
    && !p.split('/').some((s) => s === '' || s === '.')
    // eslint-disable-next-line no-control-regex
    && !/[\x00-\x1f\x7f]/.test(p);
}

function encodePath(p) {
  return p.split('/').map(encodeURIComponent).join('/');
}

async function rpc(env, auth, fn, args) {
  const res = await fetch(`${env.SUPABASE_URL}/rest/v1/rpc/${fn}`, {
    method: 'POST',
    headers: {
      apikey: env.SUPABASE_KEY,
      Authorization: auth,
      'Content-Type': 'application/json',
      Accept: 'application/json',
    },
    body: JSON.stringify(args),
  });
  const text = await res.text();
  let data = null;
  if (text) {
    try {
      data = JSON.parse(text);
    } catch {
      data = text;
    }
  }
  return { ok: res.ok, status: res.status, data };
}

function rpcError(res) {
  const d = res.data && typeof res.data === 'object' ? res.data : {};
  if (res.status === 401 || d.code === 'PGRST301' || d.code === 'PGRST303') {
    return json({ code: 'not_authenticated' }, 401);
  }
  if (d.code === 'P0001' && typeof d.message === 'string') {
    const status = d.message === 'not_allowed' ? 403
      : d.message === 'image_too_large' ? 413
      : d.message === 'unsupported_image' ? 415 : 400;
    return json({ code: d.message }, status);
  }
  if (d.code === '42501') return json({ code: 'not_allowed' }, 403);
  console.error('rider-media rpc', res.status, JSON.stringify(d));
  return json({ code: 'unknown' }, 502);
}

async function readJson(request) {
  try {
    return await request.json();
  } catch {
    return null;
  }
}

async function sha256(text) {
  const digest = await crypto.subtle.digest('SHA-256', new TextEncoder().encode(text));
  return [...new Uint8Array(digest)].map((x) => x.toString(16).padStart(2, '0')).join('');
}

function json(body, status = 200) {
  return new Response(JSON.stringify(body), {
    status,
    headers: { ...CORS, 'Content-Type': 'application/json; charset=utf-8' },
  });
}
