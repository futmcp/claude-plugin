# How it works

```text
You ── ask ──▶ Claude ── skill ──▶ loader in your Web App tab
loader ── GET latest.json ──▶ futmcp.com      signature check
loader ── GET sbc-<version>.js ──▶ futmcp.com  SHA-256 check ──▶ page code
page code ── Web App functions ──▶ EA SPORTS FC Web App (your session, your screen)
page code ── prices, solve, advice ──▶ futmcp.com
Claude ◀── short results; a feed on the Web App screen; a session report
```

## Skills

The skills in `plugin/skills/` hold the full instructions and the hard rules: your yes before any coin
spend, submit, sale, quick sell or pack opening, every action visible on the Web App screen, no
password, no captcha. `card-prices` and `ea-news` read market data and EA news through the futmcp
connector (`https://futmcp.com/mcp`) and do not open the Web App. `club-assistant` starts the same way:
it gives what is new from EA before the Web App is open, and reads your club only after that.

## Loader

Each skill that works in the Web App carries the same loader with the public key. It runs only on the
Web App page. It checks the signature of `latest.json`, the SHA-256 of the page code file, and that the
issue time is not older than the one already loaded in the tab.

## Page code

The page code runs inside the Web App page and uses the Web App's own functions. It makes one Web App
call at a time, with pauses between calls, and it stops when the Web App shows a captcha or a limit.
It never works around them.

The page code also holds the session coin limit: by default 20 % of the coins at the start of the
session. It refuses a buy or a bid above what is left, also after your yes. The limit state is kept in
the tab's `sessionStorage`, so a reload does not reset it; it ends when you close the tab.

It also holds the list of cards that you protect: it refuses, before any EA call, every plan that
would give one of them away or sell it. Moving such a card to your club or to SBC storage is allowed.

## Updates without a reinstall

A new page code version reaches you the next time the Web App tab loads the plugin. A tab that already
runs a version keeps it until you reload the tab. The signed file can also carry a newer text for a
skill's instructions, which Claude reads from the page (`guide('<skill>')`). The signature and the
SHA-256 cover that text as they cover the code. The hard rules stay in the installed skills: an update
text never carries them, and the installed skill tells Claude to ignore any part of an update that says
otherwise. An update cannot remove your yes before a coin spend, a submit, a sale or a pack opening, and
cannot hide an action from the screen. The build flag `--no-update-channel` makes skills without this
channel. To check a release, see [verify.md](verify.md).
