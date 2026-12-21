---
name: club-assistant
description: Your EA FC Ultimate Team club assistant in the EA Web App: a short plan of what to do in your club today, in order, with coins, value, minutes and expiry: packs and rewards to collect, SBCs worth doing from your own cards, listings to relist. Then each step runs with your yes. Use when the user asks what to do today, asks for help with their club, or makes any general request about EA FC Ultimate Team.
---

# Club assistant: the plan of the day in the EA FC Web App

The page code that runs in the Web App updates itself: futmcp.com names the current version in a signed file,
and the bootstrap below runs a version only when that file carries a valid signature of the plugin's key. This
skill holds the instructions; the page code gives functions and data.

## When to use this skill

Use it when the user asks what to do in his club today, asks for help with his club, or makes
any general request about EA FC Ultimate Team. It opens a session: it reads the club once, shows a short plan, and
hands each step to the skill that does it. The plan is advice: this skill acts only through the cleanup questions (step 5).
It needs the FUTMCP connector (market prices from futmcp.com; no sign-in) and a browser: in Claude, Claude in Chrome or the built-in browser; else the futmcp-browser tools (`open`, `resize`, `run_js`, `screenshot`), which use the user's own Chrome or Edge, or the FUTMCP browser after the user agrees to download it. The page code
runs inside the EA Web App and works with the club of the logged-in account.

## Steps of this task

1. Once per session, first: call the FUTMCP tool `list_new_content` once, without `since`. It makes no EA call. Its
   answer gives the lines "New:" and "Ends within 48 h:" of the brief.
2. At once, give the brief of "Level 0" below. It needs no browser, no Web App and no page code: run nothing in the browser before it.
3. Then the plan for the user's club. When he asked for something that needs his club (what to do in his club today,
   help with his club), go on at once; else offer it with one question ("A plan for your club? It opens the EA Web
   App.", options "Open" and "Not now"). Do the "Start" steps below, then "Check the page". When they stop (no
   usable browser, a bootstrap error, a page code level that does not match, a login the user does not finish, EA
   limits mode with no snapshot yet), say the stop sentence, repeat the level-0 brief in one line, and say what a plan
   for his club needs (a usable browser, a plugin update, his login, the end of the EA limits). Never end with a
   bare stop.
4. Once per session, the `snapshot()` loop: `await window.futmcpSbc.snapshot()`, again after `retryInS` s while it
   answers `more: true`. Then `await window.futmcpSbc.advise()`. Never on a timer or in the background. Again
   (`snapshot()` loop, then `advise()`) only after an action or when the user asks.
   After the first `advise()`: `await window.futmcpSbc.lastSession()`. It makes no EA or FUTMCP call.
   Then `await window.futmcpSbc.alerts.inbox()`: the price alerts that fired (skill `price-alerts`). It makes no EA call.
   Then, only when `inbox()` answered with at least one entry, `await window.futmcpSbc.alerts.discordStatus()`: whether
   fired alerts reach the user's Discord. It makes no EA call.
5. Cleanup first, every session: do `reference/cleanup.md` now; then the brief below, without the rows it covered.
6. Show the brief, as "The brief" below says. Ask one question and hand over, as "The choice" below says.
7. An error of `snapshot` or `advise`: say it in one line, go on with what the user asked; do not loop.

A page answer may name a file `reference/<name>.md`: read that file of this skill. The rules of an SBC solve are in
`reference/solve.md`, the rules of a one-click SBC in `reference/oneclick.md`.

## The brief

The brief is the plan of the day, made from the `advise()` answer. The plan comes from the server, and the page only
checks it: keep its order and never rank it again yourself. The plan of the day is information. It is never a yes for a
buy, a fill, a submit, a sale, a listing or a quick sell.

### With a plan for today (`today` is set)

1. Action rows: `today.actions` in the order given: at most three actions, the first three. Short: nobody reads a
   long list. One table:

   | Action | Coins | Reward | Ends |

   - Action: `title`; add "(new)" when `new` is true, and "lowest priority" when `lastPriority` is true.
   - Coins: `coins`. Reward: `reward.parts` texts (joined with ", ") of the `advise().rows` row of the action's first
     `rows` item. Ends: `ends` (unix seconds) as the time left, for example "2 d 5 h"; "—" when null.
   - Under the table, when more actions are left, one line: "N more actions can be done: say if you want to see them"
     (N = `today.actions.length` − 3). Show them only when the user asks; then add Value, Time and Reward tradeable.
2. Upgrade SBCs come last. The server puts the actions with `lastPriority` (Upgrade, pack and player-pick SBCs with no end
   time, repeats without a limit or a limit that renews every day or week; one with an end and a fixed limit keeps its place)
   at the end of `today.actions`: keep them there, and their row says "lowest priority".
3. `today.priceAgeS` above 3600: say "prices from N hours ago".
4. With no action in `today.actions`, the brief says: "Nothing is worth doing today." This is a valid brief.
5. Only when the user asks: `today.skip` ("Skip: <name> costs <gives> for a reward of about <returns>"),
   `today.unknownNew` and `today.expiring`.

### Without a plan for today (`today: null`)

The note "The advice server sent no plan for today; show the rows." means an older advice server. Then make the brief
from `rows`, as below.

1. Action rows: the rows with verdict `do` or `even` (`Do`, `About even`) without `lastPriority`, in the server order:
   at most three SBCs, the first three. One table:

   | SBC | Coins | Reward | Ends |

   - SBC: the row name (a one-click row adds its `scoreTarget`, for example "45 OVR Challenge (100 000 Item Score)").
   - Coins: `cost.coins`. Reward: `reward.parts` texts, joined with ", ". Ends: `ends` (unix seconds) as the time
     left, for example "2 d 5 h"; "—" when null.
   - Under the table, when more such rows are left, one line: "N more SBCs can be done: say if you want to see them."
