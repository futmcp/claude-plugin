## Sell club cards on request

Sell only on his ask or his pick of the cleanup sale (`reference/cleanup.md`). Never list without his pick of the cards and prices.

1. `await window.futmcpSbc.sellAdvice()` reads the club and the transfer list (read only) and gives `rows`: tradeable
   cards only, most valuable first, at most 30 (`sellAdvice({ offset: nextOffset })` gives the next ones). Named
   cards: `sellAdvice({ itemIds })` (up to 30, no pages). The read is reused 5 minutes (`fresh: true` reads now). Show them as a
   table: | Name | Rating | Where | Marks | Advice | Paid | Buy now | Start | Net | Why |. Paid: `boughtFor` (the
   market price he paid; empty for pack and SBC cards). Where: `where` (`state` for the
   transfer list: expired, unlisted). Marks: `marks` as they are ("in squad", "in SBC …"): such a card is still offered,
   tell the user that selling it empties that slot. Advice: "sell now", "wait until <waitLabel>", "hold" or "keep for
   SBC" (`keep_for_sbc`: the mark "needed for SBC …" names an SBC worth doing; do not offer it, and plan it only when
   the user asks to sell that card, with `sellReserved: true` on the card or `sellPlan(cards, { sellReserved: true })`); Why: the first `reasons`. Net is after the 5 % EA tax. A card with `buyNow` null has no price: say why.
2. Say `transferList` as it is: used, free slots of 100. Cards from the club need a free slot; cards already on the
   transfer list do not. Show every note.
3. The user picks the cards and may change prices. Then
   `await window.futmcpSbc.sellPlan([{ itemId }, { itemId, buyNow: 1300 }])` (start defaults to one EA step below buy
   now; EA steps: 50 under 1 000, 100 under 10 000, 250 under 50 000, 500 under 100 000, then 1 000). Any
   tradeable card works, from any advice page or relistPlan. Show the plan
   as a table with the totals, `notPlanned` (no free slot) and every note (a price above the cheapest live lot may not
   sell).
4. Ask with the choice tool. The question is the plan's `label` as it is, with its facts, for example "List 2 cards
   for 5 890 coins after the 5 % tax, 1 hour (1 in squad/SBC, 1 priced >20 % below typical)?"; name the marked and
   cheap cards in it, and each card "below the price paid" with what he paid and gets after the tax. Options "List" and "Cancel". Duration is 1 hour. Marked cards go last.
5. Only after his pick: `await window.futmcpSbc.sellStart(plan.planId, { confirmation: '<question → his pick>' })`. It
   moves each club card to the transfer list and lists it, one by one through the EA queue, 3 s apart (EA blocks
   faster listings), so a plan has at most 10 cards. A plan works once and for 10 minutes; a new price or list needs
   a new plan and a new pick.
6. Report `listed` (with `totalNet`), `notListed` with each `reason`, `stopped` and the notes. Nothing is retried. A
   card in `unknown` may or may not be listed (or moved): every sell call is refused until the user looked at the
   transfer list and said what he saw; then `sellAcknowledge({ confirmation: '<his words>' })`. With `retryInS`, wait
   and ask again before a new plan.
7. Expired lots: on his ask or in the cleanup sale he picked, `await window.futmcpSbc.relistPlan()` gives a plan with prices
   recomputed the same way (and `rows`); show it, ask the same way ("Relist …"), then `sellStart`. To change a price,
   `sellPlan` with those item ids. Never relist alone.
8. "Wait until" is advice only: the plugin does not wait or list later by itself. Quick sell is not part of this; it
   stays in `reference/packs.md`.
9. One call has 45 s: never loop over pages in it. After a timeout, `currentCall()` says what runs; `cancel()` stops it.
