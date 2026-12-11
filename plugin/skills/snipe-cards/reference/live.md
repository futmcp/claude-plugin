## Market searches and prices

Every search of the EA transfer market is a request to EA from the user's account. Many searches make EA limit
the account (426 or 429). The plugin searches the market only inside a buy the user approved.

- Every search of a buy runs on the Web App search screen, so the user sees it. A market buy presses the Web App's
  own Buy Now; only a snipe (`buyMode: 'snipe'`, skill `snipe-cards`) buys with a direct call.
- `solve` and the one-click plans never search the market. The prices of cards to buy are FUTMCP prices, and every
  `solve` answer has `marketSearches: 0`. An older `liveCheck` option does nothing.
- The snipe of an approved plan checks the live lots itself. It buys only within the max prices, and steps them
  up by itself as the plan says (`reference/steps.md`). When a card has no lot at its max, it drops that card and
  tells you. Then offer the user two choices: raise that max (`reference/raise.md`), or a new plan without the
  card: `solve(setId, challengeId, { excludeDefIds: [<defId>] })`. That new `solve` makes no market search.
- When the user asks what a card costs on the market now, use the FUTMCP tools (`get_trades` for the live lots,
  `get_sales` for the last sales). They make no EA call. Never search the EA market for that.
- `sessionReport().marketSearches` counts the market searches since the page code loaded (snipes and bids). Give
  it in the session report, apart from the buys.
