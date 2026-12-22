# Changelog

This file lists the releases of the futmcp plugin. The format follows Keep a Changelog.
Plugin releases have the tag `futmcp--v<version>`. Page code releases have the tag `page-<version>`.

## [1.9.2] - 2026-12-22

### Changed
- The skills have new text: update the plugin to get it.
- Your club goes first by default: tradeable club cards worth up to 500 coins are used before the plugin buys a card.
  The plan still shows their price. Ask "turn off club first" or name another price to change it.
- When a plan buys cards although your club can do the SBC alone, the plugin tells you before your yes.
- After a plugin step failed and needed a repair by hand, the assistant offers to send a note to the developers. It
  shows the exact text and sends it only after your yes.

### Fixed
- An SBC no longer stops with "Club.search repeated a page" when the Web App already has a part of your club in memory.
- A repeatable SBC can be filled again after its set was completed in the same session.

## [1.9.1] - 2026-12-22

### Fixed
- Task reports of the price alerts skill now count. Before, the page dropped them.

## [1.9.0] - 2026-12-21

### Changed
- The skills have new text: update the plugin to get it.

### Added
- Price alerts on your phone: connect your Discord with one click, and a fired alert of your EA account also comes
  to you as a Discord direct message, at most one message per alert per hour (every fire stays in the inbox). Ask
  "stop Discord alerts" to turn it off. When an alert fired, the plan of the day tells you if Discord no longer
  accepts the messages.

## [1.8.0] - 2026-12-21

### Changed
- The skills have new text: update the plugin to get it.

### Added
- Price alerts: ask to be told when a card gets cheaper or dearer. A fired alert waits in the chat and opens your
  plan of the day; nothing reaches your phone yet. At most 20 alerts per EA account.

## [1.7.1] - 2026-12-20

### Changed
- The skills have new text: update the plugin to get it.
- A sell or relist plan has at most 8 cards, not 10. A listing call ends sooner, well before the time limit of
  your AI agent.

### Fixed
- When an SBC is not in the set that the AI agent gave, the error now names the set where the SBC is, and the skill
  tells the agent to take both ids from the same `sets()` answer.
- Usage reports now tell an EA refusal and a wrong set apart from other errors.

## [1.7.0] - 2026-12-18

### Changed
- The skills have new text: update the plugin to get it.
- The plugin is now called "FUTMCP: FUT AI Agent for FC 27".
- SBCs use cards of your club first. A plan buys cards only when each card to buy saves at least 500 coins; every
  buy searches the transfer market. The plan names the cheaper plan with buys in one line. Ask for it if you want it.
- When you are signed in to the Web App, requests to futmcp.com carry a SHA-256 hash of your EA persona id, never
  the id itself. futmcp.com counts calls per account and day. See the privacy page.

### Added
- Reward packs one by one: in a plan of two or more SBCs you can pick "One by one". After each SBC the plugin asks
  whether to open its reward packs now, because new cards can make the next SBCs cheaper.
- Usage reports: the page code counts how its own calls went (result, time range, EA and FUTMCP status) and sends
  these counts to futmcp.com every 10 minutes and at the end of a task. A usage report holds no club data, no card,
  no coins and no words of yours. The Web App window shows a line at the first report. To stop the reports, ask
  your AI agent.
- Notes to the developers: ask your AI agent to send a short note (at most 280 characters) about the plugin. It
  shows you the exact text and sends it only after your yes.
- Page code level 13: `feedback`, `feedbackPreview` and `feedbackNote`. The skills need level 13.

## [1.6.2] - 2026-12-18

### Changed
- The skill `club-assistant` has new text: update the plugin to get it.
- Daily Upgrade SBCs, which come back every day, are now last in the plan of the day.

### Fixed
- The plan of the day now shows an SBC set of several challenges, such as Marquee Matchups, as one step when the set
  is worth doing as a whole. Before, each challenge was judged only on its own small pack, and the set was left out.

## [1.6.1] - 2026-12-16

### Changed
- The skills have new text: update the plugin to get it.
- Questions, options and reports are in the language you write in. Before, the options were often in English.
- The SBC lists show at most three SBCs, the ones most worth doing now, and one line for the rest. Ask to see the
  others.
- `best-squad` says in one line what the squad strength means.

### Added
- `best-squad` opens the new concept squad on the Web App screen, so you see it at once.

### Fixed
- Opening packs needs one yes only. Before, the plugin asked a second time after you picked "Open packs".

## [1.6.0] - 2026-12-16

### Changed
- The skill `best-squad` has new text: update the plugin to get it.

