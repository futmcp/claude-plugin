## Club value and cleanup

1. Value: `await window.futmcpSbc.clubValue()` (read only; the club of this session, one FUTMCP price call, about 1
   unit per 10 cards: say the note). Show a
   short table: tradeable cards and their value; untradeable cards (75+, 80+, 85+) and `fodderValue` (what the same
   cards would cost to buy: not coins he can get); the top 10 tradeable and untradeable cards; cheap tradeable cards
   (`cheapTradeable`, at most 200 each); loans; every note. Values are FUTMCP prices before the 5 % EA tax.
2. Cleanup for coins now (cards to sell now, SBCs, packs, lots with one answer): `reference/cleanup.md`. Single steps
   on request, each with its own question:
   - cards in the unassigned pile: `sendUnassignedToClub()` makes a plan (`reference/packs.md`);
   - sold lots on the transfer list: ask "Clear N sold lots?" (options "Clear", "Cancel"), then
     `clearSold({ confirmation: '<question> → Clear' })`; their coins are already in the account;
   - expired lots: `relistPlan()` (`reference/sell.md`, step 7);
   - cheap tradeable cards: `sellAdvice()`; a card with advice `keep_for_sbc` stays for its SBC.
3. Never quick sell club cards here: quick sell is only for pack cards, with its own yes (`reference/packs.md`).
