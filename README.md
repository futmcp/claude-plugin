<img src="plugin/.claude-plugin/icon.png" alt="futmcp logo" width="96" height="96">

# FUTMCP

An AI agent for your EA FC Ultimate Team club in the EA Web App: a plan of the day, what is new from EA, SBCs at the lowest coin cost, buy and sell cards, open packs, club value and card prices. Uses the futmcp.com market data.

A plugin for Claude. It solves Squad Building Challenges from your own club at the lowest coin
cost, fills the squad, and buys only the cards you still need. It works in the Web App window on
your computer.
You see every step on the Web App screen.

Free. Unofficial. Not affiliated with Electronic Arts.

## What it can do

- Gives a short plan of what to do in your club today.
- Tells you which SBCs are worth doing in your club, and solves one from your own cards at the lowest coin cost.
- Fills the squad in the Web App and buys only the cards you still need.
- Helps with packs, rewards and the cards you can sell.
- Tells you what is new from EA and what ends soon, and looks up card prices.

## Install in Claude Desktop

You need the Claude desktop app on a computer, and an EA account that can use the EA SPORTS FC Ultimate Team Web App
(the version of Ultimate Team that runs in a web browser). You sign in to the Web App with your own EA account.
A plugin is an add-on that gives Claude new abilities. Claude adds plugins from a marketplace: a list of plugins at an
address. The FUTMCP marketplace is `futmcp/claude-plugin`, a repository: a public folder of code on GitHub.

1. Open the Claude desktop app. In the sidebar, click **Customize**.
2. Click **Plugins**.
3. Click **Add**, then **Add marketplace**, then choose **GitHub repo**.
4. Paste this address into the field and confirm it:

   ```
   futmcp/claude-plugin
   ```

5. Next to the plugin FUTMCP, click **Install**. The plugin runs no program on your computer.
6. On the page of the plugin, open the tab **Connectors**. A connector is the link that lets Claude read live card
   prices from futmcp.com. Find **FUTMCP** and connect it. It needs no sign-in and no key.

Full guide: https://futmcp.com/claude

## Your first question

Start a new chat in Claude and ask:

```
What is worth doing in my club today?
```

Claude first tells you what is new from EA. If Claude asks if it can use a FUTMCP tool (an action of the plugin), allow
it. The skills use Claude in Chrome or the built-in browser of your Claude app. Sign in to EA in the Web App yourself.
Claude then shows the plan of the day in the chat.

