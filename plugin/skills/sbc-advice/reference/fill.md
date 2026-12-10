## Fill the squad from the club

When the club answer is good, ask with the choice tool ("How to ask and what counts as a pick"); the question names the challenge and the
cards that go in, for example "Put in Gold Upgrade: 11 club cards?", options "Place" and "Cancel".
Only after that pick, run
`await window.futmcpSbc.fill(setId, challengeId)`. It puts the cards in the challenge and saves it. It does not submit.
To submit, follow `reference/submit.md`: it needs this answer's `squadToken`, `spend`, `reward` and `extraYes`. Never
click the Web App's Submit button. `fill` first opens the challenge on screen, then places the cards one by one with a
short pause, so the user sees which players go in. If the challenge cannot be shown, `fill` changes nothing and says
so: ask the user to fix the window ("Window and screen"). Only on his words "go on without seeing it", call
`fill(setId, challengeId, { visual: false })` (no pauses; a note then says if the screen was not opened).

Cards of the answer from the transfer list or the unassigned pile are moved to the club before the squad is placed
(also by a snipe, before its first search). If a move fails, nothing is saved: show the error, which names the card.
Cards from SBC storage (`pile: 'storage'`) are placed directly, one by one like club cards, as the Web App does from
its "SBC Storage" search; `spend` marks them `from: 'storage'`.

Show the user `filled`, `canSubmit` and every line of `notes`, as they are. For each `tookFrom` entry, say which saved
SBC lost the card (`card`, `setName`, `challengeName`). Say that no card left another saved SBC only when
`tookFromChecked` is true and `tookFrom` is empty. `tookFrom` makes no EA call: it uses only the SBC lists and saved
squads the plugin already read in this session, so `tookFromChecked` is often false (the note says what is unknown).

One question for the whole SBC: `solve().summary` lists every outgoing card (name, rating, tradeable, price), the cards
to buy with their max after the automatic steps, `totalCoins`, the reward and the saved SBCs known to lose cards;
`summary.question` states them all and starts with its id "[plan sq-…]": keep it, also in a translation (a quote
binds to the summary whose id it carries). Show the table, ask that question (his language, nothing left out), options
"Submit" / "Cancel". His pick covers this plan only. Club answer: `fill(setId, challengeId, { planToken, confirmation:
'<question> → <pick>' })`, then `submit` with the same quote, unless `fill` notes that the yes does not cover the
submit (a saved SBC not named, or not every one checked; often so, as `tookFrom` is checked only from lists already
read): then show `tookFrom` and ask the submit question again. With buys:
the summary yes covers `snipeStart` (do not ask the snipe question again) while the plan carries `planToken` (no overpay, bids or raise, numbers not
above the summary); otherwise ask with the plan's numbers. After the snipe, when `snipeStatus().coveredBySummary` is
true, submit at once with `summaryQuote` (no new question; one chat line says what was bought and paid). Else ask
with `snipeStatus().submitQuestion`. The summary names the 85+ and valuable cards on their own lines, so its yes
covers them: no separate question. A new `solve` makes the old summary invalid: ask again. After a stop of the
snipe, `solve` again: the bought cards are in the club, so its question names only the cards still to buy.
