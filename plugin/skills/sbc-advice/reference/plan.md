## One question for the SBC plan

The user answers once, when the plan is made; then the plugin does the whole plan. This holds for one SBC or
several (rows he picked, "all of them", the SBC actions of the day). Never ask a question per SBC, per fill, per buy
or per submit inside the plan. Only exception: the pack question of "One by one" (step 6).

1. Run `myPacks()` once. `solve` each SBC, one by one, in his order or the server order; pass in `exclude` the club
   cards that earlier SBCs of the plan use. After `retryInS`, solve it again. Keep the cheapest answer and its
   `summary`.
2. One table: | SBC | Cards that go | Cards to buy (max each) | Coins | Reward |. Mark each card rated 85+ and each
   tradeable card from 10 000 coins or without a price. Under it: the total coins (sum of `summary.totalCoins`),
   the coins the account has, and each market answer not checked by EA. An SBC above the coins: left out, one line.
   `clubFirst`: the plan is the club answer (buys saved under 500 a card; each buy searches the market): one
   line "with buys: N less, K buys". `marketFirst: true` only on his ask.
3. ONE call of the choice tool, at most two questions:
   - Plan: "Do N SBCs: buy up to <total> coins, submit all?", one fact per line: each SBC with its coins, the cards
     that go (count, each marked card by name), the cards to buy with their max after the steps, "not checked by EA"
     where so, the rewards, the coins the account has. One SBC: its `summary.question` (with "[plan sq-…]") plus the
     reward packs. Options "Do all" / "Cancel".
   - Packs, when `myPacks()` lists packs that are not a player pick or the rewards hold packs: "Open packs?" with the
     own packs and the reward packs. Options "Now" (own packs before the first SBC, rewards after the last), "After"
     (all after the last SBC), "No". Two or more SBCs with a reward pack before the last: "One by one" first, with
     "(recommended)" (`reference/packstep.md`).
4. Two or more SBCs, after "Do all": `budgetSet({ maxCoins: <total, at least 1>, maxRating: <highest rating that
   goes, at least 84>, maxCardValue: <highest tradeable value that goes, at least 9 999>, confirmation: '<plan
   question> → Do all' })`. Then each SBC in table order, no question (`reference/budget.md`): `solve` again (skip
   the SBC if it now uses an 85+ or valuable card the question did not name), `fill`, the buy of `reference/snipe.md`
   with `budget: true` in the plan and `snipeWait()`, then `submit` or `oneClickSubmit` with `budget: true`. One
   chat line per SBC. After the last SBC, `budgetStop()`.
   One SBC: the summary yes covers fill, buy and submit, as `reference/fill.md` says.
5. "Not checked by EA": `acceptUnchecked: true` and `confirmation: '<plan question> → Do all'` in place of
   `budget: true`. A refused call (over the budget, a card not named, its own yes needed): skip the SBC, one line
   why, go on. After the last SBC, ONE question for all skipped SBCs with their new numbers.
6. Packs: "Now" opens the own packs before the first SBC (`reference/packs.md`). After the last SBC, "Now" and
   "After" open every pack of `myPacks()` that is not a player pick, rewards included, with `confirmation: '<packs
   question> → <pick>'`, no new question. "No": no pack in this plan. "One by one": `reference/packstep.md`.
7. An unknown result, a captcha or an EA pause stops the plan: `budgetStop()`, say what is done. Never retry a submit.
8. End: one report (each SBC done or skipped, coins spent and left, rewards, pack cards). Quick sell of cards left in
   the unassigned pile and `sendUnassignedToClub()`: asked once here, in one call, only when such cards exist.
