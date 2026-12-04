// Tests du Worker avec un faux R2 et un faux Supabase (node --test).
import { test, beforeEach } from 'node:test';
import assert from 'node:assert/strict';
import { handle, sniff, parseObjectPath } from '../src/index.js';

const JPEG = new Uint8Array([0xff, 0xd8, 0xff, 0xe0, 1, 2, 3]);
const PNG = new Uint8Array([0x89, 0x50, 0x4e, 0x47, 0x0d, 0x0a, 0x1a, 0x0a, 0]);

class FakeR2 {
  constructor() { this.store = new Map(); }
  async put(key, bytes, opts) { this.store.set(key, { bytes, type: opts.httpMetadata.contentType }); }
  async get(key) {
    const o = this.store.get(key);
    if (!o) return null;
    return {
      body: o.bytes,
      httpEtag: '"e1"',
      writeHttpMetadata: (h) => h.set('Content-Type', o.type),
    };
  }
  async delete(keys) { for (const k of keys) this.store.delete(k); }
}

let calls;
let rules;
const env = () => ({ MEDIA: r2, SUPABASE_URL: 'https://sb.test', SUPABASE_KEY: 'pub' });
let r2;

beforeEach(() => {
  r2 = new FakeR2();
  calls = [];
  rules = {
    media_begin_upload: () => [204, ''],
    media_read_source: () => [200, '"r2"'],
    media_delete: (a) => [200, JSON.stringify(a.p_names.filter((p) => p.startsWith('u1/')))],
    media_list_folder: () => [200, '["u1/a.jpg"]'],
    media_abort_upload: () => [204, ''],
  };
  globalThis.fetch = async (url, init) => {
    calls.push({ url, init });
    const fn = url.split('/rpc/')[1];
    if (fn) {
      const [status, body] = rules[fn](JSON.parse(init.body));
      return new Response(body || null, { status });
    }
    return new Response(new Uint8Array([1, 2]), { status: 200, headers: { 'Content-Type': 'image/jpeg' } });
  };
});

const req = (method, path, { body, type, token = 'Bearer abc.def' } = {}) =>
  new Request(`https://w.test${path}`, {
    method,
    body,
    headers: { ...(token ? { Authorization: token } : {}), ...(type ? { 'Content-Type': type } : {}) },
  });

test('détection du type réel', () => {
  assert.equal(sniff(JPEG), 'image/jpeg');
  assert.equal(sniff(PNG), 'image/png');
  assert.equal(sniff(new TextEncoder().encode('RIFF1234WEBPxx')), 'image/webp');
  assert.equal(sniff(new TextEncoder().encode('<svg>')), null);
});

test('chemins invalides refusés', () => {
  assert.equal(parseObjectPath('/o/verification-docs/a.jpg'), null);
  assert.equal(parseObjectPath('/o/avatars/../x.jpg'), null);
  assert.equal(parseObjectPath('/o/avatars/a%2F..%2Fb'), null);
  assert.deepEqual(parseObjectPath('/o/avatars/u1/a%20b.jpg'), { bucket: 'avatars', path: 'u1/a b.jpg' });
});

test('sans jeton : 401', async () => {
  const res = await handle(req('GET', '/o/avatars/u1/a.jpg', { token: null }), env());
  assert.equal(res.status, 401);
});

test('envoi puis lecture depuis R2', async () => {
  let res = await handle(req('PUT', '/o/avatars/u1/a.jpg', { body: JPEG, type: 'image/jpeg' }), env());
  assert.equal(res.status, 201);
  assert.ok(r2.store.has('avatars/u1/a.jpg'));
  const begin = JSON.parse(calls[0].init.body);
  assert.deepEqual(begin, { p_bucket: 'avatars', p_name: 'u1/a.jpg', p_size: JPEG.length, p_mime: 'image/jpeg' });
  assert.equal(calls[0].init.headers.Authorization, 'Bearer abc.def');

  res = await handle(req('GET', '/o/avatars/u1/a.jpg'), env());
  assert.equal(res.status, 200);
  assert.equal(res.headers.get('Content-Type'), 'image/jpeg');
  assert.match(res.headers.get('Cache-Control'), /private/);
  assert.deepEqual(new Uint8Array(await res.arrayBuffer()), JPEG);
});

test('type déclaré différent du contenu : refusé', async () => {
  const res = await handle(req('PUT', '/o/avatars/u1/a.png', { body: JPEG, type: 'image/png' }), env());
  assert.equal(res.status, 415);
  assert.equal(r2.store.size, 0);
});

test('refus du serveur transmis', async () => {
  rules.media_begin_upload = () => [400, '{"code":"P0001","message":"not_allowed"}'];
  const res = await handle(req('PUT', '/o/avatars/u2/a.jpg', { body: JPEG, type: 'image/jpeg' }), env());
  assert.equal(res.status, 403);
  assert.deepEqual(await res.json(), { code: 'not_allowed' });
  assert.equal(r2.store.size, 0);
});

test('lecture refusée', async () => {
  rules.media_read_source = () => [200, 'null'];
  const res = await handle(req('GET', '/o/post-media/u2/p.jpg?x=1'), env());
  assert.equal(res.status, 403);
});

test('ancien fichier relayé depuis Supabase Storage', async () => {
  rules.media_read_source = () => [200, '"supabase"'];
  const res = await handle(req('GET', '/o/avatars/u1/old%20one.jpg'), env());
  assert.equal(res.status, 200);
  const last = calls.at(-1);
  assert.equal(last.url, 'https://sb.test/storage/v1/object/authenticated/avatars/u1/old%20one.jpg');
  assert.equal(last.init.headers.Authorization, 'Bearer abc.def');
});

test('suppression : seuls les fichiers autorisés', async () => {
  r2.store.set('avatars/u1/a.jpg', { bytes: JPEG, type: 'image/jpeg' });
  r2.store.set('avatars/u2/b.jpg', { bytes: JPEG, type: 'image/jpeg' });
  const res = await handle(req('POST', '/delete', {
    body: JSON.stringify({ bucket: 'avatars', paths: ['u1/a.jpg', 'u2/b.jpg'] }),
    type: 'application/json',
  }), env());
  assert.deepEqual(await res.json(), { deleted: ['u1/a.jpg'] });
  assert.ok(!r2.store.has('avatars/u1/a.jpg'));
  assert.ok(r2.store.has('avatars/u2/b.jpg'));
});

test('liste d\'un dossier', async () => {
  const res = await handle(req('POST', '/list', {
    body: JSON.stringify({ bucket: 'avatars', folder: 'u1' }), type: 'application/json',
  }), env());
  assert.deepEqual(await res.json(), { paths: ['u1/a.jpg'] });
});
