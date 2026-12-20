## Find the SBC

"Which SBCs are worth doing" is the advice list (skill `sbc-advice`). `sets()` finds a set by name or tab:
- `await window.futmcpSbc.sets()`: one EA call for all sets, plus one FUTMCP call. Each set has `type`
  (`OPEN_CHALLENGE`, `ONE_CLICK_CHALLENGE` or `MIXED`), `supported` (an estimate from the published texts; `null`:
  FUTMCP does not know it yet, or `futmcpEmpty: true`), `category` (the hub tab; `sets({ category: 'Foundations' })`
  lists one tab), `repeatable`, `repeatsLeft`, `challengesDone` of `challengesTotal`, and its `challenges`. Show every
  line of `notes`. When the user must pick a set or a challenge, offer them as selectable options ("Rules that always apply").
- Finished sets (`done: true`) are hidden (a note counts them), and so are sets this account cannot do now (not
  started yet, expired; a second note counts them; `advise()` names them in a note too). Show them only when the user asks:
  `sets({ includeDone: true })`. Never propose a done set or a challenge with `done: true`.
- `reward` of a set is its reward as one line (EA texts, for example "Star Performer Pavlović (untradeable)"); no key:
  not known. Show it in a Reward column of every SBC table.
- One-click sets (`oneClick: true`, `type: ONE_CLICK_CHALLENGE`, `scoreTarget`) are supported SBCs. Every answer to
  "which SBCs are available" lists squad AND one-click sets: one-click with type "one-click" and the score target
  (`scoreTarget` of the set or challenge), or in their own table. Never leave them out.
- `await window.futmcpSbc.sets(setId)` reads one set from the page: its challenges, their requirements and the exact
  `supported` flag. Call it only for the set the user chose. Never call `sets(setId)` in a loop over many sets: each
  call is an EA call, and many calls in a row make EA limit the account. Each challenge there has `done`: never offer
  a challenge with `done: true`. `solve`, `fill`, `snipePlan` and `submit` refuse a done challenge ("is already
  done"): tell the user that this SBC is finished and offer another one.
- Pass `setId` and `challengeId` from the same answer: the set's `id` and an `id` from its `challenges`. Never guess
  a set id. "Challenge … is not in set …" means the pair is wrong: use the set the error names, or read `sets()` again.
- `supported: false` in the overview is only an estimate from the texts. Before you refuse a set for it, check the set
  with `sets(setId)` (the exact `supported` flag from the page); refuse only when that says `false` too. Challenges
  with `supported: false` there are not supported: say so and do not try them. Brick and one-click SBCs work too:
  read `reference/special.md`.
