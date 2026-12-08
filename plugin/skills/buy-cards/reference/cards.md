## Which cards are used

The active squad, Icons, Heroes and loaned cards are never used. A card that cannot be traded costs 0 coins.
A card that can be traded counts at its market price, because selling it is the alternative.
Besides the club, `solve` uses SBC storage, the unassigned pile and transfer-list cards that are not listed or whose
lot expired; never a card on an active auction. Such a slot has `pile: 'storage'`, `'transfer'` or `'unassigned'`:
tell the user which cards come from there (`fill` moves pile cards to the club first; storage cards go in as they
are). The notes count what was not used and why. A storage card is an untradeable card (0 coins, keep value); of the
same card in storage and the club, the storage copy is spent first (a note names the club card that stays).
Among squads of the same cost, the plugin first spends the untradeable cards with the lowest keep value: rated 74 or
lower 0, 75–79 10, 80 60, 81 90, 82 130, 83 180, 84+ 250 (`keepValueUsed`; not coins). Then the lowest ratings.
By default cards rated 85+ (87+ when the user chose it, `settings().settings.protectFrom`) and cards new this session
(seen in the unassigned pile: rewards, packs) rated 80+ are held back (a note names them with their itemId). Use them
only after the user's yes on those cards: `solve(…, { useProtected: [itemId, …] })` for the cards the user named,
`useProtected: true` for all. Cards the plugin bought this session are never held back. Cards on his protect list
(`settings().protected`) stay out even with `useProtected`.
`solve` (and each one-click option) has `blocks`: SBCs of the last advice that this one makes paid (`coins`: their
new cost), with the shared cards.
A `solve` reuses the club read of an earlier `solve` while nothing was written to EA since (at most 5 minutes;
`clubRead.cached`). When the user changed his club in the Web App himself, pass `freshClub: true`.
