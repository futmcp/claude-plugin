## preferKeep: pay coins to keep untradeable cards

`preferKeep: true` only on the user's request ("keep my untradeable cards, I can pay a little"): it pays coins to
keep untradeable cards rated 75+ (keep values: `reference/cards.md`). It never spends coins silently: if the answer costs more than the cheapest,
`keepTradeoff` { extraCoins, keepValueSaved, defaultCost } and a note say so. Show it and ask before `fill` or a snipe.
