---
name: snipe-cards
description: Snipe EA FC Ultimate Team cards below the market price in the EA Web App: the user names the cards and a max under their FUTMCP price, and the plugin waits for a cheap lot and buys it within that max. Use when the user asks to snipe a card, to buy a card under its market price, or to wait for a cheap lot.
---

# Snipe cards below the market price

The page code that runs in the Web App updates itself: futmcp.com names the current version in a signed file,
and the bootstrap below runs a version only when that file carries a valid signature of the plugin's key. This
skill holds the instructions; the page code gives functions and data.

## When to use this skill

Use it when the user wants a card for less than the market price and is willing to wait for a cheap lot.
Every snipe needs the user's yes to the plan (the cards, the max prices, the total, the minutes).
A buy at the market price is not a snipe: use the skill `buy-cards`.
It needs the FUTMCP connector (market prices from futmcp.com; no sign-in) and a browser: in Claude, Claude in Chrome or the built-in browser; else the futmcp-browser tools (`open`, `resize`, `run_js`, `screenshot`), which use the user's own Chrome or Edge, or the FUTMCP browser after the user agrees to download it. The page code
runs inside the EA Web App and works with the club of the logged-in account.

## Steps of this task

1. Do the "Start" steps below, then "Check the page".
2. Find the market price: the FUTMCP tool `get_item` for the card, and `get_trades` for the live lots. Tell the user the
   price. Ask for his max per card and for the time limit, if he gave neither.
3. His max is at or above the FUTMCP price: it is a market buy. Hand over to the skill `buy-cards`. Do not snipe.
4. His max is below the FUTMCP price. For cards he names: make the plan with
   `await window.futmcpSbc.snipeRequestPlan({ q, count, maxPrice, buyMode: 'snipe' })`, and follow `reference/request.md`
   for the criteria and the choice of a card. For the cards an SBC needs: `snipePlan(setId, challengeId, { buyMode: 'snipe' })`.
   Read `reference/steps.md`: a max steps up by itself. A plan with `filters` follows `reference/filter.md`. Never
   pass `mode: 'bid'` with `buyMode: 'snipe'`: the page refuses it (`bad_option`).
5. Ask ONE question with the choice tool. The question states the card, the max, the total and the minutes. Without
   his pick, buy nothing. One yes covers the whole snipe.
6. Start it with `snipeStart({ ...plan, confirmation })` at once after the pick. The search shows on the Web App
   search screen (`reference/live.md`). A lot is bought with a direct call at its price, at or below the max.
7. Wait with `await snipeWait()` until `running` is false. At each poll, one short line in plain words: what was
   bought, the coins spent, what is left. `snipeStatus()` gives the state at any time. To pay more than the plan,
   follow `reference/raise.md`.
8. Report what was bought, the coins spent, where each card went and the stop reason. If no cheap lot came, say so.
   Offer a higher max or a market buy with the skill `buy-cards`.

A page answer may name a file `reference/<name>.md`: read that file of this skill. The rules of an SBC solve are in
`reference/solve.md`, the rules of a one-click SBC in `reference/oneclick.md`. A page answer about bids points to
`reference/bid.md`: a snipe never bids, so read it only to tell the user that bids are a task of the skill `buy-cards`.

{{PART:snipe}}

{{PART:where}}

{{CORE}}