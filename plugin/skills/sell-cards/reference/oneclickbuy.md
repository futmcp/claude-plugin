## One-click SBCs: buy the missing cards, raise a max price

An option of `reference/oneclick.md` with `buys` > 0 buys its cards before the exchange.
1. `snipePlan(setId, challengeId, { planToken })` gives `cards`: each planned player with the max of its band
   (`band`), its `score` and up to 5 `alts` (spare players of the band up to the same max). Then `snipeStart({ ...plan,
   confirmation: '<question → his pick>' })`: the user's pick of the option is the yes for these buys too.
   Never buy the plan's cards through `snipeRequestPlan` instead.
2. Wait with `await snipeWait()` (`kind: 'oneClick'`) as for a snipe. The plugin searches each card by player, then
   its spares, and buys only a lot at or under the max whose own score is at least the card's score and that fits
   the challenge filter. Each bought card goes to the club.
3. When every card is in the club (`stop: 'done'`), call `oneClickSubmit` at once with the same `planToken` and quote:
   no new question (one chat line says what was bought and paid). The band phrase covers any card the band brought.
4. A stop with `no_listings` keeps the bought cards in the plan. Raise only the open card (`reference/raise.md`):
   the detail names it and the lowest lot seen. Ask the user for the exact number: at most the lowest lot seen × 1.1
   and the plan max × 1.3, on an EA price step. Then `snipeRaise(defId, newMax, { confirmation: '<his words>' })`.
   The answer carries a plan with only the open cards and the new total (`restart: true`): start it with
   `snipeStart({ ...plan, confirmation })`, then `oneClickSubmit` with the same `planToken` and the first quote. A
   raise is refused more than 10 minutes after the stop.
5. Any other stop: run `solve` again (the bought cards are in the club at 0 coins) and ask only about the new buys.
