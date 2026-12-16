## How to show the advice list

Short: nobody reads a long list. The user sees at most three SBCs and one line for the rest.

1. Show at most three SBCs: the first three rows in the server order (most profitable first: verdict, then reward
   minus cost; an Upgrade with no known gain after the rest; `lastPriority` rows last of all). Never pick by low cost
   alone. One table: | SBC | Coins | Reward | Ends |. Coins: `cost.coins`. Reward: the `text` of each `reward.parts`
   item, joined with ", " ("—" when there are none). Ends: `ends` (unix seconds) as the time left, "—" when null.
   Under the table, when more rows are left, one line: "N more SBCs can be done: say if you want to see them." Show
   the other rows, up to 15, only when the user asks; then add the columns Verdict, Sellable cards, Fodder, Reward
   value (usual / average) and Reward tradeable (`rewardTradeable` as a word: tradeable, untradeable, mixed, — for
   `none`, unknown).
   The rules 2 to 9 below are for a question about one SBC or for the long list on request. In the short table,
   say only the lines that change the choice: `withHeld` (rule 4) and `makesPaid` (rule 5).
2. Verdict words as they are: `Do`, `About even`, `Gamble`, `Skip`, `Your call`, `Unknown` (`do`, `even`, `gamble`,
   `skip`, `your_call`, `unknown`); the `why` sentence as the server gave it, translated but not reworded.
3. Coins, Sellable cards, Fodder are `cost.coins`, `cost.sellable`, `cost.fodder`. Fodder: what the untradeable 75+
   cards would cost to buy, not coins that leave the account; untradeable cards below 75 count their quick-sell
   value, often 0.
4. `withHeld`: a line under its row, "with your 85+ cards: …". Say once how many cards are held back (`held`: 85+ and
   new this session 80+; `reference/cards.md`).
5. `makesPaid`: "doing A first makes B cost N coins instead of 0". Nothing else is a conflict.
6. `cost.basis: 'published'`: "price from your club not checked yet". `unknownSets` above 0: one line "N SBCs are not
   priced from your club yet; they come with the next lists". `Unknown` rows: say what is missing as given ("pack
   seen 7 of 20 times"). A reward with `atLeast`: "at least N (published pack data, not openings)", never as the
   pack's value. A row's `set` is the whole set: one more line with its cost and verdict. Show every note.
7. Store view (`store`, beside the market verdict, never instead of it): add the column "By store" with
   `store.verdict` and `store.reward.coins` ("at least" when `atLeast`; "—" when null). Under the table, per SBC, name
   every reward of `store.reward.lines`, also the ones without a price: a pack with its store price (`store.match`
   `same`: "sold in the store for N"; `similar`: "like <store.name>: about N, perPlayer per player"), a player by name
   with "no price", and the `why` of each line without a price. Say once that store packs cost several times the
   market, so the market verdict decides. `set.store` is the same for the set reward.
8. Below the table one line from `also`: packs to open, cards in the unassigned pile, expired lots.
9. A one-click row (`type: 'one_click'`) with `scoreTarget`: add the target to its name, for example "45 OVR Challenge
   (100 000 Item Score)"; the number in such a name is only the minimum rating. Say the coins per 1 000 points
   (`cost.total` / `scoreTarget` × 1 000). Rows of one set with the same name and target: one line with the count
   ("× 5"). The challenge reward is often a small pack; the point of such sets is their set reward (the `set` line).
