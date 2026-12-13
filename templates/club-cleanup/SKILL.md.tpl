---
name: club-cleanup
description: Clean up the user's EA FC Ultimate Team club in the EA Web App for coins now - which club and squad players are worth selling right now (price falling, at the top of its week, best hour), which SBCs to do, expired lots, sold lots and packs - with one question for all of it. Use when the user opens a conversation about their own club (run it first), asks what to sell now, to clean up the club, or how to make coins from their club.
---

# Club cleanup: coins now from the EA FC club

The page code that runs in the Web App updates itself: futmcp.com names the current version in a signed file,
and the bootstrap below runs a version only when that file carries a valid signature of the plugin's key. This
skill holds the instructions; the page code gives functions and data.

## When to use this skill

Use it first in a conversation about the user's own club, and when he asks what to sell now, to clean up his club,
or how to make coins from it. It reads the club and the active squad, shows the gain in one line, asks once, then
sells, does the SBCs and opens the packs he picked.
It needs the FUTMCP connector (market prices from futmcp.com; no sign-in) and a browser: in Claude, Claude in Chrome or the built-in browser; else the futmcp-browser tools (`open`, `resize`, `run_js`, `screenshot`), which use the user's own Chrome or Edge, or the FUTMCP browser after the user agrees to download it. The page code
runs inside the EA Web App and works with the club of the logged-in account.

## Steps of this task

1. Do the "Start" steps below, then "Check the page".
2. Do the cleanup, as the "Club cleanup: sell now, SBCs to do" section below says.
3. The sale follows `reference/sell.md` (steps 5–6); the SBCs and packs follow `reference/plan.md`.

A page answer may name a file `reference/<name>.md`: read that file of this skill. The rules of an SBC solve are in
`reference/solve.md`, the rules of a one-click SBC in `reference/oneclick.md`.

{{PART:cleanup}}

{{PART:where}}

{{CORE}}