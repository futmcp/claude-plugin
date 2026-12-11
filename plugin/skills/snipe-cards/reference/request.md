## Buy cards the user asks for

When the user asks to find or buy a player or "any N cards like …" (no SBC needed):

1. Ask only for the search criteria he has not given: who or what (a name, or filters) and how many. Ask for his max per card if he gave
   none; it must be below the FUTMCP price. No bid mode: a snipe buys at Buy Now.
2. `await window.futmcpSbc.snipeRequestPlan({ q, count, maxPrice, buyMode: 'snipe' })` with his words: `q` (part of the name), `version`,
   `position` ("ST"), `league`, `nation`, `club` (values of FUTMCP list_values), `ratingMin`, `ratingMax`, `count`
   (default 1), `maxPrice` (his max per card; the plan never goes above it) and always `buyMode: 'snipe'`. A version needs a name.
3. `choose` in the answer (the name matches several cards): ask once with the choice tool, one option per card,
   for example "Rodri 89 (Rare), 52 000", plus "None of these". Then call again with the same criteria and the
   `defId` he picked. `more` above 0: say more cards match and he can narrow the name.
4. A plan (`kind: 'request'`): one card (`cards[0]`, `count` of that version) or a filter (`filters[0]` with
   `ratingText`, `position`, league, nation or club). Ask ONE question with the choice tool; the question states
   the facts: "Buy 2× Rodri 89 (TOTW), up to 52 000 each (+2 steps: 54 000), total up to 108 000, 15 min, 1 to
   the club, 1 to the transfer list" (`count` above 1 of one version: only the first goes to the club, the rest are
   duplicates, `plan.note`), a filter "Buy 3 cards rated 82–84, ST, Premier League, up to 800 each (+2 steps: 900), total up to 2 700, 15 min".
   Leave out the bracket when `maxAfterSteps` equals `maxPrice`; a snipe has no bid plan.
   Options "Buy", "Lower", "Cancel". Never buy without that pick.
5. On his pick, start at once: `snipeStart({ ...plan, confirmation: '<question → his pick>' })`. Only lowering is
   accepted (`maxPrice`, `count`, `totalLimit`, `minutes`). A plan lives 10 minutes and starts once; after that,
   plan and ask again. Up to 10 plans live at once (one per card): for several players, plan each, ask one
   question that lists every plan, then start them one after the other.
6. Wait with `snipeWait()` as `reference/snipe.md` says. It has `kind: 'request'`, `criteria` and `placed`: each card and
   `where` it went: `club`; `transfer` (a duplicate of a club card goes to the transfer list, never to the club);
   `unassigned` or `won` (a duplicate stayed there: the transfer list is full); `not_in_club` (EA answered the move
   with a club duplicate or a swap: the run stopped; he checks the club). Tell him where each card went.
7. No SBC rules apply: no squad, no challenge on screen, no concept check. The money rules do: the
   steps (`reference/steps.md`), an uncertain buy and `snipeAcknowledge` (`reference/snipe.md`), `snipeStop()`. A raise
   only while it runs: `snipeRaise(defId or 'request', newMax, { confirmation })` after his yes (`reference/raise.md`).
   A stopped request is a new `snipeRequestPlan` with the `maxPrice` he said and `buyMode: 'snipe'`.