If Claude has neither browser on a Mac or on Windows, Claude tells you to install the optional plugin `futmcp-browser`. See
[The optional futmcp-browser plugin](#the-optional-futmcp-browser-plugin).

## The optional futmcp-browser plugin

The same marketplace has a second plugin, `futmcp-browser`. Install it only when Claude has no browser for the Web App
on a Mac or on Windows (x64): no Claude in Chrome and no built-in browser.

- It opens the Web App in a separate window of your own Chrome or Edge, with its own profile.
- If the Mac has no Chrome or Edge, it asks you first. After your yes, it downloads the FUTMCP browser (Chromium,
  about 180 MB) once. On Windows it downloads no browser: install Edge or Chrome.
- It is a local program, so Claude tells you at install that the plugin can run code on your computer.
  [BROWSER.md](BROWSER.md) says how to check the file.

On Windows, Claude does not start `futmcp-browser` as a plugin. Add it to the Claude desktop app as an extension:

1. Download [futmcp-browser.mcpb](https://github.com/futmcp/claude-plugin/raw/main/browser-plugin/futmcp-browser.mcpb).
2. In Claude, open **Settings**: press **Ctrl** and **,** together, or click your name at the bottom left, then **Settings**.
3. Click **Desktop app**. Scroll down to **Extensions** and click **Manage**.
4. Click **Advanced settings**, then **Install extension**. Select the file `futmcp-browser.mcpb` and click **Preview**.
5. Click **Install**. If the extension is already there, the button is **Update**.
6. When Claude asks to use a tool of FUTMCP browser, click **Always allow**.

To install it in Claude Desktop, open **Customize**, then **Plugins**, then the FUTMCP marketplace. Next to the plugin
futmcp-browser, click **Install**. In Claude Code, run `/plugin install futmcp-browser@futmcp`.

## You stay in control

- Nothing is hidden. Each buy, listing, pack and submit shows on the Web App screen, in a feed
  of actions on that screen, and in a session report.
- Coins are spent, an SBC is submitted, a card is sold or quick sold, and a pack is opened only
  after your yes to the exact plan: the cards, the max price of each, the total. The page code
  refuses a buy, a bid, a submit, a listing, a quick sell or a pack opening that comes without a
  quote of your answer. It cannot check that the quote is really yours, so the yes is also a rule
  of the installed skills.
- There is no session coin limit: you are asked before every action, and each question shows the
  cost and the coins you have. The plugin never plans a buy above the coins you have.
- Your best cards are held back. Cards rated 85 or higher (or the rating you ask for) and cards rated 80
  or higher that came new in this session go into a squad only after your yes for those cards.
  Icons, Heroes, loan cards and the cards of your active squad are never used.
- You can name cards to protect. The page code then refuses, before any EA call, every plan that
  would give one of them away or sell it: an SBC fill, submit or one-click exchange, a buy run for
  an SBC whose squad holds one, a listing or a quick sell. Moving a protected card to your club or
  to SBC storage is allowed. The list holds only item ids; it stays in the tab's `sessionStorage`
  until you close the tab, and the list itself is not sent to any server.
- You sign in yourself. The plugin never types a password or a code, and never solves a captcha.
- The page code reads your club in the Web App window on your computer. What goes to futmcp.com,
  and what its logs keep, is in [Data and privacy](#data-and-privacy).

## Platforms

| Computer | Status |
|---|---|
| Mac | Works with Claude in Chrome or the built-in browser of your Claude app, or with the optional plugin `futmcp-browser`. |
| Windows | Works with Claude in Chrome, the built-in browser of your Claude app, or `futmcp-browser` as an extension (see [The optional futmcp-browser plugin](#the-optional-futmcp-browser-plugin)). We tested it on Windows up to the EA login, not yet a full session. |

In Claude Code, the skills use Claude in Chrome (`claude --chrome`), or the optional plugin `futmcp-browser` on a Mac or on Windows.

## Install in Claude Code

Claude Code is the version of Claude that runs in Terminal, the app on a Mac where you type commands. Run these two
commands in Claude Code:

```
/plugin marketplace add futmcp/claude-plugin
/plugin install futmcp@futmcp
```

Then ask: "What is worth doing in my club today?"

## Skills

| Skill | Use it to |
|---|---|
| `club-assistant` | get a short plan of what to do in your club today, then run each step with your yes |
| `club-cleanup` | see what to sell now from your club and squad, which SBCs to do, and do it all with one yes |
| `best-squad` | build the best squad from your club for your coins: formation, chemistry styles, the cards to buy with one yes |
| `sbc` | solve an SBC at the lowest coin cost (squad SBCs and one-click SBCs with a points target), fill the squad, submit after your yes |
| `sbc-advice` | find which SBCs are worth doing now for your club, which new SBCs are worth it, a daily round of free SBCs |
| `buy-cards` | buy the cards you name or the cards an SBC needs, at your max price |
| `open-packs` | open your packs, claim rewards and objective rewards, sort the new cards and the unassigned pile |
| `sell-cards` | find what to sell, list, relist expired lots, clear sold lots |
| `snipe-cards` | buy cards below their market price: wait for a cheap lot and buy it within your max |
| `club-value` | see what your club is worth and get a cleanup plan |
| `price-alerts` | get told when a card's price crosses your level: the alert waits in the chat, and comes to your Discord too when you connect it |
| `web-app` | connect the Web App, find out why it does not work, get a session report |
| `card-prices` | look up card prices, versions, sales and price history (no Web App) |
| `ea-news` | see what is new from EA: new SBCs and promos, what is live now, and what ends within 48 hours (no Web App) |

Start with "What is worth doing in my club today?". The `club-assistant` skill first gives what is new from
EA and what ends soon, from futmcp.com, before the Web App is open. Then it reads your club once, shows
at most three actions in order, and hands each one to the skill that does it.

## What runs in your browser and how to check it

A skill that works in the Web App starts with one short JavaScript expression, the loader, in your
Web App tab. The
loader downloads the page code from futmcp.com and runs it only when every check passes:

1. The update file `https://futmcp.com/plugin/latest.json` carries a valid ECDSA P-256
   signature. The public key is in the skills you installed and in
   [`signing-public.jwk.json`](signing-public.jwk.json).
2. The SHA-256 of the page code file equals the signed hash.
3. The signed issue time is not older than the one already loaded in the tab.

On any page other than the Web App, the loader runs nothing.

The page code and a newer text of a skill's instructions can change from futmcp.com without a
reinstall. The signature and the SHA-256 cover both: the newer instructions are part of the
signed page code file. The hard rules are in the files you installed, and an update cannot
change them: your yes before any coin spend, submit, sale, quick sell or pack opening, and every
action visible on the Web App screen. An update text never carries these rules, and the
installed skill tells Claude to ignore any part of an update that says otherwise.

Check a release yourself:

    node scripts/verify-release.mjs

The script downloads `latest.json`, checks the signature with the key in this repository, and
checks the SHA-256 of the page code file. The page code file is not minified, so you can read it; the
build removes the code comments. [docs/verify.md](docs/verify.md) lists every check.
[docs/how-it-works.md](docs/how-it-works.md) shows the full flow.

Limits:

- You trust the holder of the signing key. A new signed version reaches you without a reinstall.
- You cannot pin a page code version today.
- The skills and the page code carry a level (3 in this release). A skill stops before any EA
  action when the page code is older than the skill, or when the page code no longer serves the
  skill's level; then it asks you to update the plugin.
- The page code source and the build script are not in this repository yet. They come in a later
  release. The build has a flag, `--no-update-channel`, that makes a variant of the skills
  without the update channel: such skills never read a newer text from the page.

## Data and privacy

- The page code reads your club in the page's memory. Price lookups send the ids of the cards
  to price in the web address. Our request log records your network address and the path, not
  the parameters after the question mark, so the ids of a batch price lookup and the filters of
  a card search are not logged. The sales, live lots and price history of one card have the card
  id in the path, so the log holds that one id. A card id names the card type, not your copy of a
  card.
- Account hash: when you are signed in, price lookups, solve, advice and best-squad requests, usage
  reports and price alert requests carry the header `X-Futmcp-Account`, a SHA-256 hash of your EA persona id (never the id itself).
  futmcp.com hashes it again with its secret key and keeps daily call counts per account for about
  six months. Pack reports never carry it.
- Solve and advice requests send your cards, coins and SBC progress in the request body. The
  server uses them in memory to answer and does not store or log them.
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
- To count the hourly limit, futmcp.com keeps only a keyed hash of your network identity
  (HMAC-SHA-256 with a secret key that only our server has), in counters that expire within
  25 hours.
- Apart from the usage reports, notes, price alerts and the Discord link, futmcp.com stores two kinds of data from the page, and
  neither one is about you: the SBC
  definitions that the page read (EA content, the same for every user), and an anonymous
  report after each pack that the page opened (pack id, UTC day, counts of player cards by
  rating and rarity; no account, no item ids, no network address).
- The page keeps a small state in the tab's `sessionStorage`, so that work can go on after a
  reload: the cards bought for an SBC (card id, item id, name and price), one-click plans, submit
  locks and the account the state belongs to. There also: the item ids of the cards you protect. This state never holds your club and never leaves
  your browser.
- The page keeps a short digest of your last session in the browser's `localStorage`: its time,
  the coin balance, the SBC set ids with their progress and a few counters, but no card list.
  The digest stays in your browser; only its time is sent to futmcp.com with the advice request,
  to ask what is new since then. The page also keeps there your settings (the
  protected rating, the detail level) and the ids of EA packs that futmcp.com
  could not value yet.
- An advice request can also carry EA's names, descriptions and odds of the packs that SBC
  rewards give and of the packs that futmcp.com could not value yet. This is EA's own text, the
  same for every user; the server reads it in that request and does not store it.
- The plugin needs no futmcp.com account.

Privacy policy: https://futmcp.com/privacy. Summary: [docs/privacy.md](docs/privacy.md).

## Risk and disclaimer

The FUTMCP plugin is an unofficial tool. It is not affiliated with, endorsed by, or sponsored by
Electronic Arts Inc. EA, EA SPORTS, EA SPORTS FC and Ultimate Team are trademarks of
Electronic Arts Inc. This repository contains no EA code, logos, card art or other EA assets.
EA's rules restrict third-party tools and automation. Using this plugin may break those rules
and may lead to action against your EA account. You use it at your own risk.

## FAQ

**Is it free?** Yes. The plugin and the futmcp.com data it uses are free.

**Does it act when I am not there?** Only after your yes, and only for the minutes of the plan you
approved: a buy run that you started keeps running in your open Web App tab until its minutes end
or you stop it. Nothing starts by itself. Every coin spend and every submit waits for your yes.

**Does it need my EA password?** No. You sign in to the Web App yourself.

**Why does the loader use `eval`?** The page code must run inside the Web App page to use the
Web App's own functions. The loader runs it only after the signature and hash checks above.

**Where do the prices come from?** From the market data of futmcp.com.

**Where do I report a problem?** Open an issue with the bug form. Remove personal data first.
For a security problem, see [SECURITY.md](SECURITY.md).

## Changelog

See [CHANGELOG.md](CHANGELOG.md).

## License

MIT. See [LICENSE](LICENSE).
