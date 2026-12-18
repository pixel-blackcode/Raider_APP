// Tests du Worker « rider-share » avec un faux R2 et un faux Supabase (node --test).
import { test, beforeEach } from 'node:test';
import assert from 'node:assert/strict';
import { handle, parseSharePath, appRoute, describe, esc, formatDate } from '../src/index.js';

const ID = '11111111-2222-4333-8444-555555555555';
let previews;
let calls;
let r2;

const env = () => ({
  MEDIA: r2,
  SUPABASE_URL: 'https://sb.test',
  SUPABASE_KEY: 'pub',
  SITE_URL: 'https://ridergroup.app',
  ANDROID_CERT_SHA256: '76:CC:BB:E7:92:F2:04:B8:99:9D:F5:2E:C1:E7:94:9B:85:91:E7:B8:D2:F3:28:4F:50:2A:FD:31:87:99:0F:29',
});
const get = (path) => handle(new Request(`https://go.ridergroup.app${path}`), env(), null);

beforeEach(() => {
  calls = [];
  previews = {};
  r2 = {
    store: new Map(),
    async get(key) {
      const o = this.store.get(key);
      if (!o) return null;
      return { body: o, size: o.length, writeHttpMetadata: (h) => h.set('Content-Type', 'image/jpeg') };
    },
  };
  globalThis.fetch = async (url, init) => {
    calls.push({ url, init });
    const args = JSON.parse(init.body);
    const data = previews[`${args.p_kind}:${args.p_id}`] ?? { kind: args.p_kind, private: true };
    return new Response(JSON.stringify(data), { status: 200 });
  };
});

test('chemins reconnus', () => {
  assert.deepEqual(parseSharePath(`/c/${ID}`), { kind: 'club', letter: 'c', id: ID, image: false });
  assert.equal(parseSharePath(`/b/${ID}/`).kind, 'ride');
  assert.equal(parseSharePath(`/i/p/${ID}`).image, true);
  assert.equal(parseSharePath('/c/pas-un-uuid'), null);
  assert.equal(parseSharePath(`/x/${ID}`), null);
  assert.equal(parseSharePath(`/c/${ID}/plus`), null);
  assert.equal(appRoute({ kind: 'ride', id: ID }), `/balades/${ID}`);
});

test('club public : vignette complète et liens vers l\'application', async () => {
  previews[`club:${ID}`] = { kind: 'club', title: 'Kin Riders', city: 'Kinshasa', member_count: 12,
    description: 'Sorties chaque samedi', verified: true };
  const res = await get(`/c/${ID}`);
  assert.equal(res.status, 200);
  const html = await res.text();
  assert.match(html, /<meta property="og:title" content="Kin Riders · club Rider Group">/);
  assert.match(html, new RegExp(`og:image" content="https://go.ridergroup.app/i/c/${ID}"`));
  assert.match(html, /12 membres/);
  assert.match(html, new RegExp(`https://ridergroup.app/app/#/clubs/${ID}`));
  assert.match(html, /package=com\.ridergroup\.rider_group/);
  assert.equal(calls[0].url, 'https://sb.test/rest/v1/rpc/share_preview');
  assert.equal(calls[0].init.headers.Authorization, 'Bearer pub');
});

test('contenu privé : aucun détail', async () => {
  const html = await (await get(`/c/${ID}`)).text();
  assert.match(html, /Club privé/);
  assert.doesNotMatch(html, /Kin Riders/);
});

test('le texte des membres est échappé', async () => {
  previews[`post:${ID}`] = { kind: 'post', title: '<script>alert(1)</script>', description: '"><img src=x onerror=alert(1)>' };
  const html = await (await get(`/p/${ID}`)).text();
  assert.doesNotMatch(html, /<script>alert/);
  assert.doesNotMatch(html, /<img src=x/);
  assert.match(html, /&lt;script&gt;/);
});

test('photo : servie depuis R2 si publique, sinon image Rider Group', async () => {
  previews[`ride:${ID}`] = { kind: 'ride', title: 'Zongo', image_bucket: 'ride-media', image_path: 'r1/cover.jpg' };
  r2.store.set('ride-media/r1/cover.jpg', new Uint8Array([0xff, 0xd8, 0xff]));
  const ok = await get(`/i/b/${ID}`);
  assert.equal(ok.status, 200);
  assert.equal(ok.headers.get('Content-Type'), 'image/jpeg');

  const missing = await get(`/i/c/${ID}`);
  assert.equal(missing.status, 302);
  assert.equal(missing.headers.get('Location'), 'https://ridergroup.app/img/partage.png');
});

test('chemin de photo douteux : refusé', async () => {
  previews[`ride:${ID}`] = { kind: 'ride', title: 'Zongo', image_bucket: 'ride-media', image_path: '../avatars/x.jpg' };
  const res = await get(`/i/b/${ID}`);
  assert.equal(res.status, 302);
});

test('assetlinks : empreinte de l\'application Android', async () => {
  const body = await (await get('/.well-known/assetlinks.json')).json();
  assert.equal(body[0].target.package_name, 'com.ridergroup.rider_group');
  assert.equal(body[0].target.sha256_cert_fingerprints.length, 1);
});

test('lien invalide : 404, racine : page de téléchargement', async () => {
  assert.equal((await get('/c/abc')).status, 404);
  const root = await get('/');
  assert.equal(root.status, 302);
  assert.equal(root.headers.get('Location'), 'https://ridergroup.app/telecharger');
});

test('Supabase indisponible : page d\'erreur', async () => {
  globalThis.fetch = async () => new Response('down', { status: 503 });
  assert.equal((await get(`/b/${ID}`)).status, 502);
});

test('balade : date, trajet et état', () => {
  const d = describe({ kind: 'ride', title: 'Zongo', starts_at: '2026-12-20T06:00:00Z', timezone: 'Africa/Kinshasa',
    start_label: 'Victoire', destination_label: 'Zongo', distance_km: 128.4, difficulty: 'hard', status: 'cancelled' },
  { kind: 'ride' });
  assert.equal(d.label, 'Balade annulée');
  assert.ok(d.facts.includes('Victoire → Zongo'));
  assert.ok(d.facts.includes('128 km'));
  assert.ok(d.facts.includes('Difficulté : Difficile'));
  assert.match(formatDate('2026-12-20T06:00:00Z', 'Africa/Kinshasa'), /20 décembre/);
  assert.equal(esc('a&b'), 'a&amp;b');
});
