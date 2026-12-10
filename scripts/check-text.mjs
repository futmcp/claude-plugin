/**
 * Text check of the public repository: finds things that must not be in a public file.
 *
 * Rules: Cyrillic letters, IPv4 and IPv6 addresses, e-mail addresses (except the two of the project),
 * home directory paths and session links. A binary file is allowed only at an explicit path, each with a check of its
 * format (`BINARY_ALLOWED`: the plugin icon, the browser server file and its bundle, the app icon); any other file
 * must be valid UTF-8 text. It checks the path
 * of every file and the text of every text file. CI runs it on every push (`node scripts/check-text.mjs`). It has no dependencies:
 * only Node.js built-ins.
 *
 * As a library: `checkText(path, text, rules)` returns findings, `inspectFile(path, bytes)` decides how a
 * file is read (text, the allowed PNG, or refused). As a command: it checks every file of `git ls-files` in the current directory,
 * prints `path:line: rule: match` and exits with 1 on any finding.
 */
import { execFileSync } from 'node:child_process';
import { readFileSync } from 'node:fs';
import { pathToFileURL } from 'node:url';
import { inflateRawSync } from 'node:zlib';

/** The only addresses that may appear in a public file: the support address and the fixed author address. */
const MAIL_ALLOWED = new Set(['support@futmcp.com', '361503344+futmcp@users.noreply.github.com']);

/** An IPv4 literal right after `v` or the word `version` (optional space, `=` or `:`) is a version number, not an address. */
const VERSION_BEFORE = /(?:\bv|\bversion[\s=:]*)$/i;

const H = '[0-9A-Fa-f]{1,4}';
const IPV6 = new RegExp(
  `(?<!\\w)(?:(?:${H}:){7}${H}|(?:${H}:){1,7}:|(?:${H}:){1,6}:${H}|(?:${H}:){1,5}(?::${H}){1,2}|(?:${H}:){1,4}(?::${H}){1,3}|(?:${H}:){1,3}(?::${H}){1,4}|(?:${H}:){1,2}(?::${H}){1,5}|${H}:(?::${H}){1,6}|:(?::${H}){1,7}|::)(?![\\w:])`,
);

/** @type {{ id: string, re: RegExp, allow?: (match: string, ctx: { line: string, index: number }) => boolean }[]} */
export const RULES = [
  { id: 'invisible', re: /[\p{Cf}\u034F\uFE00-\uFE0F\u{E0100}-\u{E01EF}]/u },
  { id: 'cyrillic', re: /[\u0400-\u052F\u2DE0-\u2DFF\uA640-\uA69F]/u },
  {
    id: 'ipv4',
    re: /(?<![\d.])(?:(?:25[0-5]|2[0-4]\d|1\d\d|[1-9]?\d)\.){3}(?:25[0-5]|2[0-4]\d|1\d\d|[1-9]?\d)(?!\.?\d)/,
    allow: (_match, ctx) => VERSION_BEFORE.test(ctx.line.slice(0, ctx.index)),
  },
  { id: 'ipv6', re: IPV6, allow: (match) => match === '::1' || match === '::' },
  {
    id: 'mail',
    // The last label must hold a letter, so `name@2.1.337` (a package pin) is not an address.
    re: /[A-Za-z0-9._%+-]+@[A-Za-z0-9-]+(?:\.[A-Za-z0-9-]+)*\.[A-Za-z][A-Za-z0-9-]*/,
    allow: (match) => MAIL_ALLOWED.has(match),
  },
  { id: 'home-path', re: /\/Users\/|\/home\/[A-Za-z]|[A-Za-z]:\\Users\\/ },
  { id: 'session-link', re: /claude\.ai\/code\/session/ },
];

/**
 * @typedef {{ path: string, line: number, rule: string, match: string }} Finding
 */

/**
 * Findings of `rules` in one text. Line 0 is the path itself, lines 1.. are lines of the text. At most one finding per rule and line.
 * @param {string} path
 * @param {string} text
 * @param {typeof RULES} [rules]
 * @returns {Finding[]}
 */
