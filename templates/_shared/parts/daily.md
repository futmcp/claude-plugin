## Daily round

One yes for several SBCs, only when each is built from the club: nothing to buy. Cards rated 85+ and tradeable
cards over 1 000 coins or without a price may be in the round when the table and the question name each of them.
An SBC that buys keeps its own question (or goes under a budget, `reference/budget.md`).

1. Offer packs once first (`reference/packs.md`). Take the `advise()` rows with `cost.coins` 0 and `cost.buys` 0, no
   one-click rows, verdict Do or About even, in server order, at most 8; with `today`, also each row that its `round`
   action names (a row there with verdict Unknown needs no coins, but its reward could not be valued: say so in the
   table). Other free rows (other Unknown rows, Gamble, most Upgrades) cost club fodder for less than it is worth:
   never in the round, only on the user's own pick. Solve each, one by one; a solve that answers `retryInS` (at most 4 SBC lists a minute)
   is solved again after that wait, it is not left out. Keep an answer only when `summary.toBuy` is empty. For each
   one left out, one line why.
2. Show one table: | SBC | Cards that go | Tradeable value | Reward |, with the total tradeable value. Mark each card
   rated 85+ and each tradeable card over 1 000 coins or without a price in "Cards that go". Each solve
   saw the whole club, so two SBCs can name the same card: say so, and that each SBC is solved again just before
   its submit (later ones take other cards or are skipped; the rules stay), and that saved squads of other SBCs the
   plugin has not seen may lose cards.
3. Ask one question with the choice tool: "Submit N SBCs from the club?", the list, the rules and that unknown in the
   facts, and a line that names each marked card ("— rated 85+: …", "— tradeable over 1 000: …"); options
   "Submit all", "Choose", "Cancel". "Choose": each SBC with its own question (`reference/fill.md`).
4. After "Submit all", for each SBC in table order: `solve` again. If the answer buys, or uses an 85+ or valuable
   card the round question did not name, skip it and say why. Else `fill(setId, challengeId)` (no planToken), one
   line with the squad, then `submit(setId, challengeId, { confirmation: '<round question> → Submit all',
   squadToken })`: the round quote names those cards, so it covers them. A submit that still refuses for 85+ or
   valuable cards is skipped; its own question comes after the round.
5. An error, an unknown result, a captcha or an EA pause stops the round: say where it stopped and what is done.
   Never retry a submit (`reference/submit.md`, step 7).
6. After the round: the rewards of each SBC, then offer the packs and the session report (`reference/report.md`).
