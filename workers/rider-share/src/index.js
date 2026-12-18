// Worker « rider-share » : liens partagés de Rider Group (D-84).
//
// https://go.ridergroup.app/c/<id>  club
// https://go.ridergroup.app/b/<id>  balade
// https://go.ridergroup.app/p/<id>  publication
//
// * Android avec l'application : le lien l'ouvre directement (App Links,
//   /.well-known/assetlinks.json ci-dessous).
// * Sinon : petite page avec l'aperçu, « Ouvrir dans l'application »,
//   « Continuer sur le web » et « Télécharger ».
// * WhatsApp, Facebook… lisent les balises og:* de cette page pour la vignette
//   (titre, texte, photo servie par /i/<type>/<id>).
//
// Aucun secret : la fonction SQL public.share_preview (clé publique) ne décrit
// que le contenu public ; un contenu privé ne révèle rien.
//
//   GET /c|b|p/<id>         page d'aperçu
//   GET /i/c|b|p/<id>       photo de la vignette (ou image Rider Group)
//   GET /.well-known/assetlinks.json
//   GET /health

const KINDS = { c: 'club', b: 'ride', p: 'post' };
const ROUTES = { club: '/clubs/', ride: '/balades/', post: '/publications/' };
const UUID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;
const PREVIEW_TTL = 300;
const IMAGE_MAX_BYTES = 5 * 1024 * 1024;
const DIFFICULTY = { easy: 'Facile', moderate: 'Modérée', hard: 'Difficile', expert: 'Expert' };

export default {
  async fetch(request, env, ctx) {
    try {
      return await handle(request, env, ctx);
    } catch (error) {
      console.error('rider-share', error && error.stack ? error.stack : error);
      return page(env, errorPage(env), 500);
    }
  },
};

export async function handle(request, env, ctx) {
  const url = new URL(request.url);
  if (request.method !== 'GET' && request.method !== 'HEAD') {
    return new Response('Méthode non autorisée', { status: 405, headers: { Allow: 'GET, HEAD' } });
  }
  const site = siteUrl(env);

  if (url.pathname === '/health') return json({ ok: true });
  if (url.pathname === '/.well-known/assetlinks.json') return assetLinks(env);
  if (url.pathname === '/' || url.pathname === '') {
    return Response.redirect(`${site}/telecharger`, 302);
  }
  if (url.pathname === '/robots.txt') {
    return new Response('User-agent: *\nDisallow: /i/\n', { headers: { 'Content-Type': 'text/plain' } });
  }

  const target = parseSharePath(url.pathname);
  if (!target) return page(env, notFoundPage(env), 404);

  if (target.image) {
    return image(env, ctx, target);
  }
  const preview = await loadPreview(env, ctx, target);
  if (preview === undefined) return page(env, errorPage(env), 502);
  const html = previewPage(env, url, target, preview);
  return page(env, html, 200, preview && !preview.private ? PREVIEW_TTL : 60);
}

/// '/c/<id>' → {kind:'club', id}, '/i/c/<id>' → {…, image:true}.
export function parseSharePath(pathname) {
  const parts = pathname.replace(/\/+$/, '').split('/').filter(Boolean);
  let image = false;
  if (parts[0] === 'i') {
    image = true;
    parts.shift();
  }
  if (parts.length !== 2) return null;
  const kind = KINDS[parts[0]];
  if (!kind || !UUID.test(parts[1])) return null;
  return { kind, letter: parts[0], id: parts[1].toLowerCase(), image };
}

/// Route de l'application pour un contenu partagé.
export function appRoute(target) {
  return `${ROUTES[target.kind]}${target.id}`;
}

async function loadPreview(env, ctx, target) {
  const cache = globalThis.caches ? caches.default : null;
  const key = new Request(`https://cache.rider-share/preview/${target.kind}/${target.id}`);
  if (cache) {
    const hit = await cache.match(key);
    if (hit) return hit.json();
  }
  const res = await fetch(`${env.SUPABASE_URL}/rest/v1/rpc/share_preview`, {
    method: 'POST',
    headers: {
      apikey: env.SUPABASE_KEY,
      Authorization: `Bearer ${env.SUPABASE_KEY}`,
      'Content-Type': 'application/json',
      Accept: 'application/json',
    },
    body: JSON.stringify({ p_kind: target.kind, p_id: target.id }),
  });
  if (!res.ok) {
    console.error('rider-share rpc', res.status, await res.text());
    return undefined;
  }
  const data = await res.json();
  const preview = data && typeof data === 'object' ? data : { kind: target.kind, private: true };
  if (cache && ctx) {
    const ttl = preview.private ? 60 : PREVIEW_TTL;
    ctx.waitUntil(cache.put(key, new Response(JSON.stringify(preview), {
      headers: { 'Content-Type': 'application/json', 'Cache-Control': `max-age=${ttl}` },
    })));
  }
  return preview;
}

