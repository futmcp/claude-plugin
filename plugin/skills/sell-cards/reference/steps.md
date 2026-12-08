## Auto price steps when no lot

When nobody sells a card at its max, the snipe raises that max by itself: after 4 searches in a
row with no lot at or under it, by one EA price step; after 4 more, by a second step. Never more than two steps, and
never above the card's overpay cap (the plugin's price × 1.3, at least one step): a card at that cap does not step.
A filter slot steps each open place; a bid run steps each open card's bid max after 4 rounds with no lot at or under the max.

1. Each plan card has `maxPrice` (the start max) and `maxAfterSteps` (the max after both steps); filter places and
   slots have `maxAfterSteps` too. `totalLimit` is the sum of the `maxAfterSteps`: the worst case. Say both numbers,
   and the buy question names them, for example "Buy 3 cards, up to 450 each (+2 steps if no lots: up to 550), total up
   to 1 650, 15 min". When `maxAfterSteps` equals `maxPrice`, leave out the part in brackets. A bid plan with
   `maxPerCard` never steps above that number.
2. That one pick covers the steps: never ask again for a step, and never call `snipeRaise` for one. A lower
   `maxPrice` in the plan lowers its steps too; the snipe never goes above the plan's `maxAfterSteps`. Before each
   buy, the coins really spent plus the lot price must stay within `totalLimit`.
3. `snipeStatus()`: `left[].maxAfterSteps` and `left[].stepsUsed` for cards, `filters[].places[]` (`maxPrice`,
   `maxAfterSteps`, `stepsUsed`) for open places. Each step is a journal entry (`snipe.step`, in a bid run
   `bid.step`). Report it, for example "No lot of Azizi at 450: the max is now 500 (step 1 of 2)".
4. A card or slot is dropped (`no_listings`) only after its steps and 12 more searches with no lot; the `raise`
   suggestion of a slot comes only after its steps.
5. Above `maxAfterSteps`: only `snipeRaise` after the user's yes on the exact number (`reference/raise.md`); a bid run
   needs a new bid plan and a new pick.
