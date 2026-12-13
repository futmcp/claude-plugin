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
(seen in the unassigned pile: rewards, packs) rated 80+ are held back (a note names them with their itemId). Do not
ask the user about held cards: say in one line that they stay out. Use them only in these cases:
- the user asks for it: `solve(…, { useProtected: [itemId, …] })` for the cards he named, `useProtected: true` for all;
- a budget he named allows that rating (`reference/budget.md`): `useProtected` with the held cards rated at most its
  `maxRating`;
- no squad exists without them: say so and solve again with them. The one SBC question then names them. Cards the plugin bought this session are never held back. Cards on his protect list
(`settings().protected`) stay out even with `useProtected`.
`solve` (and each one-click option) has `blocks`: SBCs of the last advice that this one makes paid (`coins`: their
new cost), with the shared cards.
A `solve` reuses the club read of an earlier `solve` while nothing was written to EA since (at most 5 minutes;
`clubRead.cached`). When the user changed his club in the Web App himself, pass `freshClub: true`: it also reads the
challenge list of the set again. A challenge that is completed (by the plugin or in the Web App) while other
challenges of its set are open is refused: EA takes it again only after the whole set is done.