async function image(env, ctx, target) {
  const fallback = () => Response.redirect(`${siteUrl(env)}/img/partage.png`, 302);
  const preview = await loadPreview(env, ctx, target);
  if (!preview || preview.private || !preview.image_bucket || !validPath(preview.image_path)) {
    return fallback();
  }
  const object = await env.MEDIA.get(`${preview.image_bucket}/${preview.image_path}`);
  if (!object || (object.size && object.size > IMAGE_MAX_BYTES)) return fallback();
  const headers = new Headers();
  object.writeHttpMetadata(headers);
  headers.set('Cache-Control', `public, max-age=${PREVIEW_TTL}`);
  headers.set('X-Content-Type-Options', 'nosniff');
  return new Response(object.body, { headers });
}

function assetLinks(env) {
  const fingerprints = String(env.ANDROID_CERT_SHA256 || '')
    .split(',').map((s) => s.trim().toUpperCase()).filter((s) => /^([0-9A-F]{2}:){31}[0-9A-F]{2}$/.test(s));
  const body = fingerprints.length === 0 ? [] : [{
    relation: ['delegate_permission/common.handle_all_urls'],
    target: {
      namespace: 'android_app',
      package_name: env.ANDROID_PACKAGE || 'com.ridergroup.rider_group',
      sha256_cert_fingerprints: fingerprints,
    },
  }];
  return json(body, 200, { 'Cache-Control': 'public, max-age=3600' });
}

// ---------------------------------------------------------------------------
// Pages HTML
// ---------------------------------------------------------------------------

export function describe(preview, target) {
  if (!preview || preview.private) {
    const what = { club: 'Club privé', ride: 'Balade réservée', post: 'Publication réservée' }[target.kind];
    const why = {
      club: 'Ce club est privé. Inscris-toi sur Rider Group pour demander à le rejoindre.',
      ride: 'Cette balade est réservée à ses participants ou aux membres d\'un club.',
      post: 'Cette publication est réservée aux membres d\'un club, ou n\'est plus disponible.',
    }[target.kind];
    return { label: what, title: 'Rider Group', text: why, facts: [], shareTitle: `${what} sur Rider Group` };
  }
  if (preview.kind === 'club') {
    const facts = [];
    if (preview.city) facts.push(preview.city);
    if (typeof preview.member_count === 'number') {
      facts.push(`${preview.member_count} membre${preview.member_count > 1 ? 's' : ''}`);
    }
    if (preview.verified) facts.push('Club vérifié');
    return {
      label: 'Club de motards',
      title: preview.title,
      text: preview.description || `Rejoins le club ${preview.title} sur Rider Group.`,
      facts,
      shareTitle: `${preview.title} · club Rider Group`,
      cta: 'Rejoindre le club',
    };
  }
  if (preview.kind === 'ride') {
    const facts = [];
    const when = formatDate(preview.starts_at, preview.timezone);
    if (when) facts.push(when);
    if (preview.start_label && preview.destination_label) {
      facts.push(`${preview.start_label} → ${preview.destination_label}`);
    }
    if (preview.distance_km) facts.push(`${Math.round(Number(preview.distance_km))} km`);
    if (DIFFICULTY[preview.difficulty]) facts.push(`Difficulté : ${DIFFICULTY[preview.difficulty]}`);
    if (preview.club_name) facts.push(`Club : ${preview.club_name}`);
    const state = { cancelled: 'Balade annulée', finished: 'Balade terminée', expired: 'Balade passée' }[preview.status];
    return {
      label: state || 'Balade à moto',
      title: preview.title,
      text: preview.description || `Balade au départ de ${preview.city || 'Kinshasa'}. Rejoins le convoi sur Rider Group.`,
      facts,
      shareTitle: `${preview.title} · balade Rider Group`,
      cta: state ? 'Voir la balade' : 'Participer à la balade',
    };
  }
  return {
    label: preview.club_name ? `Publication · ${preview.club_name}` : 'Publication',
    title: preview.title,
    text: preview.description || 'Une publication sur Rider Group.',
    facts: [],
    shareTitle: `${preview.title} sur Rider Group`,
    cta: 'Voir la publication',
  };
}

