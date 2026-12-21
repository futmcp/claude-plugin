---
name: price-alerts
description: Price alerts for EA FC Ultimate Team cards in the EA Web App: tell the user when a card's price goes below or above a level, list and delete the alerts, show the alerts that fired, send fired alerts to the user's Discord. Use when the user asks to be told when a card gets cheaper or dearer, to set, list or delete a price alert, what about their alerts, or to get fired alerts on Discord or stop them.
---

# Price alerts in the EA FC Web App

The page code that runs in the Web App updates itself: futmcp.com names the current version in a signed file,
and the bootstrap below runs a version only when that file carries a valid signature of the plugin's key. This
skill holds the instructions; the page code gives functions and data.

## When to use this skill

Use it when the user asks to be told when a card gets cheaper or dearer, to set, list or delete a price alert, or what
happened to their alerts. An alert spends no coins and changes nothing in EA: it needs no yes.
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
   When the user's words fit more than one alert, show them and ask which one. Say in one line which alert is gone.
5. What fired: `await window.futmcpSbc.alerts.inbox()`, one table, the newest first:

   | Card | Platform | Price | Level | Fired |

   Card: `name` ("—" when null, then the `defId`), with "new" after it when `isNew` is true. Price: `price`, the price
   that fired the alert. Level: "below" or "above" and `threshold`. Fired: `firedAt` (unix seconds) as the time ago,
   for example "3 h ago". No entry: "No alert fired in the last 7 days."
6. Once in the session, after the user creates their first alert in this session (step 2): `await
   window.futmcpSbc.alerts.discordStatus()`. It makes no EA call. Check the cases in this order, the first that matches:
   - `available` false: say "A fired alert waits in this chat until you ask about your alerts or open the plan of the day."
     Say nothing else about Discord, also when `linked` is true.
   - `linked` true and `state` "broken": say "Discord alerts stopped: FUTMCP cannot message you. Reconnect?" A yes: step 7.
   - `linked` true: say "Fired alerts also come to your Discord."
   - `linked` false: offer at most once per session: "Want fired alerts on your phone? I can connect your Discord (one
     click)." A yes: step 7. If the user says no, do not offer it again in this session.
   - An error of `discordStatus()` in this step: say nothing about Discord; the error rule below does not apply here.
7. Connect Discord, after a yes to the question of step 6 or when the user asks for fired alerts on Discord or on
   their phone: `await window.futmcpSbc.alerts.discordLink()`. Show `url` as a clickable link,
   `[Connect Discord](<url>)`, never as bare text, and say: "Open it in the next 10 minutes and allow FUTMCP on
   Discord's page. Discord adds you to the FUTMCP server, because Discord sends a direct message only to a member of a
   shared server. Then fired alerts of this EA account also come to you as a direct message (at most one message per
   alert per hour)." The link works once. When the user says they are done: `await
   window.futmcpSbc.alerts.discordStatus()`; `linked` true: "Fired alerts also come to your Discord (`name`).", without
   the brackets when `name` is null; else say that Discord is not connected yet and offer a new link.
8. "stop Discord alerts" (or any words that ask to stop the Discord messages): `await
   window.futmcpSbc.alerts.discordUnlink()`. `unlinked` true: "Discord alerts are off. A fired alert waits in this chat."
   `unlinked` false: "Discord was not connected." The alerts themselves stay.

A `{ error }` answer of any `alerts.` call: say `error` in one line and stop this step; never call it again by itself, except once after the login.
An error that asks for the Web App means the user is not signed in: do the "Login" steps, then, after the login, the step once more.

A page answer may name a file `reference/<name>.md`: read that file of this skill. The rules of an SBC solve are in
`reference/solve.md`, the rules of a one-click SBC in `reference/oneclick.md`.

{{PART:where}}

{{CORE}}