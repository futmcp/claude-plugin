## One-click SBCs: cheapest cards by score

A one-click challenge takes club and SBC storage cards for their Item Score until the score target is reached.
1. `solve(setId, challengeId)` answers `oneClick: true` with `requirement` (the filter each card must pass), `target`,
   `submitted`, `need`, `eligibleCount`, `options` and `notes`. It only reads. Cards of the active squad are never
   used. When `decoded` is false or `options` is empty, say why (`note`, `notes`) and stop. Say each `unproven` line
   as a reading that is not confirmed.
2. `options`: `cheapest` (the lowest total loss; 80+ cards allowed) and, only when that one uses 80+ cards,
   `without80`. Show each option as a table ("Players are always a table") of its `rows`, with the columns Name | Rating |
   Version | Score | Cost | Source | 80+. Source: club, storage, or "buy" (`source: 'market'`). Cost: coins for a
   tradeable card, "keep value" for an untradeable one, the max price for a card to buy. Mark each `high` row in the
   80+ column. A "buy" row is one named player at the futmcp price (no market search; `reference/live.md`). With
   `liveCheck: true` a row with `futmcpPrice` goes at the lowest live lot: say both prices. A `bought` row is a card the plugin bought this
   session: it costs 0. An untradeable 85+ card costs the price of a market card of its score band. Under each
   table: `cards`, `score`, `overshoot`, `submits` (at most 30 cards each), `cost`, `coinsToBuy` with `buys`.
   Options the user can name: `excludeDefIds` (players, club and market), `include: [itemId]` (cards that must be in),
   `useProtected: [itemId]` (only those held cards). With `budget.maxCoins`, an option above it is not offered;
   `inBudget` is the best set within it.
3. Ask with the choice tool: the question states each option's facts, for example "1: exchange 12 cards (1 rated
   80+), 1 submit, loss 270, no buys. 2: exchange 14 cards, no 80+, 1 submit, buy 5 cards for up to 2 400. Which?";
   options "Option 1", "Option 2", "Nothing". This one pick is the yes for the whole plan (the start too).
4. Before the exchange, ask separate questions when `extraYes.rated85` or `extraYes.valuable` is not empty, as for a
   submit (`reference/submit.md`). Pass his words as `allow85` and `allowValuable`.
5. An option with `buys` > 0: buy first, as `reference/oneclickbuy.md` says.
6. Then (at once when nothing is bought) call `oneClickSubmit(setId, challengeId, { planToken, confirmation: '<question →
   his pick>', allow85?, allowValuable? })`. It reads the club again and refuses when a card moved, joined the active
   squad or changed its score. The check before each batch uses that one read (a window of seconds). It starts a
   challenge that is not started, opens its one-click screen (requirements, target, reward) and, before each batch
   of 30, selects exactly that batch there with its scores and total; a progress line shows "Batch 2/3 · 3 410 /
   5 000". If the screen or the selection differs, nothing is exchanged and the plan stays valid ("Window and screen").
   A screen with "no eligible Players" gets one club refresh and a second try by itself; still empty → the error
   asks for a tab reload.
   When the target is reached early, the other cards stay (`kept`). Show `batches`, `submittedScore` of `target`,
   `completed`, `rewards` and `notes`.
7. An unclear answer ("may or may not be spent") locks the challenge as for a submit: ask the user to look at the
   SBC screen, then `submitAcknowledge`. The plugin never retries. The plan is used once: a new try needs a new
   `solve` and a new yes. A plan is valid for 10 minutes (with buys: 10 minutes after the last buy).
