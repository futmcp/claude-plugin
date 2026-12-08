/**
 * Text check of the public repository: finds things that must not be in a public file.
 *
 * Rules: Cyrillic letters, IPv4 and IPv6 addresses, e-mail addresses (except the two of the project),
 * home directory paths and session links. A binary file is allowed only at an explicit path (the plugin icon, a plain PNG); any other file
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

/** The only binary files a public repository may hold, by exact path. An absent file is fine. */
export const BINARY_ALLOWED = new Set(['plugin/.claude-plugin/icon.png']);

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

/**
 * How a file is checked. A file is exported as binary only when its exact path is in `BINARY_ALLOWED` and it is
 * a PNG with plain chunks. Every other file must be text: valid UTF-8, no zero byte, no control character.
 * Anything else is a finding with rule `binary`. The pixels of an allowed PNG cannot be checked here: a person
 * looks at the picture.
 * @returns {{ kind: 'text' | 'image' | 'refused', text: string, rules: typeof RULES, findings: Finding[] }}
 */
export function inspectFile(path, bytes) {
  const buf = Buffer.from(bytes);
  const refuse = (match) => ({ kind: 'refused', text: '', rules: RULES, findings: [{ path, line: 0, rule: 'binary', match }] });
  if (/(?:^|\/)\.DS_Store$/.test(path)) return refuse('.DS_Store');
  if (BINARY_ALLOWED.has(path)) {
    const problem = pngProblem(buf);
    return problem ? refuse(problem) : { kind: 'image', text: '', rules: RULES, findings: [] };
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
