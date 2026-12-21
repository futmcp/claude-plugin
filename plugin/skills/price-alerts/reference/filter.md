## Buy any fitting card

When the requirements bind no players (only quality, player and team rating, player count; no nation, league, club
or rarity, no chemistry above 0) and the cards of one quality cost about the same, `snipePlan` returns
`plan.filters` and an empty `plan.cards`. A slot `{ id, quality, ratingText, ratingMin, ratingMax, maxPrice, places,
overpay, count }` buys `count` cards of that quality (1 bronze, 2 silver, 3 gold), `ratingText` (say it as it is).
Each place has its own max (`places[].maxPrice`, the price of its answer card) and steps up by itself
(`places[].maxAfterSteps`, `reference/steps.md`); `maxPrice` and `maxAfterSteps` are the highest; `totalLimit` is the
sum of the `maxAfterSteps` and counts the coins really spent. One search per round buys every fitting lot in a row,
each on the cheapest open place whose max covers it; it never buys a card the club has or a player twice.

EA checked an example squad with concept players (the market answer of `solve`); each bought card is checked by the
plugin's requirement code, not by EA. Never say the bought squad is confirmed by EA. With a team-rating or a
player-rating rule the plan is not checked by EA (`plan.uncheckedReason`): ask as in `reference/snipe.md`.

1. Show each slot with its steps, the EA check and the moves.
2. Ask with the choice tool ("How to ask and what counts as a pick"): "Buy 11 bronze, any rating, up to 150–200 each (+2 steps if no
   lots: up to 200–250), total up to 2 350, 5 min?" with "Buy" (add "not checked by EA" when `uncheckedReason` is set; then
   `acceptUnchecked: true` and `confirmation: '<question → his pick>'`), "Lower" and "Cancel". He may lower a
   slot's `maxPrice` (it caps every place), the `totalLimit` or the `minutes`; `count` stays.
3. `snipeStart({ ...plan, confirmation: '<question → his pick>' })`, then wait with `snipeWait()` as in `reference/snipe.md`. Report `filters[]` (`left` of `count`,
   `misses`) and `spent`: `lostToOthers` (lots another buyer took first), `emptySearches` (no lot bought).
4. `suggestion: 'byPlayer'` (a slot with a rating range): its lowest price is from one random page, so offer no
   raise: say `suggestionText` and offer to buy named players (`reference/request.md`).
   `suggestion: 'raise'` (6 empty searches of a slot in a row after its steps) or `'bid'` (5 lots of a slot lost in a row): say
   `suggestionText` (it names the slot) and offer that raise with the choice tool, for example "Raise bronze to 250
   each, total 2 350?" ("Raise" / "Keep"). For `'bid'` also offer bid mode (`reference/bid.md`); never bid without his pick.
   After his pick, `snipeRaise('bronze', 250, { confirmation: '<question → his pick>' })`: each open place goes up
   to 250, but not above its own price × 1.3 (at least one step); at most the lowest price seen × 1.1 (at least one
   step). All rules of `reference/raise.md` apply.
5. A slot drops after its steps and 12 more empty searches (`filters[].dropped`); with nothing left it stops `no_listings`:
   follow `reference/raise.md` with the slot id (`'bronze'`) instead of a defId.
