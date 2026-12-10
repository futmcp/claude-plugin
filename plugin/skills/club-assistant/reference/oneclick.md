## One-click SBCs: cheapest cards by score

A one-click challenge takes club and SBC storage cards for their Item Score until the score target is reached.
1. `solve(setId, challengeId)` answers `oneClick: true` with `requirement` (the filter each card must pass), `target`,
   `submitted`, `need`, `eligibleCount`, `options` and `notes`. It only reads. It never uses cards of the active
   squad. When `decoded` is false or `options` is empty, say why (`note`, `notes`) and stop. Say each `unproven` line
   as a reading that is not confirmed.
2. `options`: `cheapest` (the lowest total loss; 80+ cards allowed) and, only when that one uses 80+ cards,
   `without80`. Show each option as a table ("Players are always a table") of its `rows`, with the columns Name | Rating |
   Version | Score | Cost | Source | 80+. Source: club, storage, or "buy" (`source: 'market'`). Cost: coins for a
   tradeable card, "keep value" for an untradeable one, the max price for a card to buy. Mark each `high` row in the
   80+ column. A "buy" row is one named player; `solve` checked its live price first (`reference/live.md`). A row
   with `futmcpPrice` goes at the lowest live lot: say both prices. A `bought` row is a card the plugin bought this
   session: it costs 0. An untradeable 85+ card costs the price of a market card of its score. Under each
   table: `cards`, `score`, `overshoot`, `submits` (at most 30 cards each), `cost`, `coinsToBuy` with `buys`.
   The user can name `excludeDefIds` (players, club and market), `include: [itemId]` (cards that must be in),
   `useProtected: [itemId]` (only those held cards). With `budget.maxCoins`, an option above it is not offered;
   `inBudget` is the best set within it.
3. Ask with the choice tool: the question states each option's facts, names its `extraYes` cards and holds each
   `bands[].phrase` word for word with the players it tries, for example "1: exchange 12 cards (85+: Laporte 85),
   loss 270. 2: exchange 4 cards, buy 1 any card rated 85 (score 2100 or more) up to 2400 (Thuram, Palmer).
   Which?"; options "Option 1", "Option 2", "Nothing" (keep each phrase in English, also in a translation). This
   pick is the yes for the whole plan and the submit.
4. No separate question about 85+ or valuable cards: the quote names them. The band phrase covers any card of a band
   at or under its max. If `oneClickSubmit` refuses for one, ask
   once with it named and pass his words as `allow85` / `allowValuable`. Under a budget: `budget: true`.
5. An option with `buys` > 0: buy first, as `reference/oneclickbuy.md` says.
6. Then (at once when nothing is bought) call `oneClickSubmit(setId, challengeId, { planToken, confirmation: '<question →
   his pick>' })`. It reads the club again and refuses when a card moved, joined the active
   squad or changed its score. It starts a
   challenge that is not started, opens its one-click screen (requirements, target, reward) and, before each batch
   of 30, selects exactly that batch there with its scores and total. If the screen or the selection differs, nothing is exchanged and the plan stays valid ("Window and screen").
   "No eligible Players": one club refresh and one more try; still empty → reload the tab.
   When the target is reached early, the other cards stay (`kept`). Show `batches`, `submittedScore` of `target`,
   `completed`, `rewards`, `notes`.
7. An unclear answer ("may or may not be spent") locks the challenge as for a submit: ask the user to look at the
   SBC screen, then `submitAcknowledge`. The plugin never retries. The plan is used once: a new try needs a new
   `solve` and a new yes. A plan is valid for 10 minutes (with buys: 10 minutes after the last buy).
