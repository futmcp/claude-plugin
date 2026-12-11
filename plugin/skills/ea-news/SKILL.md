---
name: ea-news
description: What is new in EA FC Ultimate Team, without the Web App and without the user's club: SBC sets and promos released since a time, events that started, the promos, events and SBCs live now, and what ends within 48 hours, with the published SBC cost. Use when the user asks what is new, what EA released, which promos, events or SBCs are live now, or what ends soon. Not for the SBCs worth doing for the user's own club (skill sbc-advice) or card prices (skill card-prices).
---

# What is new in EA FC Ultimate Team

This skill only reads public data through the FUTMCP connector (futmcp.com; no sign-in, free, an hourly limit). It
does not open the EA Web App, it does not read the user's club and it changes nothing in any account.

## When to use this skill

Use it when the user asks:
- what is new from EA: new SBC sets, new promos and events;
- which SBCs or promos are live now;
- what ends soon.

To do something with the user's own club (a plan of the day, solve an SBC, open packs), use the other skills of this
plugin: they run in the EA Web App.

## How to answer

1. Call the FUTMCP tool `list_new_content` once. Pass `since` only when the user names a time (for example "since
   yesterday 18:00"): an ISO time in UTC such as `2026-12-05T18:00:00Z`. Without it the tool looks back 48 hours. A
   time more than 14 days back counts as 14 days; a time in the future is refused: say so and ask again.
2. Show three blocks, each as a Markdown table; leave out an empty block and say it is empty in one line:
   - **New SBCs** (`sbcs`): | SBC | Type | Reward | Cost console | Cost PC | Time left |. Upgrade SBCs without an end time
     (an SBC whose name or set name has "Upgrade", `ends_at` null) come last in the table; one with an end time keeps
     its place, and a line under it says so: "Upgrade SBCs are at the end of
     the list: lowest priority". Type: `squad` → "squad",
     `one_click` → "one-click". Cost is the published estimate in coins (`cost.console`, `cost.pc`), "—" when null.
     Reward: `reward.text` (for example "Douvikas (85, TOTW), 2x Gold Pack (untradeable)"); "—" for `none`,
     "not known yet" for `unknown`.
     Time left from `ends_at` (unix seconds), "—" when null.
   - **New events** (`events`): | Event | Type | Started | Time left |, from `starts_at` and `ends_at`.
   - **Ends within 48 h** (`ending_soon`): | Name | Kind | Reward | Time left |, soonest first, as the tool gives
     them. Reward: `reward` of the row ("—" for an event, `none` or null; "not known yet" for `unknown`).
3. Status in the user's club. If the page code (`window.futmcpSbc`) is already loaded in this conversation, call
   `await window.futmcpSbc.sets()` once and leave out of both SBC tables each SBC whose set id is not in its `sets`
   (done, expired, locked or not started for this account); compare the ids as numbers. Without the page code, write one line under the tables:
   "status in your club not checked". Never mention an SBC that the answer left out unless the user asks about it.
4. Say how fresh the data is: `observed_at` (unix seconds) as "data from N minutes ago". When `stale` is true, say
   that the data may be old.
5. End with a handover: "Next: a plan for your club today (skill `club-assistant`)". When the user names one of the
   SBCs, hand over to the skill `sbc` instead.

## Rules

- Read only. Never buy, sell, submit or open anything from this skill.
- Say only what the tool answered. Never name a release time, a schedule or a day of the week for EA content, and
  never predict which promo, SBC or card comes next.
- Never invent a cost, a time or a name; a field that is null is "—".
- If FUTMCP answers with an error or a limit ("try again in N s"), say it and wait; never call it in a loop.
- Name no other site or service: the data comes from futmcp.
- FUTMCP and this plugin are free: never tell the user that they cost anything, that a test period ends, or that a
  paid level exists. On a FUTMCP limit answer (the hourly limit), say when it resets and never offer a payment; on an
  error that asks for a payment, say only that FUTMCP is not available now.
- Never load the page code or open the EA Web App from this skill, and never run its "Start" steps. The one page
  call is `sets()` of step 3, and only when the page code is already loaded.
