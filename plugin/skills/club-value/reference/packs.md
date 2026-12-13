## Open own packs on request

Before SBCs, ask about packs only once per plan, in the same call of the choice tool as the plan question
(`reference/plan.md`): options "Now", "After" and "No". Never ask about packs before each SBC or after each submit.
Open packs only after that pick, his "Open" below, or when he asks for it in the chat. Never open a pack without that, or as part of
another step. The plugin opens only the user's own packs (Store, My Packs) and never buys a store pack.

1. `await window.futmcpSbc.myPacks()` lists the own packs: `packId`, `name`, `tradeable`, `count`, `playerPick`. The
   plugin does not open a player pick pack: the user opens it in the Web App and picks himself.
2. After the packs pick of the plan question (`reference/plan.md`), ask nothing: open as he picked. Else ask with the
   choice tool. The question says which packs and how many, for example "Open 2 packs: 3x 79+
   Gold Players Pack (2)?", options "Open" and "Cancel".
3. After his pick, run `await window.futmcpSbc.openPacks({ packIds: [20195, 20195], confirmation: '<his words, or
   question → his pick>' })`, each id once per pack. Prefer `packIds` from `myPacks()` over `all: true`. When the same id
   is in My Packs both tradeable and untradeable, pass `{ packId, tradeable }` for the kind he chose. At most 3
   packs per call. It opens them one by one via the EA queue.
4. EA opens no pack while items remain in the unassigned pile. If the call says so, ask the user to sort them in the
   Web App first.
5. Each card goes where the Web App would put it: a new card to the club, a tradeable duplicate to the transfer list
   (not listed for sale), an untradeable duplicate to SBC storage when the page allows it. Every other card stays in
   the unassigned pile: `leftInUnassigned`, with `why`.
6. Comment the content for the user: for each pack the cards (`name`, `rating`, `position`, `version`,
   `tradeable`, FUTMCP `price`, `duplicate`, `where`), then `summary.best`, `summary.tradeableValue` (FUTMCP value of the tradeable
   cards; an untradeable card cannot be sold) and `summary.usefulFor` (SBCs loaded in this session that a card fits;
   only a hint, `solve` checks). Show `stopped`, `notOpened`, `unknown` and every note as they are.
   Then judge them: `reference/packvalue.md`.
7. Quick sell never runs on your own. When `leftInUnassigned` is not empty, ask a separate question with the choice
   tool that names the cards and their quick sell value, and each tradeable card's FUTMCP `price` next to its quick
   sell value, for example "Quick sell Tanikawa (79, untradeable) for 561 coins?", options "Sell" and "Keep". After his yes, run
   `openPacks({ allowQuickSell: { itemIds: [...], confirmation: '<his words>' } })`; add `packIds` and
   `confirmation` to open the next packs in the same call. A tradeable card whose FUTMCP price is above its quick
   sell value, or unknown, is sold only with `acceptBelowMarket: true` in `allowQuickSell`, after his yes to selling
   it below the market. Only cards that `openPacks` left in the unassigned pile in this session can be quick sold.
8. Nothing is retried. A pack in `unknown` may or may not be open: ask the user to look at My Packs and the
   unassigned pile; never call `openPacks` again for it on your own. With `retryInS`, wait at least that long and ask
   him again before the next call.

Unassigned cards block opening packs. `sendUnassignedToClub()` only makes a plan (`toClub`, `toStorage` for
duplicates, `stays`, `question`); after his pick run it with `{ planToken, confirmation: '<question> → <pick>' }`.
Offer it once, at the end of the SBC plan (`reference/plan.md`, step 8). It never sells a card.
