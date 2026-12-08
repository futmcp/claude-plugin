## Brick and one-click SBCs

- Brick SBC (`type: BRICK_CHALLENGE`, for example "Daily Login Upgrade"): `solve`, `fill` and the snipe work as for
  a normal challenge. Locked slots are never filled, and the plugin never fills more cards than the number of players
  the challenge asks for ("Players: N"), from the first open slot. If `solve` says that the number of players is not
  known, say so and stop: do not fill the challenge. If a note says the number is not confirmed, tell the user before
  a fill.
- One-click SBC (`type: ONE_CLICK_CHALLENGE`): supported, with no squad: cards are exchanged for their score until
  the target. `fill` and `submit` refuse it; `solve` and `oneClickSubmit` do it: read `reference/oneclick.md`.
