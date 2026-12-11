## Buy the missing cards

Only when the market answer is better and the user wants it:

1. `await window.futmcpSbc.snipePlan(setId, challengeId, { buyMode: 'snipe' })`. If `plan.filters` is set, read `reference/filter.md`. Read
   `reference/steps.md`: a max steps up by itself. Show the cards, each `maxPrice` and `maxAfterSteps`, the total limit,
   the minutes and the coins the account has (`status()` `coins`). Say that the snipe writes the
   market squad into the challenge, so the cards that were in it before may leave. If `plan.moves` is not empty, say "the snipe first moves N cards to the club: …" with their
   names and piles: it is part of what the user says yes to. If `plan.pageChecked` is true, say the squad is
   confirmed by EA with concept players; else say it is not checked by EA and why (`plan.uncheckedReason`). Say each
   `plan.notes` line.
2. Ask with the choice tool; the question states the card count, the max per card and the total limit, and the
   minutes, for example "Buy 3 cards, up to 450 each (+2 steps if no lots: up to 550), total up to 1 650, 15 min?",
   options "Buy", "Lower" and "Cancel". Without that pick, do not go on.
   He may lower a `maxPrice`, the `totalLimit` or the `minutes`; never raise a value in the plan you pass. Keep every
   card: a plan without one is refused. To pay more than `maxAfterSteps`, read `reference/raise.md` first.
   Not checked by EA (`plan.uncheckedReason` set): the question says "EA did not check this squad with concept
   players" and the reason in its facts: "Buy 3 cards, not checked by EA, up to 450 each …".
   Only after he picked it, also pass `acceptUnchecked: true`. If `plan.unverified` is not empty too, say in the same question "the market answer uses requirement readings EA has
   not confirmed yet; EA checks only after the cards are bought" with that list, and after that pick also set
   `plan.acceptUnverified = true`. Never set either flag without that pick; `snipeStart` refuses the plan.
3. `await window.futmcpSbc.snipeStart({ ...plan, confirmation: '<question → his pick>' })` (refused without it). It
   runs in the background; the market stays on screen and each bought card goes to the club.
4. Wait with `await snipeWait()` until `running` is false (it answers at a buy, a stop or the end). At each poll,
   one short line in plain words: the cards bought, the coins spent, what is left; at the end the stop reason (`stop`, `detail`). The new journal
   entries (`journal(previousLastT).entries`) only in detail mode, as "Narration" says.
5. `snipeStatus().uncertain` set: a card may have been bought. He checks his coins and the unassigned pile; ask with
   the choice tool what he saw (options "Azizi in unassigned", "No card"), then
   `snipeAcknowledge({ confirmation: '<question → his pick>' })`. A new snipe is refused before that.
6. If the stop reason is a captcha, the user solves it in the Web App. Never try to get around it. If it is
   `rate_limited` (also on a move or the save), the snipe already waited up to three times.
   Tell the user; start a new snipe only when he asks, after `retryInS` s.
   If a card is in `snipeStatus().dropped` or the stop reason is `no_listings`, nobody sold that card at its max
   after its steps: follow `reference/raise.md`.
7. `snipeStop()` stops a snipe when the user asks. It waits for the EA call in flight, then returns
   the Web App to a working screen (see `status().screen.usable`; if it is still false, `recoverScreen()`).

While a snipe runs, the other calls are refused. When it ends (`done` or earlier), the cards bought so far go into
the challenge with one save. To submit, see
`reference/submit.md`; else the user checks it and presses Submit.