### Added
- `best-squad` can show the squad it found as a concept squad in the EA Web App, after your yes. You find it in
  Squads → Squad Management → Concept Squads. The cards to buy are concept cards there. The plugin does not make it
  your active squad.

### Fixed
- Concept cards in your active squad no longer make the gain unknown: `best-squad` counts their places as empty and
  says so.

## [1.5.1] - 2026-12-16

### Fixed
- `best-squad` reads your active squad again: it compares the formations with your own squad and shows the gain.
  Before, it always said that your squad could not be read.

## [1.5.0] - 2026-12-16

### Added
- New skill `best-squad`: builds the best squad from your own club for your coins. It reads your active squad in the
  EA Web App, compares your formation with four meta formations (chemistry, rating score, the gain, the cards to buy
  and their cost), marks untradeable and loan cards, and tells you which chemistry style to use for each player. It
  asks one question; it buys the cards of the formation you pick only after you say yes. It never saves the squad and
  never applies chemistry styles: you do that in the game. Update the plugin to get the new skill.

### Changed
- The plugin counts club chemistry in SBCs as EA does: 4 players of one club give 2 points, 7 give 3 (before: 5
  and 8).

## [1.4.2] - 2026-12-14

### Changed
- The plugin name says FUT: "FUTMCP · EA FC 27 FUT AI Agent". The skills did not change.

## [1.4.1] - 2026-12-14

### Changed
- The plugin has a new name: "FUTMCP · EA FC 27 AI Agent". Before, it was "FUTMCP · EA FC 27 Club Assistant FUT".
  The skills and what they do did not change.

## [1.4.0] - 2026-12-13

### Changed
- The skills are shorter: the rules for a tab reload, the window, a missing page code, EA errors and the browser
  download are now separate files that the assistant reads only when it needs them.
- All skills now follow the one-question plan: no separate questions for a fill, a buy, a submit or packs inside a
  plan, and the club cleanup goes to `club-cleanup`.
- After a step, the assistant says what happened in one line; it no longer announces each step before it runs.
- Update the plugin to get the new texts.

## [1.3.0] - 2026-12-13

### Added
- New skill `club-cleanup`: it reads your club and your squad and shows what makes coins now. It lists the cards to
  sell now and why (the price falls, the price is at the top of its week, or this hour sells highest), the SBCs worth
  doing, expired and sold lots, and packs. One line shows the gain. You answer once, then it runs.
- The club assistant starts every session with this cleanup.

### Changed
- Shorter answers: the first line is the gain or the answer in coins, then a table, then one question.
- Sell advice: each card says why now is a good time to sell (`signal`), or that the price is normal.
- Update the plugin to get the new skill and texts.

## [1.2.0] - 2026-12-13

### Changed
- SBCs need only one answer from you. The plugin shows the plan for one SBC or several (cards that go, cards to buy,
  coins, rewards) and asks once. After your yes, it fills, buys and submits all of them without more questions.
- Packs are asked once, together with the plan: open them now, after the SBCs, or not. Before, the plugin asked
  before each SBC.
- Update the plugin to get the new skill texts.

## [1.1.2] - 2026-12-13

### Changed
- The plugin name says EA FC 27, the current game: "FUTMCP · EA FC 27 Club Assistant FUT". Before, it said FC 26.
  Nothing else changed.

## [1.1.1] - 2026-12-11

### Fixed
- SBCs that the Web App opens directly on their only challenge (for example "Festive Showdown Challenge 1") are in
  the advice and in the SBC list again. Before, the plugin left them out without a word.
- The advice now says which SBCs it did not look at and why (not started yet, expired, finished).
- "Use my club first" now uses your cheap club cards. Before, the plan left them out and bought cards instead.
- The "held back" count of a plan no longer counts cards of your active squad, Icons, Heroes and loans.

## [1.1.0] - 2026-12-11

### Fixed
- An SBC plan never buys a copy of a card that you already own. EA does not let such a copy into your club.
- A card in your active squad is never put into an SBC, and the plugin refuses to submit a squad that holds one.
- After you submit a challenge of a set that is not done, the plugin no longer plans that challenge again, and the
  cards it held back for it can be sold.
- The plugin reads your club again when its last read is older than 5 minutes.
- When the plan price of a card is below every live lot, the buy plan uses the cheapest lot and tells you.

### Added
- "Use my club first": cheap club cards (up to a price you choose) go into SBCs before the plugin buys cards.
- For club, league and nation requirements, the plan lists your cards that fit and why each one is not used.
- Selling: advice for the cards you name, a faster second read, and any card you can sell goes into a sell plan.
- `currentCall()` tells what the plugin does now, and `cancel()` stops it before its next request to EA.

### Changed
- The skill texts changed: update the plugin to get them.