export function checkText(path, text, rules = RULES) {
  /** @type {Finding[]} */
  const out = [];
  const scan = (line, s) => {
    for (const rule of rules) {
      const re = new RegExp(rule.re.source, rule.re.flags.includes('g') ? rule.re.flags : `${rule.re.flags}g`);
      for (const m of s.matchAll(re)) {
        if (rule.allow?.(m[0], { line: s, index: m.index })) continue;
        out.push({ path, line, rule: rule.id, match: m[0] });
        break; // one finding per rule and line keeps the report short (a Russian word is one finding, not one per letter)
      }
    }
  };
  scan(0, path);
  text.split(/\r?\n/).forEach((l, i) => scan(i + 1, l));
  return out;
}

/**
 * The only binary files a public repository may hold, by exact path, each with the format it must have. An absent
 * file is fine. `png`: the plugin icon (Claude: `.claude-plugin/icon.png`; ChatGPT: `assets/icon.png`). `macho`: the browser server file, a universal macOS file for arm64 and x86_64. `pe`: the Windows server file of ChatGPT (x86-64).
 * `mcpb`: the Claude bundle of that file, a zip of exactly `manifest.json` and `server/futmcp-browser`. `icns`: the
 * app icon of the futmcp browser.
 */
export const BINARY_ALLOWED = new Map([
  ['plugin/.claude-plugin/icon.png', 'png'],
  ['plugin/assets/icon.png', 'png'],
  ['plugin/browser/futmcp-browser', 'macho'],
  ['plugin/browser/futmcp-browser.exe', 'pe'],
  ['browser-plugin/.claude-plugin/icon.png', 'png'],
  ['browser-plugin/futmcp-browser.mcpb', 'mcpb'],
  ['assets/app.icns', 'icns'],
]);

/** The only PNG chunk types an allowed binary may carry: no text, EXIF, profile or time chunks. */
const PNG_CHUNKS = new Set(['IHDR', 'PLTE', 'IDAT', 'IEND', 'tRNS', 'gAMA', 'sRGB', 'pHYs', 'cHRM', 'sBIT', 'bKGD']);
const PNG_SIGNATURE = [0x89, 0x50, 0x4e, 0x47, 0x0d, 0x0a, 0x1a, 0x0a];

/** Why `buf` is not a plain PNG (signature, closed chunk set, IHDR first, IEND last, no trailing data), or null. */
function pngProblem(buf) {
  if (buf.length < 8 || PNG_SIGNATURE.some((b, i) => buf[i] !== b)) return 'not a PNG (bad signature)';
  let pos = 8;
  let first = true;
  while (pos < buf.length) {
    if (pos + 12 > buf.length) return 'PNG chunk is cut off';
    const len = buf.readUInt32BE(pos);
    const type = buf.toString('latin1', pos + 4, pos + 8);
    if (!PNG_CHUNKS.has(type)) return `PNG chunk ${JSON.stringify(type)} is not allowed (only ${[...PNG_CHUNKS].join(', ')})`;
    if (first && type !== 'IHDR') return 'PNG does not start with IHDR';
    first = false;
    pos += 12 + len;
    if (pos > buf.length) return 'PNG chunk is cut off';
    if (type === 'IEND') return pos === buf.length ? null : 'data after the PNG IEND chunk';
  }
  return 'PNG has no IEND chunk';
}

/** Control characters other than tab, line feed and carriage return: text never needs them, UTF-16 without a BOM shows as them. */
const CONTROL = /[\x00-\x08\x0B\x0C\x0E-\x1F\x7F-\x9F]/;
const UTF8 = new TextDecoder('utf-8', { fatal: true, ignoreBOM: true });

/** CPU types of a universal macOS file of the browser server: exactly arm64 and x86_64. */
const MACHO_CPUS = [0x0100000c, 0x01000007];

/** Why `buf` is not a universal macOS file for arm64 and x86_64, or null. */
function machoProblem(buf) {
  if (buf.length < 8 || buf.readUInt32BE(0) !== 0xcafebabe) return 'not a universal macOS file (bad magic)';
  const n = buf.readUInt32BE(4);
  if (n !== MACHO_CPUS.length || buf.length < 8 + 20 * n) return `a universal macOS file with ${n} CPU types, not ${MACHO_CPUS.length}`;
  const cpus = Array.from({ length: n }, (_, i) => buf.readUInt32BE(8 + 20 * i)).sort();
  return cpus.join() === [...MACHO_CPUS].sort().join() ? null : 'a universal macOS file without exactly arm64 and x86_64';
}

