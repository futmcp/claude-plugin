## One-click SBCs: buy the missing cards, raise a max price

An option of `reference/oneclick.md` with `buys` > 0 buys its cards before the exchange.
1. `snipePlan(setId, challengeId, { planToken })` gives `cards`: each planned player with its max (the option's
   cost), its `score` and up to 3 `alts` (spare players of the same score band). Then `snipeStart({ ...plan,
   confirmation: '<question → his pick>' })`: the user's pick of the option is the yes for these buys too.
   Never buy the plan's cards through `snipeRequestPlan` instead.
2. Watch `snipeStatus()` as for a snipe (`kind: 'oneClick'`). The plugin searches each card by player, then its
   spares, and buys only a lot at or under the max whose own score is at least the card's score and that fits the
   challenge filter. Each bought card goes to the club.
3. When every card is in the club (`stop: 'done'`), call `oneClickSubmit` with the same `planToken` and yes.
4. A run that stops before every card is in the club closes the plan: run `solve` again (the bought cards are then
   in the club) and ask again.
5. Exception: a run that stopped with `no_listings` and bought nothing takes a raise per card (`reference/raise.md`).
   The detail names each card and the lowest lot seen. Ask the user for the exact number: at most the lowest lot
   seen × 1.1 and the plan max × 1.3, on an EA price step. Then `snipeRaise(defId, newMax, { confirmation: '<his
   words>' })` for each card. The answer carries the same plan with the new max and total (`restart: true`): tell the
   user the new total, start it with `snipeStart({ ...plan, confirmation })`, then `oneClickSubmit` with the same
   `planToken`. A raise is refused more than 10 minutes after the stop.