## [1.0.0] - 2026-12-11

### Changed
- The plugins have new names: "FUTMCP · EA FC 26 Club Assistant FUT" and "FUTMCP · Web App window". The window title
  starts with "FUTMCP · ", and the Mac app is named FUTMCP.
- Searches of the EA transfer market now run on the Web App's own search screen, so you see them. A search for a
  named card uses the exact card, not a name.
- A buy at the market presses the Web App's own Buy Now on the lot you see. You still say yes first, and the plugin
  buys only the lot it checked, at the price it checked.
- Before the first search, the plugin asks EA once for the price range of each card. A card whose max is below the
  EA minimum is not searched, and the plugin says why.
- When the Unassigned pile is full, the plugin buys nothing and tells you to make room first.
- Searches of a bid run wait 3 to 6 seconds between them.
- The feed shows the lines "Search: ..." and "Buy Now: ...".

### Added
- The skill `snipe-cards` to buy a card below the market price. The skill `buy-cards` buys at the market.

## [0.12.0] - 2026-12-10

### Changed
- `solve` never searches the EA transfer market. Plans use futmcp prices, also for one-click SBCs. Only a buy that
  you approved checks the live lots. The live price check of `solve` is removed. Fewer requests to EA from your
  account lower the risk that EA limits it.
- When a card is not on the market at its max price, the assistant offers to raise that max or to make a new plan
  without the card.
- A second `solve` reuses the club read of the first one until the plugin changes something in EA.
- The plugins have new names: "futmcp · FC Club Assistant FUT" and "futmcp · Web App window".

### Added
- `marketSearches` in the `solve` and `snipeStatus()` answers and in `sessionReport()`: the number of EA transfer
  market searches.

### Fixed
- The futmcp browser window keeps the futmcp title and icon after a fresh start, a reload or the EA sign-in.

## [0.11.2] - 2026-12-10

### Fixed
- A click on the futmcp icon in the Dock no longer opens a second, empty window of the futmcp browser.
  It brings the Web App window to the front, and restores it if it is minimized. This works while your
  AI app runs the futmcp-browser server.

## [0.11.1] - 2026-12-10

### Fixed
- The Web App window of the futmcp browser shows the futmcp icon. On Windows the title bar and the taskbar showed a grey globe.
- The bundle `futmcp-browser.mcpb` has an icon for the install window.

### Changed
- On Windows, the texts say how to add `futmcp-browser.mcpb` to the desktop app as an extension.

## [0.11.0] - 2026-12-10

### Added
- The futmcp browser server runs on Windows (x64). On Windows it uses your Chrome or Edge and downloads no browser.
  The ChatGPT plugin archive holds `futmcp-browser.exe` next to the macOS server.

### Fixed
- On the EA login screen, status() says to log in to EA in the window. It no longer says that the Web App does not answer.

## [0.10.0] - 2026-12-10

### Changed
- The plugin futmcp runs no local program. The local browser server is now a separate, optional plugin
  `futmcp-browser` in the same marketplace. Install it on a Mac only when your AI app has no browser for the
  Web App. If you used the futmcp browser window, install `futmcp-browser`: it keeps the same window and the
  same EA login. The ChatGPT plugin did not change.

## [0.9.1] - 2026-12-10

### Fixed
- After a buy and a submit, the Web App no longer shows the challenge screen with the spent cards on the pitch.

## [0.9.0] - 2026-12-10

### Changed
- The plugin closes the Web App reward window after an SBC; status() names any other open window, which you answer.
- Packs open without the animation, and the Web App shows the new coins and the unassigned cards.

## [0.8.0] - 2026-12-10

### Changed
- The plugin downloads no browser at install and does not download one without your yes. The skills first
  use a browser of your AI app that can run the page code. Then the plugin opens the Web App in a separate
  window of your Chrome or Edge, with its own profile. Only on a Mac with neither, it asks you, then downloads
  the futmcp browser (about 180 MB) once. A futmcp browser that is already installed stays in use.

## [0.7.0] - 2026-12-10

### Changed
- Every SBC list names the reward of each SBC, for example "Douvikas (85, TOTW)" or "2x Gold Pack
  (untradeable)", not a pack or item number.
- The SBC lists of your club leave out the SBCs that you cannot do now: done, expired, locked or not
  started yet. A note gives their count. You can still ask to see them.
- What is new: with the Web App open, the list leaves out the SBCs that your club cannot do now.
  Without it, the answer says that the status in your club is not checked.

## [0.6.0] - 2026-12-10

### Changed
- Faster SBC buys. The plugin checks the live price of each card to buy before the question, so the
  question shows prices you can get now. You can still turn this check off for one SBC.
