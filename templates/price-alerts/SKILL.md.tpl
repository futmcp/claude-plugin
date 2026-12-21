---
name: price-alerts
description: Price alerts for EA FC Ultimate Team cards in the EA Web App: tell the user when a card's price goes below or above a level, list and delete the alerts, show the alerts that fired. Use when the user asks to be told when a card gets cheaper or dearer, to set, list or delete a price alert, or what about their alerts.
---

# Price alerts in the EA FC Web App

The page code that runs in the Web App updates itself: futmcp.com names the current version in a signed file,
and the bootstrap below runs a version only when that file carries a valid signature of the plugin's key. This
skill holds the instructions; the page code gives functions and data.

## When to use this skill

Use it when the user asks to be told when a card gets cheaper or dearer, to set, list or delete a price alert, or what
happened to his alerts. An alert spends no coins and changes nothing in EA: it needs no yes.
It needs the FUTMCP connector (market prices from futmcp.com; no sign-in) and a browser: in Claude, Claude in Chrome or the built-in browser; else the futmcp-browser tools (`open`, `resize`, `run_js`, `screenshot`), which use the user's own Chrome or Edge, or the FUTMCP browser after the user agrees to download it. The page code
runs inside the EA Web App and works with the club of the logged-in account.

An alert belongs to the EA account that is signed in to the Web App, on the platform of the Web App, in Claude and in
ChatGPT alike. At most 20 alerts per EA account. A fired alert stays 7 days.

## Steps of this task

1. Do the "Start" steps below, then "Check the page".
2. A new alert: find the card first with the FUTMCP connector, `find_items` by name (and rating or version, if the
   user gave them). Several cards match: show them as one table (Name | Rating | Version | Price) and ask one
   question, which card. Then `await window.futmcpSbc.alerts.create({ defId, below })` for "tell me when it gets
   cheaper than N", or `{ defId, above }` for "dearer than N"; add `label` only when the user gave one. Without a level,
   ask for it in the same question as the card. Say in one line what the alert waits for: the card, the platform,
   "below" or "above" and the level.
3. His alerts: `await window.futmcpSbc.alerts.list()`, one table:

   | Card | Platform | Condition | Level | State |

   Card: `name` ("—" when null, then the `defId`); add the `label` in brackets when it is set. Condition: "below" or
   "above". State: "waiting" for `armed`, "fired" for `fired` (it waits for the price to come back, then it can fire
   again). Under the table: "N of `limit` alerts".
4. Delete: `await window.futmcpSbc.alerts.remove(id)` for the alert the user named, with the `id` from `alerts.list()`.
   When his words fit more than one alert, show them and ask which one. Say in one line which alert is gone.
5. What fired: `await window.futmcpSbc.alerts.inbox()`, one table, the newest first:

   | Card | Platform | Price | Level | Fired |

   Card: `name` ("—" when null, then the `defId`), with "new" after it when `isNew` is true. Price: `price`, the price
   that fired the alert. Level: "below" or "above" and `threshold`. Fired: `firedAt` (unix seconds) as the time ago,
   for example "3 h ago". No entry: "No alert fired in the last 7 days."
6. Say once in the session, after the first alert or the first list: "Nothing reaches your phone today: a fired alert
   waits in this chat until you ask about your alerts or open the plan of the day."

A `{ error }` answer of any `alerts.` call: say `error` in one line and stop this step; never call it again by itself, except once after the login.
An error that asks for the Web App means the user is not signed in: do the "Login" steps, then, after the login, the step once more.

A page answer may name a file `reference/<name>.md`: read that file of this skill. The rules of an SBC solve are in
`reference/solve.md`, the rules of a one-click SBC in `reference/oneclick.md`.

{{PART:where}}

{{CORE}}