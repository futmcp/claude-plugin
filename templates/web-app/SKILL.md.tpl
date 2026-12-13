---
name: web-app
description: Connect the EA FC Ultimate Team Web App to the assistant, wait while the user logs in, find out what is wrong when the page does not work, and report what the plugin did in this session. Use when the user asks to connect or open the Web App, to check why it does not work, or for a session report.
---

# Work in the EA FC Web App

The page code that runs in the Web App updates itself: futmcp.com names the current version in a signed file,
and the bootstrap below runs a version only when that file carries a valid signature of the plugin's key. This
skill holds the instructions; the page code gives functions and data.

## When to use this skill

Use it when the user asks to connect or open the EA Web App, to check why it does not work, or for a report of what
the plugin did in this session. It also reads the club, squad or piles when he asks; reading changes nothing in the
account.
It needs the FUTMCP connector (market prices from futmcp.com; no sign-in) and a browser: in Claude, Claude in Chrome or the built-in browser; else the futmcp-browser tools (`open`, `resize`, `run_js`, `screenshot`), which use the user's own Chrome or Edge, or the FUTMCP browser after the user agrees to download it. The page code
runs inside the EA Web App and works with the club of the logged-in account.

## Steps of this task

1. Do the "Start" steps below, then "Check the page".
2. Read what the user asks for (club, squad, piles); reading changes nothing in the account.
3. The user asks what was done, or ends the session after a buy, submit, pack or listing: the session report, as the
   "Session report" section below says.

A page answer may name a file `reference/<name>.md`: read that file of this skill. The rules of an SBC solve are in
`reference/solve.md`, the rules of a one-click SBC in `reference/oneclick.md`.

{{PART:report}}

{{PART:where}}

{{CORE}}