/** Why `buf` is not a macOS icon file (magic `icns`, the length field equal to the file size), or null. */
function icnsProblem(buf) {
  if (buf.length < 8 || buf.toString('latin1', 0, 4) !== 'icns') return 'not an icns file (bad magic)';
  return buf.readUInt32BE(4) === buf.length ? null : 'icns length field differs from the file size';
}

/** The entries of a zip without a comment: `{ name, data }` from the central directory, inflated. Throws on anything else. */
function unzipEntries(buf) {
  const end = buf.length - 22;
  if (end < 0 || buf.readUInt32LE(end) !== 0x06054b50) throw new Error('not a zip without a comment');
  const count = buf.readUInt16LE(end + 10);
  let pos = buf.readUInt32LE(end + 16);
  const out = [];
  for (let i = 0; i < count; i++) {
    if (buf.readUInt32LE(pos) !== 0x02014b50) throw new Error('bad zip central directory');
    const method = buf.readUInt16LE(pos + 10);
    const packed = buf.readUInt32LE(pos + 20);
    const size = buf.readUInt32LE(pos + 24);
    const nameLen = buf.readUInt16LE(pos + 28);
    const local = buf.readUInt32LE(pos + 42);
    const name = buf.toString('utf8', pos + 46, pos + 46 + nameLen);
    pos += 46 + nameLen + buf.readUInt16LE(pos + 30) + buf.readUInt16LE(pos + 32);
    if (buf.readUInt32LE(local) !== 0x04034b50) throw new Error(`bad zip local header of ${name}`);
    const start = local + 30 + buf.readUInt16LE(local + 26) + buf.readUInt16LE(local + 28);
    const comp = buf.subarray(start, start + packed);
    let data;
    if (method === 0) data = comp;
    else if (method === 8) data = inflateRawSync(comp);
    else throw new Error(`zip method ${method} of ${name}`);
    if (data.length !== size) throw new Error(`zip size of ${name} differs`);
    out.push({ name, data });
  }
  return out;
}

/** The four entries of the Claude bundle of the browser server: the icon, the manifest, the macOS file and the Windows file. */
const MCPB_ENTRIES = ['icon.png', 'manifest.json', 'server/futmcp-browser', 'server/futmcp-browser.exe'];

/** Why `buf` is not a Windows x64 executable (MZ header, PE signature, machine AMD64), or null. */
function peProblem(buf) {
  if (buf.length < 64 || buf.toString('latin1', 0, 2) !== 'MZ') return 'not a Windows executable (bad magic)';
  const pe = buf.readUInt32LE(60);
  if (buf.length < pe + 6 || buf.toString('latin1', pe, pe + 4) !== 'PE\0\0') return 'not a Windows executable (no PE header)';
  return buf.readUInt16LE(pe + 4) === 0x8664 ? null : 'a Windows executable that is not x64';
}

/**
 * Check the bundle: exactly `icon.png` (a PNG), `manifest.json` (text, with `server.entry_point` = the server file and the Windows command in
 * `platform_overrides.win32`), the server file (a universal macOS file) and `server/futmcp-browser.exe` (Windows x64).
 * Returns `{ problem }` or `{ manifest, server }` (the manifest text, for the text rules; both server files, for the home rule).
 */
function mcpbCheck(buf) {
  let entries;
  try {
    entries = unzipEntries(buf);
  } catch (e) {
    return { problem: `bundle: ${e instanceof Error ? e.message : e}` };
  }
  const names = entries.map((e) => e.name).sort();
  if (names.join('\n') !== MCPB_ENTRIES.join('\n')) return { problem: `bundle entries [${names.join(', ')}], not [${MCPB_ENTRIES.join(', ')}]` };
  const get = (n) => entries.find((e) => e.name === n).data;
  if (get('icon.png').toString('latin1', 0, 8) !== '\x89PNG\r\n\x1a\n') return { problem: 'bundle icon.png is not a PNG' };
  const server = machoProblem(get('server/futmcp-browser'));
  if (server) return { problem: `bundle server file: ${server}` };
  const win = peProblem(get('server/futmcp-browser.exe'));
  if (win) return { problem: `bundle Windows server file: ${win}` };
  let manifest;
  try {
    manifest = UTF8.decode(get('manifest.json'));
    const m = JSON.parse(manifest);
    if (m?.server?.entry_point !== 'server/futmcp-browser') return { problem: 'bundle manifest: server.entry_point is not server/futmcp-browser' };
    if (m?.server?.mcp_config?.platform_overrides?.win32?.command !== '${__dirname}/server/futmcp-browser.exe') return { problem: 'bundle manifest: the win32 command is not ${__dirname}/server/futmcp-browser.exe' };
  } catch {
    return { problem: 'bundle manifest is not JSON text' };
  }
  return { manifest, server: Buffer.concat([get('server/futmcp-browser'), get('server/futmcp-browser.exe')]) };
}

