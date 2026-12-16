## Pack cards in SBCs

After `openPacks` opened at least one pack, judge its cards for SBCs:
1. Run the `snapshot()` loop and `advise()` (`snapshot()` again after `retryInS` s while it answers `more: true`): the club changed.
2. `advise().packCards` lists each card from the packs of this session that is still in the club: `usedIn` names the
   advice rows whose estimate uses it, with their verdict. A row with `before` changed since the last advice (its old
   total and verdict): say "cheaper now: was A, now B".
3. One line per card, plain words:
   - `usedIn` not empty: "goes into X (Do)", the best verdict first;
   - no `usedIn`, tradeable: "no SBC needs it now; market price N" (sell only when he asks, `reference/sell.md`);
   - no `usedIn`, untradeable: "fodder; no SBC needs it now";
   - `held` (85+, or new 80+): "held back; the `withHeld` lines show what it would save".
4. End with one suggestion: the row that the pack cards made best (a `before` row or a Do row with pack cards).
