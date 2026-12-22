## Club first and the cards the user owns

- The club goes first by default: tradeable club cards priced up to the `preferClub` setting (500 coins unless the user
  changed it) count 0 coins in `solve`, so the market buys only what the club does not have. The summary shows their
  real price. Say the `preferClub:` note in one short line.
- "Use my club first" or "use my cheap cards": `solve(…, { preferClub: 1000 })` (a number from 200 to 5 000 is the price
  for this solve; `false` turns it off for this solve). To keep it, ask the user a settings question, then
  `setSettings({ preferClub: 1000 }, { confirmation: '<question → his pick>' })` (0 turns it off).
- A note "The club alone can do this SBC" comes with an answer that buys: tell the user both ways and their coins
  before his yes to the buys.
- `clubMatches` (with a market answer or `preferClub`): for each club, league or nation requirement, the user's cards
  that fit it and `why` each one is not taken (in the active squad, held back 85+, more coins than the cheapest squad
  needs …). When the user asks why his cards are not used, show the table | Requirement | Card | Rating | Why |.
- `findCards` gives each card's `club`, `league` and `nation` (EA id and name) and `inActiveSquad`.
- The market never buys a card the user already owns (the same version, anywhere: club, squads, SBC storage,
  transfer list, unassigned): its copy cannot go to the club. A card in the active squad is never used in an SBC
  (EA refuses it): when the user wants it there, he takes it out of the squad in the Web App (0 coins), then `solve`
  with `freshClub: true`. `submit` refuses a squad with an active squad card before it sends anything.