/** The rules over the bytes of the server file: only the home path (a build without -trimpath carries the builder's paths). */
const HOME_RULE = RULES.filter((r) => r.id === 'home-path');

/**
 * How a file is checked. A file is exported as binary only when its exact path is in `BINARY_ALLOWED` and it has
 * the format named there. Every other file must be text: valid UTF-8, no zero byte, no control character.
 * Anything else is a finding with rule `binary`. The pixels of an allowed image cannot be checked here: a person
 * looks at the picture. The bytes of the server file, alone or inside the bundle, go through the home path rule only
 * (a build with -trimpath holds no builder path) and come back as `binaryText`; the text rules read the manifest of
 * the bundle. BROWSER.md and a rebuild from the
 * futmcp/browser source vouch for the rest.
 * @returns {{ kind: 'text' | 'image' | 'binary' | 'refused', text: string, rules: typeof RULES, findings: Finding[] }}
 */
export function inspectFile(path, bytes) {
  const buf = Buffer.from(bytes);
  const refuse = (match) => ({ kind: 'refused', text: '', rules: RULES, findings: [{ path, line: 0, rule: 'binary', match }] });
  if (/(?:^|\/)\.DS_Store$/.test(path)) return refuse('.DS_Store');
  const kind = BINARY_ALLOWED.get(path);
  if (kind === 'png' || kind === 'icns') {
    const problem = kind === 'png' ? pngProblem(buf) : icnsProblem(buf);
    return problem ? refuse(problem) : { kind: 'image', text: '', rules: RULES, findings: [] };
  }
  // The server file, alone or inside the bundle: its bytes as Latin-1 go through the home path rule here; `binaryText`
  // gives them to other checks (the private names and paths of the export).
  const serverBytes = (server) => {
    const binaryText = server.toString('latin1');
    return { binaryText, findings: checkText(path, binaryText, HOME_RULE).map((x) => ({ ...x, line: 0 })) };
  };
  if (kind === 'macho') {
    const problem = machoProblem(buf);
    return problem ? refuse(problem) : { kind: 'binary', text: '', rules: RULES, ...serverBytes(buf) };
  }
  if (kind === 'pe') {
    const problem = peProblem(buf);
    return problem ? refuse(problem) : { kind: 'binary', text: '', rules: RULES, ...serverBytes(buf) };
  }
  if (kind === 'mcpb') {
    const r = mcpbCheck(buf);
    return r.problem ? refuse(r.problem) : { kind: 'binary', text: r.manifest, rules: RULES, ...serverBytes(r.server) };
  }
  if (buf.includes(0)) return refuse('file with a zero byte (a binary file is allowed only at an explicitly listed path)');
  let text;
  try {
    text = UTF8.decode(buf);
  } catch {
    return refuse('not valid UTF-8 text');
  }
  if (CONTROL.test(text)) return refuse('control characters in text (UTF-16 without a BOM?)');
  return { kind: 'text', text, rules: RULES, findings: [] };
}

/** A file is binary when a NUL byte is in its first 8000 bytes. */
export function isBinary(bytes) {
  const n = Math.min(bytes.length, 8000);
  for (let i = 0; i < n; i++) if (bytes[i] === 0) return true;
  return false;
}

function main() {
  const files = execFileSync('git', ['ls-files', '-z'], { encoding: 'utf8', maxBuffer: 1 << 28 })
    .split('\0')
    .filter(Boolean);
  let bad = 0;
  for (const f of files) {
    let bytes;
    try {
      bytes = readFileSync(f);
    } catch {
      continue; // listed but deleted in the work tree
    }
    const info = inspectFile(f, bytes);
    const found = [...info.findings, ...checkText(f, info.text, info.rules)];
    for (const x of found) {
      console.log(`${x.path}:${x.line}: ${x.rule}: ${x.match}`);
      bad++;
    }
  }
  if (bad > 0) process.exit(1);
  console.log(`check-text: ${files.length} files, no findings`);
}

if (process.argv[1] && import.meta.url === pathToFileURL(process.argv[1]).href) main();