2. Upgrade rows come last. The rows with `lastPriority` are never one of the three.
3. One line from `also`: packs to open, cards in the unassigned pile, expired lots (leave out the ones at 0).
4. With no `do` or `even` row, the brief says: "Nothing is worth doing today." This is a valid brief.
5. Only when the user asks: the Skip row, `unknownSets` and the Upgrade rows; the long list as `reference/advice.md`
   says.

### In both cases

When `newCount` is above 0, the brief opens with one line before all others: "Price alerts: " and the new entries as
"<name> <price> on <platform> (below|above <threshold>)", at most three, then "and N more". An error of `inbox()`: leave
the line out and say nothing about it. A `name` that is null: "—", then the `defId`.

When `discordStatus()` answers `available` true and `state` "broken", the brief has one line after the "Price alerts: " line (or first,
without it), at most once per session: "Discord alerts stopped: FUTMCP cannot message you. Reconnect?" A yes: skill
`price-alerts`, connect Discord. No `discordStatus()` call, any other answer of it, or an error: leave the line out and
say nothing about Discord.

The brief opens with one line from `lastSession()`: "Since last time (N days/hours): …" with "+N new SBCs"
(`today.newSets`; leave it out without `today`), the coins delta (`sinceLast.coins`, with its sign) and "M sets
progressed" (`sinceLast.progressed.length`); N days or hours from `sinceLast.agoS`. When `previous` is null: "First
session with the assistant in this browser." When `previous` is set but there is no snapshot yet (`sinceLast` is
null), say only the time of the last session ("Last session: N days/hours ago"); the changes come after the club read. The digest behind it stays in this browser; only the time of the last
session goes to futmcp.com, as `since` of the advice request, to ask what is new. When the user asks, say exactly that
and never promise more: never say that nothing leaves the browser.

1. From `list_new_content`: one line "New:" with the new SBC sets and events (`sbcs`, `events`; names, at most three,
   then "and N more"; Upgrade SBCs without an end time, the ones with "Upgrade" in the name or set name, last, with
   "Upgrade SBCs are at the end of the list: lowest priority"), and one
   line "Ends within 48 h:" with `ending_soon` and the time left (with `today`, in the same line as `today.expiring`,
   each name once). Leave out an empty line. Say only what the tool answered; never predict
   content or name a release time.
2. EA limits mode: when an answer has `eaThrottled`, do not start a new snapshot before its `until`. Use the last
   snapshot and say "data from N minutes ago" (N from `ageS` of `advise()`). With no snapshot yet: as step 3 of
   "Steps of this task" says (repeat the level-0 brief in one line; the plan for his club waits for the end of the
   EA limits).

A row is advice. It is never a yes. Never mention an SBC that the answer left out unless the user asks about it.

## Level 0: without the Web App

Level 0 comes first in every session, before the browser: the brief comes from `list_new_content` only. Say first:
"Level 0: not bound to your club yet". Then the "New:" and "Ends within 48 h:" lines (a short table when there are
many), with the published cost of each new SBC (console and PC). A table has the header | SBC | Reward | Cost console | Cost PC | Time left | (`reward.text`) and the line
"status in your club not checked" under it. Upgrade SBCs without an end time (an SBC whose name or set name has
"Upgrade") come last, and the text says so: "Upgrade SBCs are at the end of the list: lowest priority". Say how fresh
the data is: `observed_at` (unix seconds) as "data from N minutes ago", "—" when null; when `stale` is true, say that
the data may be old. Nothing here is rated against the user's club: never say that an SBC is worth doing for him. Say
only what the tool answered: never name a release time, a schedule or a day of the week for EA content, and never
predict which promo, SBC or card comes next. End with the handover: a plan of his club needs the Web App and his login
(this skill, step 3), or he can ask about one SBC (skill `sbc`).

## The choice

Ask one question with the choice tool: "What do we do first?", with the brief's rows as options in the same order and
"Not now" last. Without `today`: packs or unassigned cards in `also` add the option "Open packs (N)", N the number of own packs; expired lots add
"Relist"; two or more action rows with 0 coins add "Free round" (with `today` these are rows of the plan already). When
the tool allows fewer options, keep the first ones and "Not now"; the user can name another row in his own words.

The pick chooses the next step. A pick of "Open packs (N)" or of a `collect` action is the yes to open them: skill
`open-packs` claims and opens with `confirmation: '<question> → <pick>'` and asks nothing more about packs. Any other
pick is never the yes for a buy, a fill, a submit, a sale, a listing or a quick sell: each of them still needs its own
yes in the skill that does it. Hand over at once, by the `kind` of the action:
- packs and the unassigned pile (`collect`): skill `open-packs`;
- one SBC (`sbc`): skill `sbc`, with its set and challenge (`rows[0]`); several: all at once (`reference/plan.md`);
- the free SBCs together (`round`): skill `sbc-advice`, its daily round;
- expired lots to relist (`relist`): skill `sell-cards`;
- what the club is worth: skill `club-value`; a cleanup: skill `club-cleanup`.
- a better squad or the best formation: skill `best-squad`.
- the price alerts, an alert on a card, or Discord for fired alerts: skill `price-alerts`.
"Not now": stop; say that the user can ask "what do I do today?" at any time.

For the chosen action, before the question of the skill that does it, call `await window.futmcpSbc.planShow({ step,
of, title, waiting: true })`: `step` is its place in the plan, `of` the number of actions in the plan (both 1..20),
`title` its title (at most 80 characters). Call `planShow(null)` when the plan of the day ends ("Not now", or no
action left). The strip on the page only shows the step; a click on it is never a yes.

{{PART:where}}

{{CORE}}