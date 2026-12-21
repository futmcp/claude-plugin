# FUTMCP plugin

An AI agent for your EA FC Ultimate Team club in the EA Web App: a plan of the day, what is new from EA, SBCs at the lowest coin cost, buy and sell cards, open packs, club value and card prices. Uses the futmcp.com market data.

The skills tell the AI agent how to work; the page code they load runs inside the EA Web App tab.

Free. Unofficial. Not affiliated with Electronic Arts.

## Install

Claude Code:

    /plugin marketplace add futmcp/claude-plugin
    /plugin install futmcp@futmcp

Claude Desktop: Customize → Plugins → Add → Add marketplace → `futmcp/claude-plugin`. Then connect the FUTMCP connector.

The plugin runs no program on your computer. The skills use Claude in Chrome or the built-in browser of Claude. If
Claude has neither on a Mac or on Windows, install the optional plugin `futmcp-browser` from the same marketplace
(`/plugin install futmcp-browser@futmcp`): it opens the Web App in a separate window of your Chrome or Edge.

Also for ChatGPT: the same skills run in the ChatGPT desktop app on macOS. See https://futmcp.com/chatgpt.

## Start here

Ask "what do I do in my club today?" The `club-assistant` skill first gives what is new from EA and what ends
within 48 hours, before the Web App is open. Then it reads your club once, shows at most three actions in
order, and hands each one to the skill that does it. Every action that spends coins, submits an SBC, sells a card or
opens a pack waits for your yes.

## Skills

| Skill | Use it to |
|---|---|
| `club-assistant` | get a short plan of what to do in your club today, then run each step with your yes |
| `club-cleanup` | see what to sell now from your club and squad, which SBCs to do, and do it all with one yes |
| `best-squad` | build the best squad from your club for your coins: formation, chemistry styles, the cards to buy with one yes |
| `sbc` | solve an SBC at the lowest coin cost (squad SBCs and one-click SBCs with a points target), fill the squad, submit after your yes |
| `sbc-advice` | find which SBCs are worth doing now for your club, which new SBCs are worth it, a daily round of free SBCs |
| `buy-cards` | buy the cards you name or the cards an SBC needs, at your max price |
| `snipe-cards` | buy cards below their market price: wait for a cheap lot and buy it within your max |
| `open-packs` | open your packs, claim rewards and objective rewards, sort the new cards and the unassigned pile |
| `sell-cards` | find what to sell, list, relist expired lots, clear sold lots |
| `club-value` | see what your club is worth and get a cleanup plan |
| `price-alerts` | get told when a card's price crosses your level: the alert waits in the chat, and comes to your Discord too when you connect it |
| `web-app` | connect the Web App, find out why it does not work, get a session report |
| `card-prices` | look up card prices, versions, sales and price history (no Web App) |
| `ea-news` | see what is new from EA: new SBCs and promos, what is live now, and what ends within 48 hours (no Web App) |

Every skill that works in the Web App carries the same rules and the same signed bootstrap.

## What runs in your browser

To start, the skill runs one short JavaScript expression (the bootstrap) in the EA Web App tab. The bootstrap
downloads the plugin's page code from futmcp.com and runs it with `eval`. Downloading and running code looks
risky, and some agents' checks stop it at first. These checks protect you:

1. **A fixed public key is in the skill.** The bootstrap carries the plugin's public signing key (ECDSA P-256). The
   key is in the files you installed, not on the server. The private key never leaves the publisher.
2. **The version file must carry a valid signature.** The bootstrap first reads `https://futmcp.com/plugin/latest.json`.
   That file names the version, the SHA-256 hash of the code file and an issue time, signed with the private key. The
   bootstrap checks the signature with the browser's own `crypto.subtle`. A wrong or missing signature, a malformed
   file or a missing field stops it: nothing runs.
3. **The code must match the signed hash byte for byte.** The bootstrap downloads `sbc-<version>.js`, computes its
   SHA-256 and runs it only when the hash equals the signed one. A changed byte (a hacked server, a proxy, a cache)
   gives another hash, and nothing runs.
4. **No rollback.** The tab remembers the issue time of the code it loaded. An older signed version is refused, so a
   replayed old file cannot bring back fixed bugs.
