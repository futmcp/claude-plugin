## Session report

The page shows each buy, listing, submit and pack in a strip at the top of the Web App, as it happens.
`window.futmcpSbc.sessionReport()` sums it up since the page code loaded: `bought` and `spentOnBuys`, `listed` and
`listedBuyNow` (Buy Now asked, not sold), `submitted` with rewards and cards spent, `packs`, `quickSold`, `moved`,
`warnings`, `yeses` (each yes of the user the plugin spent or gave on, with his words), `marketSearches` (the
EA transfer market searches since the page code loaded: those of the snipes and the bids) and `feedback` (usage
counter reports sent to futmcp.com and the counters in them). No EA or FUTMCP call.

1. When the user asks what was done, or before he ends the session after any buy, submit, pack or listing, offer the
   report. Show it as a short table in his language: coins spent, coins asked on the market, SBCs and rewards, packs,
   market searches (a separate row, apart from the buys), usage reports sent, then warnings. Name each yes next to
   the step it covered.
2. Say only what the report holds. A listed card is not sold until the Transfer List shows it as sold.
