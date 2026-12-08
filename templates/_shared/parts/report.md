## Session report

The page shows each buy, listing, submit and pack in a strip at the top of the Web App, as it happens.
`window.futmcpSbc.sessionReport()` sums it up since the page code loaded: `bought` and `spentOnBuys`, `listed` and
`listedBuyNow` (Buy Now asked, not sold), `submitted` with rewards and cards spent, `packs`, `quickSold`, `moved`,
`warnings`, and `yeses` (each yes of the user the plugin spent or gave on, with his words). No EA or futmcp call.

1. When the user asks what was done, or before he ends the session after any buy, submit, pack or listing, offer the
   report. Show it as a short table in his language: coins spent, coins asked on the market, SBCs and rewards, packs,
   then warnings. Name each yes next to the step it covered.
2. Say only what the report holds. A listed card is not sold until the Transfer List shows it as sold.
