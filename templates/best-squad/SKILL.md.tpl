---
name: best-squad
description: Build the best EA FC Ultimate Team squad from the user's club in the EA Web App: the user's formation and the four meta formations, chemistry, the score gain against the current squad, the cards to buy within the user's coins, where each card goes and which chemistry style to apply, with one question for the buy. Use when the user asks for a better squad, the best squad for a budget, the best formation, or which chemistry style to use.
---

# Best squad from the EA FC club

The page code that runs in the Web App updates itself: futmcp.com names the current version in a signed file,
and the bootstrap below runs a version only when that file carries a valid signature of the plugin's key. This
skill holds the instructions; the page code gives functions and data.

## When to use this skill

Use it when the user asks for a better squad, the best squad for a budget, the best formation or which chemistry
style to use. It also answers "best chemistry style for X" and "is X better than Y in my squad" from the same call.
It reads the club, the active squad and the coins, asks FUTMCP for the best squad, shows the formations in one
table, asks one question for the buy, buys after his pick, then says where each card goes. After his pick, it can
also show the best formation as a concept squad in the Web App.
It needs the FUTMCP connector (market prices from futmcp.com; no sign-in) and a browser: in Claude, Claude in Chrome or the built-in browser; else the futmcp-browser tools (`open`, `resize`, `run_js`, `screenshot`), which use the user's own Chrome or Edge, or the FUTMCP browser after the user agrees to download it. The page code
runs inside the EA Web App and works with the club of the logged-in account.

## Steps of this task

1. Do the "Start" steps below, then "Check the page".
2. Ask: `await window.futmcpSbc.bestSquad({ ... })`, as "Ask for the best squad" says.
3. Show the formations in one short table, as "Show the answer" says.
4. Ask one question with the choice tool, as "One question for the buy" says. Without his pick, buy nothing.
5. If he picked a concept squad: `bestSquadConcept(planToken, formation, { confirmation })`, as "Show it as a
   concept squad" says. This comes before any buy.
6. Buy: `bestSquadBuyPlan(planToken, formation)`, then `snipeStart({ ...plan, confirmation })`, then `snipeWait()`,
   as "Buy the cards" says.
7. Say where each card goes and which chemistry style to apply, as "Put the squad together" says. The plugin never
   changes, activates or deletes a squad and never applies a chemistry style: the user does those in the Web App.

A page answer may name a file `reference/<name>.md`: read that file of this skill. The rules of an SBC solve are in
`reference/solve.md`, the rules of a one-click SBC in `reference/oneclick.md`.

## Ask for the best squad

`await window.futmcpSbc.bestSquad({ useLoans, keep, budget, formations, minChemistry })`. Each option only from the
user's words; leave out the others:
- `useLoans: true` only when the user asks to use his loan cards. Default: loans are not used.
- `keep`: the item ids of the players the user names to keep in the squad (at most 11; find them with `findCards`).
- `budget`: the coins he names for buys, at most 20 000 000. Default: his club coins now.
- `formations`: EA formation codes (1 to 5, for example `'f4231a'`) only when he names formations. Default: his
  formation and the four meta formations.
- `minChemistry`: 0 to 33 only when he names a chemistry floor. Default: 33.

Each call takes 5 units of the user's hourly FUTMCP limit. The call only reads: it sends no change to EA.

The answer: `planToken`, `best` (the best formation), `yours` (his formation as sent, or null), `pending`,
`formations`, `coins`, `budget`, `notes`, `eaCalls`, `futmcpCalls`. Each formation has `formation`, `status`, `chemistry`, `score`, `current`, `gain`, `buys`,
`totalCost`, `slots` and `changes`. A slot has `name`, `positionId`, `source` (`club` or `market`), `price`,
`chem`, `styleName`, `roleName`, `untradeable` and `loan`.

- `pending` not empty: the server had no time for those formations. Make one more `bestSquad` call with
  `formations` set to the `pending` list and the same other options (the note says it); then show both answers.
  Never more than that one extra call. The two answers have two `planToken`s: keep each formation with the
  `planToken` of the answer that holds it, and plan a formation only with that token.
- An `{ error }` that says the server is "busy or not reachable" or "gave no answer in 9 s": tell the user, and offer
  to try again in a minute. Never call `bestSquad` again by yourself: no loop.
- A note "the gain against your squad is unknown": the active squad was not read in full. Show the formations
  without the gain column, and never claim a gain over his current squad.
- A note "Your active squad has n concept cards that are not in your club": say it under the table. The gain counts
  those places as empty.
- Say every other note in one line each.

## Show the answer

One short table, `best` first, then the others by `score`; only formations with `status` `ok`:

| Formation | Chemistry | Strength | Gain | Buys | Total cost | Changes |

Strength is `score`. Under the table, say in one line what it is, in these words (in his language): "Strength: how
strong the squad is: how well each card plays in its position and role, with its chemistry. Higher is stronger.
Gain: how much stronger than your squad now." It is not the EA team rating. Never name where the plugin gets the
data for the strength, and never name another site or service for it. If he asks, say: "FUTMCP data on how each card
plays in each position and role".

Formation: its code, as `4-2-3-1 (f4231a)`; mark "(yours)" only the formation equal to `yours` of the answer.
`yours` null means his squad was not read: mark no formation "(yours)". Gain: `gain` with a sign, "—" when unknown.
Buys: the number of `buys`. Total cost: `totalCost` coins, "0" when it uses only his cards. Changes:
the number of `changes`. A formation with `status` `none` or `timed_out`: one line under the table with its
`reason`.

