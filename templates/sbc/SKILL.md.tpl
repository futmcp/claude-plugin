---
name: sbc
description: Solve EA FC Squad Building Challenges (SBCs) from the user's own club at the lowest coin cost, squad SBCs and one-click SBCs with an Item Score target, fill the squad in the EA Web App, submit after the user's yes, and buy the missing cards. Use when the user asks to solve or submit an SBC, find the cheapest squad, do a one-click SBC or an SBC up to a points target, or buy the cards an SBC still needs.
---

# SBC solver for the EA FC Web App

The page code that runs in the Web App updates itself: futmcp.com names the current version in a signed file, and the
bootstrap below runs a version only when that file carries a valid signature of the plugin's key. This skill holds the
instructions; the page code gives functions and data.

## When to use this skill

Use it when the user wants to solve or submit an SBC, wants the cheapest squad for one, wants a one-click SBC (cards
exchanged for their Item Score up to a points target), or wants the missing cards bought on the EA Web App. It needs the FUTMCP connector (market prices from futmcp.com; no sign-in) and a browser: in Claude, Claude in Chrome or the built-in browser; else the futmcp-browser tools (`open`, `resize`, `run_js`, `screenshot`), which use the user's own Chrome or Edge, or the FUTMCP browser after the user agrees to download it. The page code runs inside the EA Web App and works with the club of the logged-in account.

## Steps of this task

1. Do the "Start" steps below, then "Check the page".
2. Find the SBC: `sets()`, as the "Find the SBC" section below says.
3. Solve it: `solve(setId, challengeId)`, as the "Find the cheapest squad" section below says. One SBC or several:
   read `reference/plan.md` first. The user answers ONE question for the whole plan, plus one about packs in the
   same call; then fill, buy and submit run without more questions.
4. Fill the squad, as the "Fill the squad from the club" section below says.
5. Submit only after his yes: read `reference/submit.md` first.
6. A buy of the missing cards: read `reference/snipe.md` first.
7. One-click SBC (a score target): read `reference/oneclick.md`; a buy for it: `reference/oneclickbuy.md`.

{{PART:sets}}

{{PART:solve}}

{{PART:fill}}

{{PART:where}}

{{CORE}}