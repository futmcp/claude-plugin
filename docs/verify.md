# Verify a release

The page code and newer skill instructions reach you from futmcp.com without a reinstall. This page
shows how to check that what you get is what the key holder signed.

## What is signed

`https://futmcp.com/plugin/latest.json` names the version, the SHA-256 of the page code file and an
issue time, and carries an ECDSA P-256 signature over the text `version`, newline, `sha256`, newline,
`issuedAt`. The page code file `sbc-<version>.js` holds the code and the newer skill instructions that
the page returns to Claude. The signature and the SHA-256 therefore cover both.

The page code file is readable: it is not minified, and the names and the layout are those of the
bundler. The build removes all code comments from it. Text inside strings stays as it is.

The hard rules are not in the signed file. They are in the skills you installed: your yes before any
coin spend, submit, sale, quick sell or pack opening, and every action visible on the Web App screen.
An update cannot change them: the installed skill tells Claude to ignore any part of an update that says
otherwise.

## 1. The key in your skills equals the key in this repository

    node scripts/verify-release.mjs --offline

This checks that every skill in `plugin/skills/` that carries the loader embeds the key of
`signing-public.jwk.json`. To check your installed copy, add `--skills <folder of the installed plugin>/skills`
(Claude Code keeps installed plugins under `~/.claude/plugins/`).

## 2. The served release is signed and unchanged

    node scripts/verify-release.mjs

It downloads `latest.json`, checks the signature with `signing-public.jwk.json`, downloads
`sbc-<version>.js` and checks its SHA-256. It prints the version and the issue time.

## 3. The served file equals the GitHub Release asset

Each page code release has a GitHub Release with the tag `page-<version>` and the assets
`sbc-<version>.js`, `sbc-<version>.sha256`, `latest.json`, `SHA256SUMS` and the plugin zip.

    gh release download page-<version> -p 'sbc-*.js' -p SHA256SUMS -D assets
    node scripts/verify-release.mjs --assets assets

A scheduled job of this repository (`verify-live`) runs check 2 every day. When a `page-*`
release exists, it also runs check 3 and fails when the server serves a version that has no
tag here, or when the release bytes differ from the served file.

## Before and after the first page release

Before the first page release: checks 1 and 2 work. There is no `page-*` tag or GitHub Release
yet, so check 3 has nothing to compare; the daily job runs check 2 and ends with a notice that
no page release exists yet.

After the first page release: checks 1, 2 and 3 work, and the daily job runs checks 2 and 3.

## 4. Rebuild the page code

Not possible yet: the page code source comes in a later release. When it comes, the build removes
the code comments in the same way, so a rebuild must give the release file byte for byte.

## What the checks do not prove

- They prove that the code is the code that the key holder signed. They do not prove that it has no bugs.
- A later version can differ. The loader takes the newest signed version.
