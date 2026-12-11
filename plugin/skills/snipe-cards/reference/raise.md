## Pay more: overpay and snipeRaise

Paying more costs the user real coins. Never overpay or raise on your own, not even by one price step. You may
propose a number with the choice tool, the question naming the card, the new max and the new total ("Raise Azizi
to 550, total 1 450?", "Raise" / "Keep"); the user decides.
`confirmation` is always the user's own words from his chat message, quoted exactly (when he picked an option in the
choice tool, the question with that option; an "Other" answer as typed); never words he did not write or pick.

Overpay in the plan:

1. Only after the user said yes to the overpay amount, run
   `snipePlan(setId, challengeId, { buyMode: 'snipe', overpay: { percent: 10 } })` or `{ overpay: { coins: 200 } }`
   (percent 0 to 30, coins 0 to 5 000).
2. Show each card's `pluginMax`, `overpay` and `maxPrice`, and `totalLimit` next to `pluginTotal`. Every overpay
   is capped at the plugin's price × 1.3 (at least one price step); `capped: true` got less than asked: say so.
3. Ask for a yes on these exact numbers, then `snipeStart({ ...plan, confirmation: '<his words>' })`. Without
   `confirmation` an overpay plan is refused; `snipeStart` never accepts a price above the plan.

When a card is dropped: after its steps (`reference/steps.md`) and 12 more searches with no lot at or under its max,
the snipe drops the card (`snipeStatus().dropped`) and goes on; with no card left
it stops with `no_listings`. Tell the user each dropped card, its max and the lowest price seen (`lowestSeen`: one
search in six has no max filter; it only looks and never buys; null: none seen). Offer a raise with one number, or
a new plan without the card: "Azizi: max 4 700 after its steps, lowest seen 5 000. Raise to 5 000, or plan without
Azizi?" That plan: `solve(setId, challengeId, { excludeDefIds: [<defId>] })` after the stop (FUTMCP prices, no
market search, a new yes).

`snipeRaise`: only after the user said yes to that exact number, run
`snipeRaise(defId, newMax, { confirmation: '<his words>' })`. The new max must be on the EA price step, at most
`lowestSeen` × 1.1 and at most the plugin's price × 1.3 (at least one step). Report `from`, `to`, `totalLimit`.
For a cheap card the two steps use most of that × 1.3 room: when the next price step is above the cap, say that no
raise is possible and offer none.

- While the snipe runs, the raise applies at once and a dropped card is searched again. A buy in flight: wait a few
  seconds and send the same raise again.
- If no price was seen yet, the next search of the card checks it: poll `snipeStatus()` until `left[].lowestSeen`
  is there, then try again.
- If the snipe already stopped (`no_listings`, `time`, `user` or `limit`, at most 10 minutes ago), the answer has a
  `plan` with every card not bought; dropped cards you did not raise keep their max and may drop again. Raise every
  card you want before `snipeStart`. Show the plan and ask: "Continue the snipe with these prices?" The question
  names each card's `maxPrice` and `maxAfterSteps` (steps not used yet still run) with the bracket of
  `reference/steps.md`, for example "Continue: 2 cards, up to 400 each (+1 step if no lots: up to 450), total up to 900?"
  ("Continue" / "Stop"). Then run `snipeStart({ ...plan, confirmation: '<question → his pick now>' })` (this new pick, not the raise words). If
  `plan.uncheckedReason` is set or `plan.unverified` is not empty, the question says so again (`reference/snipe.md`);
  set `acceptUnchecked` and set `acceptUnverified` only after his new yes.
- A raise is refused after a buy that may have happened (`uncertain`), and after a `limit` stop with
  `limitBy: 'coins'` (the account has too few coins).
