---
name: buy-cards
description: Buy EA FC Ultimate Team players on the transfer market in the EA Web App at the user's max price: the cards the user names, or the cards an SBC still needs. Buy Now in a row, bids on cheap lots, prices from FUTMCP. Use when the user asks to buy a player or cards, or to bid on cards.
---

# Buy cards on the EA FC transfer market

The page code that runs in the Web App updates itself: futmcp.com names the current version in a signed file,
and the bootstrap below runs a version only when that file carries a valid signature of the plugin's key. This
skill holds the instructions; the page code gives functions and data.

## When to use this skill

Use it when the user asks to buy one or more players, or to bid on cheap cards. A card below the market price is a snipe: use the skill `snipe-cards`.
Every buy needs the user's yes to the plan (the cards, the max prices, the total).
It needs the FUTMCP connector (market prices from futmcp.com; no sign-in) and a browser: in Claude, Claude in Chrome or the built-in browser; else the futmcp-browser tools (`open`, `resize`, `run_js`, `screenshot`), which use the user's own Chrome or Edge, or the FUTMCP browser after the user agrees to download it. The page code
runs inside the EA Web App and works with the club of the logged-in account.

## Steps of this task

1. Do the "Start" steps below, then "Check the page".
2. Who or what, and how many: ask only for the criteria the user has not given, as the "Buy cards the user asks for"
   section below says. Never ask about the price: the plugin sets it. For the cards an SBC still needs, the plan is
   `snipePlan` of that SBC, as the "Buy the missing cards" section below says.
3. Make the plan: `snipeRequestPlan` (or `snipePlan`) with `buyMode: 'market'`, as in `snipePlan(setId, challengeId, { buyMode: 'market' })`.
   `'market'` is the default: the run presses the Web App's Buy Now on the search screen. A plan with `filters` follows `reference/filter.md`; the max
   prices step up by themselves (`reference/steps.md`); bids only when he asks for them (`reference/bid.md`); the plan
   uses FUTMCP prices, and only the run itself searches the market (`reference/live.md`).
4. Ask ONE question with the choice tool that states the plan's facts. Without his pick, buy nothing.
5. Start it with `snipeStart({ ...plan, confirmation })` at once after the pick.
6. Wait with `await snipeWait()` until `running` is false (it answers at a buy, a stop or the end). At each poll, one short line in plain words:
   what was bought or bid, the coins spent, what is left; the journal entries only in detail mode, as "Narration"
   says. To pay more than the plan, follow `reference/raise.md`.
7. Report what was bought, the coins spent, where each card went and the stop reason.

A page answer may name a file `reference/<name>.md`: read that file of this skill. The rules of an SBC solve are in
`reference/solve.md`, the rules of a one-click SBC in `reference/oneclick.md`.

{{PART:request}}

{{PART:snipe}}

{{PART:where}}

{{CORE}}