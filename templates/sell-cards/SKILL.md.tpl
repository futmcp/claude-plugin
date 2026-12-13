---
name: sell-cards
description: Sell the user's EA FC cards in the EA Web App: which club cards to sell and at what price, list them on the transfer market, relist expired lots, clear sold lots and collect the coins. Use when the user asks what to sell, to sell or list cards, to relist, or to clear the transfer list.
---

# Sell cards in the EA FC Web App

The page code that runs in the Web App updates itself: futmcp.com names the current version in a signed file,
and the bootstrap below runs a version only when that file carries a valid signature of the plugin's key. This
skill holds the instructions; the page code gives functions and data.

## When to use this skill

Use it when the user asks which cards to sell, to list cards for sale, to relist expired lots, or to clear sold
lots from the transfer list. List or quick-sell only after the user's yes to the plan.
It needs the FUTMCP connector (market prices from futmcp.com; no sign-in) and a browser: in Claude, Claude in Chrome or the built-in browser; else the futmcp-browser tools (`open`, `resize`, `run_js`, `screenshot`), which use the user's own Chrome or Edge, or the FUTMCP browser after the user agrees to download it. The page code
runs inside the EA Web App and works with the club of the logged-in account.

## Steps of this task

1. Do the "Start" steps below, then "Check the page".
2. `sellAdvice()` and its table; the user picks the cards and may change prices.
3. `sellPlan` and ONE question with the plan's facts; `sellStart` only after his pick.
4. Report what was listed and what was not, as the "Sell club cards on request" section below says.

A page answer may name a file `reference/<name>.md`: read that file of this skill. The rules of an SBC solve are in
`reference/solve.md`, the rules of a one-click SBC in `reference/oneclick.md`.

{{PART:sell}}

{{PART:where}}

{{CORE}}