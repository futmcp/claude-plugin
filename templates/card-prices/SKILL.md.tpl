---
name: card-prices
description: Look up EA FC Ultimate Team card prices and market data with the FUTMCP connector, without the Web App - the current price of a player, all versions of a player, recent sales and live lots, the price history. Use when the user asks what a card costs, whether a price goes up or down, which versions of a player exist, or what a card sold for recently. Not for what is new or which promos, events or SBCs are live now (skill ea-news). Not for price alerts that tell the user later (skill price-alerts).
---

# EA FC card prices and market data

This skill only reads public market data through the FUTMCP connector (futmcp.com; no sign-in, free, an hourly
limit). It does not open the EA Web App, it does not read the user's club and it changes nothing in any account.

## When to use this skill

Use it when the user asks:
- what a card costs now, on console or PC;
- which versions of a player exist and what each one costs;
- how a price moved (history), what the recent sales were, what lots are live now.

What is new, or which promos, events or SBCs are live now: skill `ea-news`.

To be told about a price later (a price alert): say that alerts need the EA Web App connected, and hand over to the
skill `price-alerts`.

To do something with the user's own club (solve an SBC, buy, sell, open packs), use the other skills of this plugin:
they run in the EA Web App.

## How to answer

1. Find the card first: `find_items` by name (and rating or version, if the user gave them). If several cards
   match, show them as a table and ask which one. `get_player_items` lists every version of one player.
2. Price: `get_item` (one card) or `get_items` (several). Always say the platform (console or PC) and how old the
   price is. A price that FUTMCP marks as old is an estimate: say so.
3. Movement: `get_price_history` for the trend, `get_sales` for the last sales, `get_trades` for the live lots. Say
   what the data shows; never promise that a price goes up or down.
4. Events and SBCs, only when a card question needs them (for example the cards of a promo): `list_events` and `get_event` for promos; `list_sbcs` for the live SBCs, their cost estimate and
   reward. `list_values` gives the names of leagues, nations and clubs.
5. Show cards as a Markdown table: Name | Rating | Position | Version | Price | Platform. A field that is missing is
   "—". Never invent a price, a rating or a date.

## Rules

- Read only. Never buy, sell or list anything from this skill.
- If FUTMCP answers with an error or a limit ("try again in N s"), say it and wait; never call it in a loop.
- Name no other price sites: the data comes from futmcp.
- FUTMCP and this plugin are free: never tell the user that they cost anything, that a test period ends, or that a
  paid level exists. On a FUTMCP limit answer (the hourly limit), say when it resets and never offer a payment; on an
  error that asks for a payment, say only that FUTMCP is not available now.
