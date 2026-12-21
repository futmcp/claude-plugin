# Data and privacy

The privacy policy of futmcp.com is the authority: https://futmcp.com/privacy. This page is a short summary
for the plugin.

- Your club: the page code reads it in the page's memory.
- Price lookups (`GET /v1/items/batch?ids=…`, the sales, live lots and price history of one card, a card
  search, the list of live SBCs): Price lookups send the ids of the cards to price in the web address. Our
  request log records your network address and the path, not the parameters after the question mark, so
  the ids of a batch price lookup and the filters of a card search are not logged. The sales, live lots
  and price history of one card have the card id in the path, so the log holds that one id. A card id
  names the card type, not your copy of a card.
- Account hash: when you are signed in, price lookups, solve, advice and best-squad requests, usage
  reports and price alert requests carry the header `X-Futmcp-Account`, a SHA-256 hash of your EA persona id (never the id itself). futmcp.com
  hashes it again with its secret key and keeps daily call counts per account for about six months. Pack reports
  never carry it.
- Solve and advice (`POST /v1/solve`, `POST /v1/advise`): Solve and advice requests send your cards, coins
  and SBC progress in the request body. The server uses them in memory to answer and does not store or
  log them.
- Usage reports (`POST /v1/feedback`, every 10 minutes and at the end of a task): counts of how the
  page's own calls went (result, time range, EA and FUTMCP status, the id of an SBC challenge it
  solved, plugin version, AI host, platform) and fixed codes from a closed list that your AI agent
  adds about the conversation. A usage report holds no club data, no card, no coins and no words of
  yours. It carries the account hash; futmcp.com keeps the counts per UTC day for about six months. The Web
  App window shows a line at the first report. To stop the reports, ask your AI agent.
- Notes to the developers: only when you ask. The agent shows you the exact text (at most 280
  characters) and sends it only after your yes; futmcp.com keeps it with the UTC day, the account
  hash and the plugin version for about six months.
- Price alerts (`/v1/alerts`, when you ask about your alerts, and once when the plan of the day opens, to read the alerts that fired): Price alerts that you ask for in the plugin are stored under the keyed account hash: the card id, the platform, the level, an optional label and the alerts that fired. A fired alert is kept for 7 days. We delete your alerts when you delete them, and all of them after 30 days without an alert request or a Discord alert message.
- Discord alerts (`/v1/alerts/discord`, only when you use them): When you connect Discord, you sign in on Discord's own page and allow FUTMCP to read your Discord user and to add you to the FUTMCP Discord server, because Discord sends a direct message only to a member of a shared server. Under the keyed account hash we store your Discord user id, your Discord display name, the id of the direct message channel and the time you connected. We use them only to send you the price alerts of this EA account that fired. The plugin asks futmcp.com about your Discord link only when you ask to connect or stop Discord alerts, after the first alert you create in a session, and when the plan of the day opens and one of your alerts fired. We do not keep the sign-in token from Discord. We keep the link until you ask your AI agent to stop Discord alerts, or we delete it with the alerts after 30 days without an alert request or a Discord alert message.
- Best squad (`POST /v1/best-squad`): A best-squad request sends your cards, your active squad, your coins
  as the budget and the options you chose in the request body. The server uses them in memory to answer
  and does not store or log them.
- Your network address: to count the hourly limit, futmcp.com keeps only a keyed hash of your network
  identity (HMAC-SHA-256 with a secret key that only our server has), in counters that expire within
  25 hours.
- Stored by futmcp.com, not about you (apart from the usage reports, notes, price alerts and the Discord link above): the SBC definitions that the page read (requirements, formation,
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
