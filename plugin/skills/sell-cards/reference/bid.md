## Bid mode (opt-in)

Bid mode is the user's choice for one plan; never start it on your own. Offer it when a snipe's `suggestion` is
`'bid'` (other buyers take the lots first) or for cheap filter slots (bronze, silver). A bid locks its coins at once
(the page balance drops); a lost bid gives them back.

1. `snipePlan(setId, challengeId, { mode: 'bid', bid: { maxPerCard: 150 } })`. All bid fields are optional:
   `maxPerCard` caps each card's max and its steps (never above the plan's price), `maxParallel` 1–10 (default 5),
   `totalLimit` only lower than the sum, `windowSec` the time left on a lot (default [60, 300]). The plan has `mode: 'bid'`, `bid`
   (`maxPerCard`, `maxParallel`, `windowSec`, `searchCap`), the cards or `filters` with their bid max and
   `maxAfterSteps` (after 4 rounds with no lot at or under the max a max steps up by itself, `reference/steps.md`), `totalLimit` and
   `minutes` (20). Show the EA check, the moves and `unverified` as in `reference/snipe.md`.
2. Ask with the choice tool ("How to ask and what counts as a pick"). The question states the facts, for example "Bid on 11 bronze: up
   to 150 each, at most 5 bids at once, total 1 650, lots with 1–5 min left, 20 min" (add "not checked by EA" when
   `uncheckedReason` is set); options "Bid" and "Cancel". Only after his pick: `snipeStart({ ...plan, confirmation: '<question →
   his pick>' })`, with `acceptUnchecked` / `acceptUnverified` as in `reference/snipe.md`. Without `confirmation` a bid
   plan is refused. He may lower `totalLimit`, `minutes`, `bid.maxParallel` or a max; never raise one.
3. The run bids the start price (or the current bid + one EA step) on fitting lots with 1–5 min left, at most
   `maxParallel` at once. `totalLimit` counts coins spent plus coins locked in live bids. It reads few market pages
   (`searches`, at most `bid.searchCap`) and follows its bids in the watch list; an outbid lot gets one re-bid within
   the max. Won cards go to the club; at the end they go into the challenge with one save; it never bids on a card the club has or a player twice.
4. Wait with `snipeWait()` as for a snipe. Report `bought` (won) and `spent`, `bids.locked` (coins held in live bids),
   `bids.live` (card, bid, `endsInS`), `bids.won`, `bids.lost` (outbid), `bids.refused` (EA said the lot was gone or
   not allowed), `searches` and the stop (`search_cap`: the run used its searches).
5. `snipeStop()` places no new bid or re-bid, but the run keeps following its live bids (`bids.following`,
   `running` stays true) until they end: won cards still go to the club and, at the end, into the challenge. Name the live bids and the
   locked coins; other calls are refused until then. After an error stop, a new plan waits until those lots end; a lot
   won then waits in the Web App's Transfer Targets (Won Items). `bids.unknown`: EA did not answer a bid, its coins
   count as locked. `uncertain.bids` after the stop: bids whose end the run did not see (any may have won); he checks
   Transfer Targets → Won Items and the club; ask with the choice tool what he saw ("I checked: Mahady was won and is
   in the club" as a short option "Won"), then `snipeAcknowledge({ confirmation: '<question → his pick>' })`. A bid run has no `snipeRaise`: a higher max needs a new bid plan and a new pick.
