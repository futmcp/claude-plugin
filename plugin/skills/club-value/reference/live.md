## Live lot price before a buy plan

By default `solve` does not search the transfer market: prices and max prices of cards to buy are futmcp prices,
`lowestSeen` and `lotsSeen` are null, and a note says so. Each market search counts against the EA limits of the
account, so do not ask for one without a reason. The snipe of an approved plan checks live lots itself: it buys only
within the max prices, and a live price above a max stops it and asks for a raise (`reference/raise.md`).

Only when the user asks for live prices before a buy plan: `solve(setId, challengeId, { liveCheck: true })`. It runs
one market search per card to buy (it only looks, at most 16): each `market.buy[]` has `lowestSeen` (null: no lot)
and `lotsSeen`. A card with no lot or a lowest lot above its max after steps is not
proposed: the same answer then carries a fallback without it (`market.replaced`, a note), unless buying it at the
lowest lot is still cheaper; then `market.raiseToLowest` lists it with `altCost`. Ask the user with those numbers;
on his yes run `snipePlan(setId, challengeId, { raiseToLowest: true })` (the max of that card is its lowest lot) and
start it with his words in `confirmation`.