5. **It runs only on the Web App.** On any other page (for example the EA sign-in page) the bootstrap downloads and
   runs nothing; it waits 20 seconds and answers `notWebApp`.
6. **One version per page.** The first version a page loaded stays in force: the page object is frozen and cannot be
   replaced by later code. A new version starts only after a reload of the tab.
7. **The instructions are in the installed skills.** The page code returns functions and data. It keeps one update
   channel: `guide('<skill>')` may return a newer text of one skill's task inside the signed file, empty unless a fix
   ships before a plugin release. It can never change the rules of the installed skill (no submit, buy, sell or pack
   opening without your yes; every action on screen). The page also publishes an `api` level, and a skill stops before
   any EA action when the levels do not match.

So the code that runs is exactly the code the publisher signed. The server, the network and the CDN cannot change it.

The page code and a newer text of a skill's instructions can change from futmcp.com without a reinstall. The
signature and the SHA-256 cover both: the newer instructions are part of the signed page code file. The hard rules
are in the files you installed, and an update cannot change them: your yes before any coin spend, submit, sale,
quick sell or pack opening, and every action visible on the Web App screen. An update text never carries these
rules, and the installed skill tells Claude to ignore any part of an update that says otherwise. The build flag
`--no-update-channel` makes skills without this channel.

## What the page code does and does not do

- It reads your club in the page's memory. These requests to futmcp.com carry data from the page:
  - Price lookups: `GET /v1/items/batch?ids=…` (prices of up to 100 cards), `GET /v1/items/{id}/sales`, `/trades` and
    `/prices` of one card, `GET /v1/items?…` (a card search by rating, league, nation, club, name or version) and
    `GET /v1/sbcs`. The ids are cards of your club, your transfer list, a pack you opened or a card you plan to buy.
    A card id names the card type, not your copy of a card. Price lookups send the ids of the cards to price in the web
    address. Our request log records your network address and the path, not the parameters after the question mark,
    so the ids of a batch price lookup and the filters of a card search are not logged. The sales, live lots and price
    history of one card have the card id in the path, so the log holds that one id.
  - Account hash: when you are signed in, price lookups, solve, advice and best-squad requests, usage reports and
    price alert requests carry the header `X-Futmcp-Account`, a SHA-256 hash of your EA persona id (never the id itself). futmcp.com hashes
    it again with its secret key and keeps daily call counts per account for about six months. Pack reports never
    carry it.
  - Solve and advice: `POST /v1/solve` and `POST /v1/advise`. Solve and advice requests send your cards, coins and SBC
    progress in the request body. The server uses them in memory to answer and does not store or log them. Both send
    each card's id, rating, rarity, positions, club, league and nation; a solve also sends the EA item id of your copy
    of each card, an advice request numbers the cards instead and adds your packs, the SBC challenges the page read and
    the time of your last session. Log lines of these requests hold the body size, the number of cards, the status and
    the time.
  - Pack report: `POST /v1/pack-report`, see below. The web server writes no request log line for a pack report, and
    the API line for it has no network hash.
  - Usage report: `POST /v1/feedback`, every 10 minutes and at the end of a task. Counts of how the page's own calls
    went: the result and a time range of each call or step, the status of EA and FUTMCP answers, the id of an SBC
    challenge it solved, the plugin version, the AI host and the platform, and fixed codes from a closed list that your
    AI agent adds about the conversation (for example that you corrected a plan). A usage report holds no club data,
    no card, no coins and no words of yours. It carries the account hash; futmcp.com keeps the counts per UTC day for
    about six months. The web server writes no request log line for it, and the API line has no network hash. The Web App
    window shows a line at the first report. To stop the reports, ask your AI agent (`feedback: 'off'`).
  - Note to the developers: only when you ask for it. The agent shows you the exact text (at most 280 characters) and
    sends it with the usage report route only after your yes. futmcp.com keeps the text with the UTC day, the account
    hash and the plugin version for about six months.
  - Price alerts: `/v1/alerts`, when you ask about your alerts, and once when the plan of the day opens, to read the alerts that fired.
    Price alerts that you ask for in the plugin are stored under the keyed account hash: the card id, the platform, the level, an optional label and the alerts that fired. A fired alert is kept for 7 days. We delete your alerts when you delete them, and all of them after 30 days without an alert request or a Discord alert message.
  - Discord alerts: `/v1/alerts/discord`, only when you use them.
    When you connect Discord, you sign in on Discord's own page and allow FUTMCP to read your Discord user and to add you to the FUTMCP Discord server, because Discord sends a direct message only to a member of a shared server. Under the keyed account hash we store your Discord user id, your Discord display name, the id of the direct message channel and the time you connected. We use them only to send you the price alerts of this EA account that fired. The plugin asks futmcp.com about your Discord link only when you ask to connect or stop Discord alerts, after the first alert you create in a session, and when the plan of the day opens and one of your alerts fired. We do not keep the sign-in token from Discord. We keep the link until you ask your AI agent to stop Discord alerts, or we delete it with the alerts after 30 days without an alert request or a Discord alert message.