function previewPage(env, url, target, preview) {
  const site = siteUrl(env);
  const d = describe(preview, target);
  const route = appRoute(target);
  const webLink = `${site}/app/#${route}`;
  const canonical = `${url.origin}/${target.letter}/${target.id}`;
  const img = `${url.origin}/i/${target.letter}/${target.id}`;
  const pkg = env.ANDROID_PACKAGE || 'com.ridergroup.rider_group';
  const intent = `intent://${url.host}/${target.letter}/${target.id}#Intent;scheme=https;package=${pkg};`
    + `S.browser_fallback_url=${encodeURIComponent(`${site}/telecharger`)};end`;
  const description = clip(d.text, 180);
  const facts = d.facts.map((f) => `<li>${esc(f)}</li>`).join('');
  return `<!doctype html>
<html lang="fr">
<head>
<meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1, viewport-fit=cover">
<title>${esc(d.shareTitle)}</title>
<meta name="description" content="${esc(description)}">
<meta name="theme-color" content="#14213D">
<link rel="canonical" href="${esc(canonical)}">
<meta property="og:type" content="website">
<meta property="og:site_name" content="Rider Group">
<meta property="og:locale" content="fr_FR">
<meta property="og:title" content="${esc(d.shareTitle)}">
<meta property="og:description" content="${esc(description)}">
<meta property="og:url" content="${esc(canonical)}">
<meta property="og:image" content="${esc(img)}">
<meta property="og:image:alt" content="${esc(d.title)}">
<meta name="twitter:card" content="summary_large_image">
<meta name="robots" content="${preview && !preview.private ? 'noindex' : 'noindex, nofollow'}">
<link rel="icon" href="${esc(site)}/logo_mark.png">
<style>${STYLE}</style>
</head>
<body>
<main class="wrap">
  <a class="brand" href="${esc(site)}/telecharger"><img src="${esc(site)}/logo_mark.png" width="36" height="36" alt="">Rider Group</a>
  <article class="card">
    <div class="photo"><img src="${esc(img)}" alt="" loading="eager"></div>
    <div class="body">
      <p class="label">${esc(d.label)}</p>
      <h1>${esc(d.title)}</h1>
      ${facts ? `<ul class="facts">${facts}</ul>` : ''}
      <p class="text">${esc(clip(d.text, 300))}</p>
    </div>
  </article>
  <div class="actions">
    <a class="btn btn-main" id="open-app" href="${esc(intent)}" hidden>Ouvrir dans l'application</a>
    <a class="btn btn-main" id="open-web" href="${esc(webLink)}">${esc(d.cta || 'Ouvrir Rider Group')}</a>
    <a class="btn btn-alt" href="${esc(site)}/telecharger">Télécharger l'application</a>
  </div>
  <p class="note">Rider Group : balades, clubs, convoi et SOS pour les motards. Gratuit.</p>
</main>
<script>
(function () {
  var ua = navigator.userAgent || '';
  if (/Android/i.test(ua)) {
    document.getElementById('open-app').hidden = false;
    var web = document.getElementById('open-web');
    web.className = 'btn btn-alt';
    web.textContent = 'Continuer sur le web';
  }
})();
</script>
</body>
</html>`;
}

function notFoundPage(env) {
  return simplePage(env, 'Lien introuvable',
    'Ce lien Rider Group n\'est pas valide. Il a peut-être été mal copié.');
}

function errorPage(env) {
  return simplePage(env, 'Un instant…',
    'Rider Group ne répond pas pour le moment. Réessaie dans quelques minutes.');
}

function simplePage(env, title, text) {
  const site = siteUrl(env);
  return `<!doctype html>
<html lang="fr"><head><meta charset="utf-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>${esc(title)} · Rider Group</title><meta name="robots" content="noindex">
<style>${STYLE}</style></head>
<body><main class="wrap">
<a class="brand" href="${esc(site)}/telecharger"><img src="${esc(site)}/logo_mark.png" width="36" height="36" alt="">Rider Group</a>
<article class="card"><div class="body"><h1>${esc(title)}</h1><p class="text">${esc(text)}</p></div></article>
<div class="actions"><a class="btn btn-main" href="${esc(site)}/telecharger">Découvrir Rider Group</a></div>
</main></body></html>`;
}