- One-click SBCs: the plugin groups the cards to buy by rating. Each group has one max price and up to
  5 spare players at that price. The question names each group, for example "1 any card rated 85
  (score 2100 or more) up to 2400". Your pick covers any card of that group.
- A buy run stops sooner when nobody sells a card: after 4 empty searches for one card, a few more
  with spare players. Cards that the run bought stay. A higher max for the open card continues the
  run, and the same yes submits the SBC.
- The assistant waits for a buy, a stop or the end of a run, not for a fixed time.

### Added
- The ChatGPT plugin shows the futmcp ball icon.

## [0.5.0] - 2026-12-10

### Changed
- One question for one SBC. The question names every card that goes, the cards rated 85+ and the
  expensive tradeable cards on their own lines, the cards to buy and the reward. Your yes covers the
  whole SBC: the buys, those cards and the submit after the buys. No separate questions about 85+
  cards, and no second "Submit?" after the buys.
- One-click SBCs: the option you pick names its 85+ and expensive cards and covers them.
- The daily round can hold SBCs with 85+ or expensive cards when its question names them.
- Cards rated 85+ that the solver holds back: the plugin says so in one line and does not ask about
  them. It uses them when you ask, or when no squad exists without them.

### Added
- A budget, only when you name it, for example "spend up to 30 000 coins, cards up to 87, submit by
  yourself". SBCs that fit it are solved, bought and submitted without a question. Each step still
  shows in the Web App and in the chat. The budget ends after 3 hours, when you say stop, or when its
  coins are spent. Raises, sales, packs and buy requests still ask.

## [0.4.0] - 2026-12-09

### Changed
- On macOS the plugin opens the EA FC Web App in its own futmcp browser window, not in the built-in
  browser. The window has no tabs and shows as futmcp in the Dock.
- The first use downloads the futmcp browser once (about 180 MB). The skills say so and wait for it.
- Sign in to EA once more, in the new window. The login stays in `~/.futmcp` for later sessions.
- Where the app has no futmcp browser server (on Windows, or in a command-line host), the skills still
  use the built-in browser.

### Added
- `futmcp-browser.mcpb`: the local browser server of the plugin, one file that needs no Node. Its
  source is in the repository `futmcp/browser`; `BROWSER.md` gives its sha256 and how to check it.

## [0.3.0] - 2026-12-09

### Changed
- No setup questions at the first start. The skills start the task at once.
- No session coin limit. Each buy, bid, submit, listing, quick sell and pack opening still needs your
  yes, and the coins on your account are the only limit.
- Pack rewards: a slot below 75 in a tradeable pack is valued at the market price of a common card of
  that rating, not at 0.
- SBC advice: a challenge that you can fill from your club for 0 coins and with no buys is marked
  "do".
- The plan of the day keeps a free SBC whose reward cannot be valued yet. Its title says so.
- Upgrades: an upgrade, pack or pick set with an end time and a limited number of repeats gets the
  normal priority. Only a set with no end time or unlimited repeats comes last.

## [0.2.0] - 2026-12-08

### Added
- First public release of the plugin: ten skills, the skill templates and their shared parts, the
  public signing key, and a script that checks the signed release on futmcp.com.
- `club-assistant`: a short plan of what to do in your club today, in order, then each step with your
  yes. It starts with what is new from EA and what ends within 48 hours, before the Web App is open.
- `ea-news`: what is new from EA, what is live now and what ends within 48 hours, without the Web App.
- A session coin limit in the page code: by default 20 % of the coins at the start of the session.
  The page refuses a buy or a bid above what is left. A reload of the tab does not reset it.
- Three questions at the first start: the coin limit, the cards that are held back (85+, 87+ or a
  list of names), and the detail level.
- Protected cards in the page code: the page refuses every plan that would give a card you named
  away or sell it (an SBC fill, submit or one-click exchange, a buy run for an SBC whose squad holds
  one, a listing, a quick sell). The list holds item ids in the tab's `sessionStorage` until the tab
  closes.
- Every buy run for an SBC starts only with a quote of your answer, like every other buy, bid,
  submit, listing, quick sell and pack opening.
- The skills and the page code carry level 3. A skill of an older level stops before any EA action
  and asks you to update the plugin.
- A short digest of the last session in the browser, so the next session says what changed since then.
- An update channel: the signed page code file can carry a newer text of a skill's task. The hard
  rules stay in the installed skills. The build flag `--no-update-channel` makes skills without it.

### Changed
- The plugin was renamed from `futmcp-sbc` to `futmcp` before its first public release.
- One-click SBCs (a score target) are part of the `sbc` skill. The separate `one-click-sbc` skill is gone.
- All skill texts are in English.
