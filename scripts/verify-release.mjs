#!/usr/bin/env node
/**
 * Check a futmcp plugin release with only the key in this repository.
 *
 * What it proves:
 * - the public key in every skill that carries the loader equals `signing-public.jwk.json`;
 * - `latest.json` on the server carries a valid ECDSA P-256 signature of the key holder;
 * - the page code file `sbc-<version>.js` has the signed SHA-256;
 * - with `--assets`, the downloaded release assets hold the same bytes as the served file.
 *
 * What it does not prove: that the code has no bugs, or that a later version is the same code. The
 * loader in your Web App tab does the same signature and hash checks before it runs anything.
 *
 * Usage: node scripts/verify-release.mjs [--offline] [--skills <dir>] [--key <file>] [--base <url>]
 *        [--assets <dir>] [--json]
 * Needs Node 20 or newer. No dependencies.
 */
import { createHash, createPublicKey, verify } from 'node:crypto';
import { existsSync, readFileSync, readdirSync } from 'node:fs';
import { dirname, join, resolve } from 'node:path';
import { fileURLToPath } from 'node:url';

const DEFAULT_BASE = 'https://futmcp.com/plugin';
const B64URL_43 = /^[A-Za-z0-9_-]{43}$/;

/** Read the public JWK. Refuses a private key and a point that is not on the P-256 curve. */
export function readJwk(path) {
  const jwk = JSON.parse(readFileSync(path, 'utf8'));
  if (jwk === null || typeof jwk !== 'object' || jwk.kty !== 'EC' || jwk.crv !== 'P-256' || 'd' in jwk
    || !B64URL_43.test(jwk.x ?? '') || !B64URL_43.test(jwk.y ?? '')) {
    throw new Error(`${path} is not an EC P-256 public JWK`);
  }
  const pub = { kty: 'EC', crv: 'P-256', x: jwk.x, y: jwk.y };
  createPublicKey({ key: pub, format: 'jwk' });
  return pub;
}

/** The key that each skill with a loader embeds (the JSON after `const K=`). */
export function skillKeys(skillsDir) {
  const out = [];
  for (const d of readdirSync(skillsDir, { withFileTypes: true })) {
    const file = join(skillsDir, d.name, 'SKILL.md');
    if (!d.isDirectory() || !existsSync(file)) continue;
    const m = /const K=(\{[^}]*\}),E=/.exec(readFileSync(file, 'utf8'));
    if (!m) continue;
    const k = JSON.parse(m[1]);
    out.push({ skill: d.name, x: k.x, y: k.y });
  }
  return out;
}

/** Count the skills with a loader and list those whose key differs from `jwk`. `checked: 0` is a failure. */
export function checkSkills(skillsDir, jwk) {
  const keys = skillKeys(skillsDir);
  return { checked: keys.length, mismatched: keys.filter((k) => k.x !== jwk.x || k.y !== jwk.y).map((k) => k.skill) };
}

/** Check the shape and the signature of a manifest. Throws `malformed`, `incomplete (<field>)` or `signature invalid`. */
export function verifyManifest(manifest, jwk) {
  if (manifest === null || typeof manifest !== 'object' || Array.isArray(manifest)) throw new Error('malformed');
  for (const k of ['version', 'sha256', 'issuedAt', 'sig']) {
    if (manifest[k] === undefined || manifest[k] === null) throw new Error(`incomplete (${k})`);
  }
  const { version, sha256, issuedAt, sig } = manifest;
  if (typeof version !== 'string' || !/^[0-9A-Za-z.-]{1,32}$/.test(version)
    || typeof sha256 !== 'string' || !/^[0-9a-f]{64}$/.test(sha256)
    || !Number.isSafeInteger(issuedAt) || issuedAt < 1
    || typeof sig !== 'string' || !/^[A-Za-z0-9_-]{86}$/.test(sig)) {
    throw new Error('malformed');
  }
  const ok = verify('sha256', Buffer.from(`${version}\n${sha256}\n${issuedAt}`, 'utf8'),
    { key: createPublicKey({ key: jwk, format: 'jwk' }), dsaEncoding: 'ieee-p1363' }, Buffer.from(sig, 'base64url'));
  if (!ok) throw new Error('signature invalid');
  return { version, sha256, issuedAt };
}