const STYLE = `
:root{--marine:#14213D;--brand:#C2410C;--brand-2:#EA580C;--text:#1D1F24;--muted:#4A4F5C;--bg:#F3F4F7;--card:#fff;--line:#E3E6EC}
*{box-sizing:border-box}html{-webkit-text-size-adjust:100%}
body{margin:0;min-height:100vh;background:radial-gradient(120% 60% at 85% 0%,#2A3D6B 0%,var(--marine) 60%) fixed;color:var(--text);
font:16px/1.5 Inter,system-ui,-apple-system,"Segoe UI",Roboto,sans-serif}
.wrap{max-width:520px;margin:0 auto;padding:20px 16px 32px}
.brand{display:flex;align-items:center;gap:10px;color:#fff;font-weight:700;font-size:18px;text-decoration:none;margin-bottom:18px}
.brand img{border-radius:10px}
.card{background:var(--card);border-radius:20px;overflow:hidden;box-shadow:0 18px 40px rgba(0,0,0,.35)}
.photo{aspect-ratio:1.91/1;background:#1D2D52}
.photo img{width:100%;height:100%;object-fit:cover;display:block}
.body{padding:18px 20px 20px}
.label{margin:0 0 4px;font-size:13px;font-weight:700;letter-spacing:.6px;text-transform:uppercase;color:var(--brand)}
h1{margin:0 0 10px;font-size:26px;line-height:1.15;overflow-wrap:anywhere}
.facts{list-style:none;margin:0 0 12px;padding:0;display:flex;flex-wrap:wrap;gap:6px}
.facts li{background:#FFF7ED;color:#9A3412;border-radius:999px;padding:3px 10px;font-size:14px;font-weight:600}
.text{margin:0;color:var(--muted);white-space:pre-line;overflow-wrap:anywhere}
.actions{display:flex;flex-direction:column;gap:12px;margin-top:20px}
.btn{display:flex;align-items:center;justify-content:center;min-height:54px;padding:0 20px;border-radius:14px;
font-weight:700;font-size:17px;text-decoration:none;text-align:center}
.btn[hidden]{display:none}
.btn-main{background:var(--brand);color:#fff;box-shadow:0 8px 24px rgba(194,65,12,.35)}
.btn-main:hover{background:var(--brand-2)}
.btn-alt{background:#fff;color:var(--marine)}
.note{color:#C3CADB;font-size:14px;text-align:center;margin:18px 0 0}
`;

// ---------------------------------------------------------------------------
// Outils
// ---------------------------------------------------------------------------

export function esc(value) {
  return String(value ?? '').replace(/[&<>"']/g, (c) => ({
    '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', '\'': '&#39;',
  })[c]);
}

function clip(text, max) {
  const s = String(text || '').replace(/\s+/g, ' ').trim();
  return s.length <= max ? s : `${s.slice(0, max - 1).trimEnd()}…`;
}

export function formatDate(iso, timeZone) {
  if (!iso) return '';
  const date = new Date(iso);
  if (Number.isNaN(date.getTime())) return '';
  const opts = { weekday: 'long', day: 'numeric', month: 'long', hour: '2-digit', minute: '2-digit' };
  try {
    return new Intl.DateTimeFormat('fr-FR', { ...opts, timeZone: timeZone || 'Africa/Kinshasa' }).format(date);
  } catch {
    return new Intl.DateTimeFormat('fr-FR', { ...opts, timeZone: 'Africa/Kinshasa' }).format(date);
  }
}

function validPath(p) {
  return typeof p === 'string' && p.length > 0 && p.length <= 512
    && !p.startsWith('/') && !p.includes('..') && !p.includes('\\');
}

function siteUrl(env) {
  return String(env.SITE_URL || 'https://ridergroup.app').replace(/\/+$/, '');
}

function page(env, html, status = 200, maxAge = 0) {
  return new Response(html, {
    status,
    headers: {
      'Content-Type': 'text/html; charset=utf-8',
      'Cache-Control': maxAge ? `public, max-age=${maxAge}` : 'no-store',
      'X-Content-Type-Options': 'nosniff',
      'Referrer-Policy': 'strict-origin-when-cross-origin',
      'Content-Security-Policy': "default-src 'none'; img-src 'self' https:; style-src 'unsafe-inline'; "
        + "script-src 'unsafe-inline'; base-uri 'none'; form-action 'none'; frame-ancestors 'none'",
    },
  });
}

function json(body, status = 200, extra = {}) {
  return new Response(JSON.stringify(body), {
    status,
    headers: { 'Content-Type': 'application/json; charset=utf-8', ...extra },
  });
}
