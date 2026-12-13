## Club cleanup: sell now, SBCs to do

The cleanup reads the club and the squad and says what makes coins now: cards to sell now, SBCs worth doing, lots
and packs to handle. One message, one call of the choice tool, then it runs.

1. Read (no EA write): the `snapshot()` loop if this session has none, then `sellAdvice()`, `advise()`, `myPacks()`.
   `sellAdvice()` again only after an action, with `fresh: true`.
2. Sell now: the rows with `advice` "sell_now" AND a `signal`: "falling" (the price drops), "high" (the price is at
   the top of its week), "best_time" (this hour or day sells highest). Cards of the active squad count too: mark
   them "in squad". Leave out `keep_for_sbc`, `hold`, `wait` and "sell_now" without a signal (normal price, no reason
   to hurry). Add the expired lots of the transfer list (`relistPlan()` rows). At most 10 cards, highest `net` first.
3. SBCs: the `advise()` rows with verdict Do, in server order, at most 5. The cards that `sellAdvice` keeps for them
   (`keep_for_sbc`) stay out of the sale.
4. Show, in this order and nothing more (no intro, no recap):
   - Line 1, the gain: "Sell now: 4 cards, +38 000 after tax · SBCs: 2, cost 3 000, rewards ~25 000". Only the parts
     that apply.
   - Sell table: | Name | Rating | Where | Why now | Net |. Why now in 2–4 words: "price falling −12 %", "top of the
     week", "best hour now", "expired lot". Add "in squad" and "below paid <boughtFor>" where so.
   - SBC table, as `reference/plan.md` says.
   - One line each, only when there are any: sold lots to clear, packs, cards in the unassigned pile.
   - Nothing to do: one line, "Nothing to sell now and no SBC worth doing", and the next good time when a row has
     `waitLabel`.
5. One call of the choice tool, only the questions that apply, at most three:
   - Sell: `sellPlan` with the cards of step 2; the question is the plan's `label` with its facts (the cards in squad
     and below paid named), plus "clear N sold lots" when there are any. Options "List" / "Cancel".
   - SBCs: the plan question of `reference/plan.md`.
   - Packs: the packs question of `reference/plan.md`.
6. Run after the picks: `sellStart(planId, { confirmation: '<sell question> → List' })`, then `clearSold` with the same
   quote when it named the sold lots; then the SBCs and the packs as `reference/plan.md` says. No more questions,
   except `reference/plan.md` steps 5 and 8 and an unknown result.
7. End: one line: coins in from the sale (after tax), coins spent on SBCs, the rewards, coins now.
