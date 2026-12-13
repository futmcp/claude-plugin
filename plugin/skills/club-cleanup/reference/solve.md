## Find the cheapest squad

`await window.futmcpSbc.solve(setId, challengeId, { exclude, excludeDefIds, preferBought, preferKeep, useTransferList,
useUnassigned, useStorage })` returns the cheapest squad. Set a `use…` option to false
only when the user asks to keep that pile out. No market search: `reference/live.md`.

The squad is solved on the FUTMCP server. If `solve` answers "The solve server is unavailable right now …", say
exactly that: nothing was solved or changed. Never build a squad yourself or call `solve` in a loop; wait about a
minute, then run it once more.

- "Do not use this card of mine": put the item ids of those club cards in `exclude`.
- "Try other players" or "not this player": put the `defId` of each card he rejected from the previous answer
  (`market.buy`, or the slot of a club card) in `excludeDefIds`: that player is left out in every version, club and
  market. Keep the players he rejected before for the same challenge. Say the `excludeDefIds:` note.
- Club first, owned or unused cards: `reference/club-first.md`.
- A budget the user gives: `solve(setId, challengeId, { budget: { maxCoins, maxTradeableValue, protect: [itemId, …]
  } })`. `solve` never answers above it (the reason says so), `snipePlan` keeps `totalLimit` within `maxCoins`, and
  one-click options above it are not offered. A new budget needs a new `solve`.

Cards bought before (a snipe stopped, or a new plan for the same challenge): run `solve` again with the default (do
not pass `preferBought`). Cards bought for this challenge in this page session count at 0 coins, and the plugin first
looks for a squad that uses all of them. Then:
- `boughtUsed`: the bought cards the answer keeps; say they are used again, not bought again.
- `wasted` above 0: tell the user first, with the names from `boughtUnused`, for example: "This plan does not use
  Ifnaoui (bought for 450): 450 coins already spent are lost, unless you sell the card or use it in another SBC."
  Then ask if he wants this plan (selectable options, as the rules say).
- A bought card in the unassigned pile is used like a club card (`fill` moves it to the club first). If a note says
  it was not used (`useUnassigned: false`, or the club has the same card), say so.
- Pass `preferBought: false` only when the user asks for a plan that may leave the bought cards out. Report
  `wasted` then too.

Show the user:
- the club answer: the cards of the answer, and that it costs nothing when the club has an answer. When `pageCheck`
  says it meets the requirements, present it as confirmed by EA (the page itself checked it);
- the market answer and the saving (`market.saving`, coins saved against the club answer or `null`), with the cards
  to buy and their prices. When `market.pageChecked` is true, say it is "confirmed by EA with concept players"
  (checked before any buy); else it is the plugin's estimate,
  not checked by EA (`market.uncheckedReason` says why), and a buy needs the user's own yes to that (`reference/snipe.md`);
- `market.rejectedByEa`: EA accepted no market answer, so there is nothing to buy: say `market.detail`;
- if `market.unverified` is not empty, say: "the market answer uses requirement readings EA has not confirmed yet;
  EA checks only after the cards are bought", and list those requirements;
- every line of `notes` and every card in `club.skipped`, as they are. Do not hide a note;
- when `timings.totalMs` is above 10 000, how long it took and its slowest part.

`solve` gives one answer: the cheapest in coins; among squads of the same coins, the lowest ratings. Cards rated 80+
are used like any other card. `preferKeep` only on the user's request; `reference/keep.md` says how.