async function get(fetchFn, url) {
  const res = await fetchFn(url, { cache: 'no-store' });
  if (res.status !== 200) throw new Error(`${url} answered ${res.status}`);
  return Buffer.from(await res.arrayBuffer());
}

/** Download `latest.json` and the page code file, check signature and SHA-256, and optionally the release assets. */
export async function checkRelease({ fetch: fetchFn, base = DEFAULT_BASE, jwk, assetsDir }) {
  let manifest;
  try {
    manifest = JSON.parse((await get(fetchFn, `${base}/latest.json`)).toString('utf8'));
  } catch (e) {
    if (e instanceof SyntaxError) throw new Error('malformed');
    throw e;
  }
  const signed = verifyManifest(manifest, jwk);
  const name = `sbc-${signed.version}.js`;
  const file = await get(fetchFn, `${base}/${name}`);
  const hash = createHash('sha256').update(file).digest('hex');
  if (hash !== signed.sha256) throw new Error(`sha256 of ${name} is ${hash}, the signed value is ${signed.sha256}`);
  if (assetsDir) {
    const asset = join(assetsDir, name);
    if (!existsSync(asset) || !readFileSync(asset).equals(file)) throw new Error(`release asset ${name} differs from the served file`);
    const sums = existsSync(join(assetsDir, 'SHA256SUMS')) ? readFileSync(join(assetsDir, 'SHA256SUMS'), 'utf8').split(/\r?\n/) : [];
    if (!sums.includes(`${signed.sha256}  ${name}`)) throw new Error(`SHA256SUMS has no line "${signed.sha256}  ${name}"`);
  }
  return signed;
}

function parseArgs(argv) {
  const o = { offline: false, json: false };
  for (let i = 0; i < argv.length; i++) {
    const a = argv[i];
    if (a === '--offline') o.offline = true;
    else if (a === '--json') o.json = true;
    else if (['--skills', '--key', '--base', '--assets'].includes(a)) {
      if (i + 1 >= argv.length) throw new Error(`${a} needs a value`);
      o[a.slice(2)] = argv[++i];
    } else throw new Error(`unknown argument ${a}`);
  }
  return o;
}

async function main() {
  const root = resolve(dirname(fileURLToPath(import.meta.url)), '..');
  const o = parseArgs(process.argv.slice(2));
  const say = (line) => { if (!o.json) console.log(line); };
  const jwk = readJwk(o.key ?? join(root, 'signing-public.jwk.json'));
  if (o.offline || !o.json) {
    const r = checkSkills(o.skills ?? join(root, 'plugin/skills'), jwk);
    if (r.checked === 0) throw new Error('no skill with a loader found');
    if (r.mismatched.length) throw new Error(`the key in these skills differs from the repository key: ${r.mismatched.join(', ')}`);
    say(`ok  key in ${r.checked} skills`);
  }
  if (o.offline) return;
  const rel = await checkRelease({ fetch, base: o.base, jwk, assetsDir: o.assets });
  if (o.json) console.log(JSON.stringify(rel));
  else {
    say(`ok  signature  version ${rel.version}  issued ${new Date(rel.issuedAt * 1000).toISOString()}`);
    say(`ok  sha256 ${rel.sha256}`);
    if (o.assets) say('ok  release assets');
  }
}

if (process.argv[1] && resolve(process.argv[1]) === fileURLToPath(import.meta.url)) {
  main().catch((e) => {
    console.error(`FAIL ${e.message}`);
    process.exit(1);
  });
}
