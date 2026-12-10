## Live lot price before a buy plan

By default `solve` checks the live price of each card to buy before you ask the user: one market search per card,
at most 6 per `solve` (it only looks). Each `market.buy[]` (one-click: each row to buy) has `lowestSeen` (null: no lot)
and `lotsSeen`. A card with no lot or a lowest lot above its max after steps is not proposed: the same answer then
carries a fallback without it (`market.replaced`, a note), unless buying it at the lowest lot is still cheaper; then
`market.raiseToLowest` lists it with `altCost`. Ask the user with those numbers; on his yes run
`snipePlan(setId, challengeId, { raiseToLowest: true })` (the max of that card is its lowest lot) and start it with
his words in `confirmation`. Cards over the 6 searches keep the futmcp price, and a note says so.

Only when the user asks for no market search: `solve(setId, challengeId, { liveCheck: false })`. Then prices are
futmcp prices, `lowestSeen` and `lotsSeen` are null, and a note says so. The snipe of an approved plan still checks
live lots itself: it buys only within the max prices, and a live price above a max stops it and asks for a raise
(`reference/raise.md`).