- To count the hourly limit, futmcp.com keeps only a keyed hash of your network identity (HMAC-SHA-256 with a secret
  key that only our server has), in counters that expire within 25 hours.
- Apart from the usage reports, notes, price alerts and the Discord link above, the server stores two kinds of data from the page, and neither
  one is about you. (1) SBC definitions that the page
  read: requirements, formation, slots and rewards. This is EA's content, the same for every user. (2) An anonymous
  pack report, sent once after each pack that the page opened: the pack id, the UTC day, and how many player cards
  of each rating and rarity came out. The report has no account, no item ids and no network address, and the server
  keeps only daily totals per pack.
- The skills also call FUTMCP MCP tools from the chat (prices, sales, events, SBC lists). Those calls carry what the
  agent puts in them, for example a player name or card ids from your chat.
- It keeps a small state in the tab's `sessionStorage` (the cards bought for an SBC with their card id, item id, name
  and price, one-click plans, submit locks and the account the state belongs to), so that work can go on after you
  reload the tab. It never stores your club there, and the
  state never leaves your browser.
- It keeps your settings (the protected rating, the detail level) in the
  browser's `localStorage`, and there also the ids of EA packs that futmcp.com could not value yet: the next
  advice request sends EA's names, descriptions and odds of those packs and of the packs that SBC rewards give (EA's
  own text, read in that request and not stored).
- It keeps a short digest of the last session in the browser's `localStorage`: the time, the coin balance, the SBC set
  ids with their progress and a few counters. No card list. The digest stays in your browser; only its time is sent
  to futmcp.com with the advice request, to ask what is new since your last session. The digest is per browser
  and platform: a second account on the same platform in this browser sees it as its own last session.
- The advice request also sends two counts (cards in the unassigned pile, expired lots) and the ids of the Upgrade SBC
  sets that have no end time or can be repeated without a limit, so that the server can rank the plan of the day.
- There is no session coin limit: the agent asks you before every buy, bid or SBC, with its cost and the coins you
  have, and never plans a buy above the coins you have.
- You can name cards to protect. The page code then refuses, before any EA call, every plan that would give one of
  them away or sell it: an SBC fill, submit or one-click exchange, a buy run for an SBC whose squad holds one, a
  listing or a quick sell. Moving a protected card to your club or to SBC storage is allowed. The list holds only item
  ids; it stays in the tab's `sessionStorage` until you close the tab, and the list itself is not sent to any server.
  The list is per platform.
- It never presses Submit, Buy Now, Make Bid, Quick Sell, Open, List or Claim by itself. Each money or card action
  needs your yes in the chat on the exact plan the agent showed you. The page code refuses a buy, a bid, a submit, a
  listing, a quick sell or a pack opening that comes without a quote of that answer; it cannot check that the quote is
  really yours, so the yes is also a rule of the installed skills.
- It never types a password or a code, and it never gets around a captcha: you log in and solve a captcha yourself.

## Risk and disclaimer

The FUTMCP plugin is an unofficial tool. It is not affiliated with, endorsed by, or sponsored by
Electronic Arts Inc. EA, EA SPORTS, EA SPORTS FC and Ultimate Team are trademarks of
Electronic Arts Inc. This repository contains no EA code, logos, card art or other EA assets.
EA's rules restrict third-party tools and automation. Using this plugin may break those rules
and may lead to action against your EA account. You use it at your own risk.
