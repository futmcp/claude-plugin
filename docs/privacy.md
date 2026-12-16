# Data and privacy

The privacy policy of futmcp.com is the authority: https://futmcp.com/privacy. This page is a short summary
for the plugin.

- Your club: the page code reads it in the page's memory.
- Price lookups (`GET /v1/items/batch?ids=…`, the sales, live lots and price history of one card, a card
  search, the list of live SBCs): Price lookups send the ids of the cards to price in the web address. Our
  request log records your network address and the path, not the parameters after the question mark, so
  the ids of a batch price lookup and the filters of a card search are not logged. The sales, live lots
  and price history of one card have the card id in the path, so the log holds that one id. Nothing links
  these requests to an EA account. A card id names the card type, not your copy of a card.
- Solve and advice (`POST /v1/solve`, `POST /v1/advise`): Solve and advice requests send your cards, coins
  and SBC progress in the request body. The server uses them in memory to answer and does not store or
  log them.
- Best squad (`POST /v1/best-squad`): A best-squad request sends your cards, your active squad, your coins
  as the budget and the options you chose in the request body. The server uses them in memory to answer
  and does not store or log them.
- Your network address: to count the hourly limit, futmcp.com keeps only a keyed hash of your network
  identity (HMAC-SHA-256 with a secret key that only our server has), in counters that expire within
  25 hours.
- Stored by futmcp.com, not about you: the SBC definitions that the page read (requirements, formation,
  slots, rewards: EA content, the same for every user), and an anonymous report after each pack that the
  page opened (pack id, UTC day, counts of player cards by rating and rarity; no account, no item ids,
  no network address; the server keeps daily totals per pack).
- Sent, not stored: an advice request can carry EA's names, descriptions and odds of the packs that SBC
  rewards give and of the packs that futmcp.com could not value yet. This is EA's own text, the same for
  every user.
- In the tab only (`sessionStorage`): the cards bought for an SBC (card id, item id, name and price),
  one-click plans, submit locks and the account the state belongs to, so that work can go on after a
  reload; the item ids of the cards you protect. It never holds your
  club and never leaves your browser.
- Protected cards: You can name cards to protect. The page code then refuses, before any EA call, every
  plan that would give one of them away or sell it: an SBC fill, submit or one-click exchange, a buy run
  for an SBC whose squad holds one, a listing or a quick sell. Moving a protected card to your club or to
  SBC storage is allowed. The list holds only item ids; it stays in the tab's `sessionStorage` until you
  close the tab, and the list itself is not sent to any server.
- In the browser (`localStorage`): a short digest of your last session (its time, the coin balance, the
  SBC set ids with their progress and a few counters; no card list), your settings (the
  protected rating, the detail level), and the ids of packs that futmcp.com could not value
  yet. The digest stays in your browser; only its time is sent to futmcp.com with the advice request.
- Never: your EA password, your EA login codes, your payment data.
- The plugin needs no futmcp.com account.
