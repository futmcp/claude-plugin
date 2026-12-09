# Changelog

This file lists the releases of the futmcp plugin. The format follows Keep a Changelog.
Plugin releases have the tag `futmcp--v<version>`. Page code releases have the tag `page-<version>`.

## [0.4.0] - 2026-12-09

### Changed
- On macOS the plugin opens the EA FC Web App in its own futmcp browser window, not in the built-in
  browser. The window has no tabs and shows as futmcp in the Dock.
- The first use downloads the futmcp browser once (about 180 MB). The skills say so and wait for it.
- Sign in to EA once more, in the new window. The login stays in `~/.futmcp` for later sessions.
- Where the app has no futmcp browser server (on Windows, or in a command-line host), the skills still
  use the built-in browser.

### Added
- `futmcp-browser.mcpb`: the local browser server of the plugin, one file that needs no Node. Its
  source is in the repository `futmcp/browser`; `BROWSER.md` gives its sha256 and how to check it.

## [0.3.0] - 2026-12-09

### Changed
- No setup questions at the first start. The skills start the task at once.
- No session coin limit. Each buy, bid, submit, listing, quick sell and pack opening still needs your
  yes, and the coins on your account are the only limit.
- Pack rewards: a slot below 75 in a tradeable pack is valued at the market price of a common card of
  that rating, not at 0.
- SBC advice: a challenge that you can fill from your club for 0 coins and with no buys is marked
  "do".
- The plan of the day keeps a free SBC whose reward cannot be valued yet. Its title says so.
- Upgrades: an upgrade, pack or pick set with an end time and a limited number of repeats gets the
  normal priority. Only a set with no end time or unlimited repeats comes last.

## [0.2.0] - 2026-12-08

### Added
- First public release of the plugin: ten skills, the skill templates and their shared parts, the
  public signing key, and a script that checks the signed release on futmcp.com.
- `club-assistant`: a short plan of what to do in your club today, in order, then each step with your
  yes. It starts with what is new from EA and what ends within 48 hours, before the Web App is open.
- `ea-news`: what is new from EA, what is live now and what ends within 48 hours, without the Web App.
- A session coin limit in the page code: by default 20 % of the coins at the start of the session.
  The page refuses a buy or a bid above what is left. A reload of the tab does not reset it.
- Three questions at the first start: the coin limit, the cards that are held back (85+, 87+ or a
  list of names), and the detail level.
- Protected cards in the page code: the page refuses every plan that would give a card you named
  away or sell it (an SBC fill, submit or one-click exchange, a buy run for an SBC whose squad holds
  one, a listing, a quick sell). The list holds item ids in the tab's `sessionStorage` until the tab
  closes.
- Every buy run for an SBC starts only with a quote of your answer, like every other buy, bid,
  submit, listing, quick sell and pack opening.
- The skills and the page code carry level 3. A skill of an older level stops before any EA action
  and asks you to update the plugin.
- A short digest of the last session in the browser, so the next session says what changed since then.
- An update channel: the signed page code file can carry a newer text of a skill's task. The hard
  rules stay in the installed skills. The build flag `--no-update-channel` makes skills without it.

### Changed
- The plugin was renamed from `futmcp-sbc` to `futmcp` before its first public release.
- One-click SBCs (a score target) are part of the `sbc` skill. The separate `one-click-sbc` skill is gone.
- All skill texts are in English.