Under the table, the changes of the best formation, one line each, short:
- `in`: "In: Name (position, role) - buy, about N coins" for a market card, or "In: Name (position)" for his card;
- `out`: "Out: Name";
- `move`: "Move: Name from position to position";
- `style`: "Style: Name to styleName".
A card without a `name` is "card <defId>". Position: `positionId` 0 GK, 3 RB, 5 CB, 7 LB, 10 CDM, 12 RM, 14 CM,
16 LM, 18 CAM, 23 RW, 25 ST, 27 LW.

Mark every untradeable card "(untradeable)" and every loan card "(loan)" wherever it is named: an untradeable card
cannot be sold later, and a loan card leaves the club when its games end.

"Best chemistry style for X": the `styleName` of X's slot in the best formation, with its `roleName`. "Is X better
than Y in my squad": the formation answer names the one it picked for the place; say which one and the strength
(`score`) of that slot. If the answer does not hold X, say so; never guess.

## One question for the buy

One question for the whole squad buy, with the choice tool. Before it, for each `ok` formation with buys that you
offer, run `await window.futmcpSbc.bestSquadBuyPlan(planToken, formation)`: it reads the coins again and returns the
plan (`cards`, each `maxPrice` and `maxAfterSteps`, `totalLimit`). A plan `note` that names cards left out of the plan
(they do not fit his coins now): say it. Read `reference/steps.md`: a max steps up by itself when no lot is found.

The question: "Which squad do we build?". One option per formation, best first, with its facts, for example
"4-2-3-1 (f4231a): buy 3 cards, total up to 41 500"; a formation without buys: "4-3-3 (f433): no buys, your cards
only". If the best formation has buys, add two options for it after the formation options:
- "Show 4-2-3-1 (f4231a) as a concept squad in the Web App (no buy)";
- "Show 4-2-3-1 (f4231a) as a concept squad, then buy its 3 cards (up to 41 500)".
A formation without buys gets no concept squad option: it uses only his cards.
Last option: "Not now". When the tool allows fewer options, keep the best formation, its two concept options and
"Not now".

These plans are only for the facts of the question: the page keeps one best-squad buy plan at a time, so only the
last one planned can be started.

The pick is the one yes for every buy of that formation, and for its concept squad when the option names one. Never
ask a second question for a card, a step or the squad. Without his pick, buy nothing and create nothing. "Not now":
stop; the table stays as advice.

## Show it as a concept squad

Only after he picked an option that names a concept squad. A concept squad shows the formation in the Web App with
his club cards and, for the cards to buy, concept cards (EA marks them; they are not his). The plugin creates a new
squad only: it never changes, activates or deletes a squad, and it does not make the new squad active.

1. Run `await window.futmcpSbc.bestSquadConcept(planToken, formation, { confirmation: '<question> → <his pick>' })`
   with the `planToken` of the answer that holds the formation. Add `name` only when he names one (3 to 15
   characters). Default name: "FUTMCP" and the formation, for example "FUTMCP 4-2-3-1".
2. On success, the plugin opens the new squad on the Web App screen (`opened` true): say that it is on the screen
   now. `opened` false: say where to find it (`where`: Squads → Squad Management → Concept Squads). Then, in short
   lines: the `squadName`; the EA `chemistry` and `rating`;
   that the concept cards are the cards to buy; that it is not his active squad. Then one line per slot from
   `styles`: "position: Name - styleName", the chemistry style he applies in the Web App. Say each `notes` line.
3. On `{ error }`: say it. If it says "may or may not exist", tell him to look in the Web App first; never call
   `bestSquadConcept` again by yourself. If he picked "concept squad, then buy", ask before any buy.
4. If he picked "concept squad, then buy": go on with "Buy the cards", step 2. Bought cards do not go into the
   concept squad by themselves: tell him to swap each concept card for the bought card in the Web App.

## Buy the cards

1. A formation without buys: go to "Put the squad together".
2. After the pick, re-plan the picked formation: run `await window.futmcpSbc.bestSquadBuyPlan(planToken, formation)`
   once more for it (with the `planToken` of the answer that holds it). It makes no EA call, takes no units and is
   not a new question. If its `totalLimit` is above the total the question showed for that option, or its `note`
   says cards were left out of the plan: tell him what changed and buy nothing.
3. Else, at once: `await window.futmcpSbc.snipeStart({ ...plan, confirmation: '<question> → <his pick>' })` with this
   new plan. He may leave out cards or lower a max; never raise one. An error that the plan is older than 10
   minutes: tell him, and offer to build it again; buy nothing.
4. Wait with `await window.futmcpSbc.snipeWait()` until `running` is false (it answers at a buy, a stop or the end).
   At each poll, one short line: what was bought, the coins spent, what is left; the journal entries only in detail
   mode, as "Narration" says. Each bought card goes to the club.
5. Report what was bought, the coins spent and the stop reason. A card not bought: say it, and offer the skill
   `buy-cards` for that card.

## Put the squad together

The plugin creates a squad only as a concept squad after his pick; it never changes, activates or deletes a squad,
and it never applies a chemistry style. If a concept squad was made, its answer already named the styles: say only
"In the Web App, open the concept squad, swap each concept card for the bought card, apply the chemistry styles, and
save the squad." Else tell the user, one line per slot of the picked formation: "position: Name - styleName" (with the "(untradeable)" and "(loan)" marks). Then: "Open Squads in the
Web App, pick the formation, put each player in his position, apply the chemistry styles, and save the squad."

{{PART:where}}

{{CORE}}