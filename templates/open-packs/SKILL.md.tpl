---
name: open-packs
description: Open the user's own EA FC packs in the EA Web App, claim objective rewards, sort the new cards and the unassigned pile (club, transfer list, SBC storage), and say what each card is worth and which SBCs can use it. Use when the user asks to open packs, claim rewards or objective rewards, collect everything, or clear the unassigned pile.
---

# Open packs and claim rewards in the EA FC Web App

The page code that runs in the Web App updates itself: futmcp.com names the current version in a signed file,
and the bootstrap below runs a version only when that file carries a valid signature of the plugin's key. This
skill holds the instructions; the page code gives functions and data.

## When to use this skill

Use it when the user asks to open their packs, to claim the rewards or objective rewards (Claim All), or to clear the
unassigned pile.
Open packs only when the user asks for it.
It needs the FUTMCP connector (market prices from futmcp.com; no sign-in) and a browser: in Claude, Claude in Chrome or the built-in browser; else the futmcp-browser tools (`open`, `resize`, `run_js`, `screenshot`), which use the user's own Chrome or Edge, or the FUTMCP browser after the user agrees to download it. The page code
runs inside the EA Web App and works with the club of the logged-in account.

## Steps of this task

1. Do the "Start" steps below, then "Check the page".
2. The user asks to claim everything: `collectAll()`, as the "Claim all rewards and open all packs" section below says.
   He asks to open packs: `myPacks()`, one question, then `openPacks`, as the "Open own packs on request" section below
   says.
3. Report the cards of each pack, then judge them for SBCs, as the "Pack cards in SBCs" section below says.
4. Quick sell only after a separate yes that names the cards.

A page answer may name a file `reference/<name>.md`: read that file of this skill. The rules of an SBC solve are in
`reference/solve.md`, the rules of a one-click SBC in `reference/oneclick.md`.

{{PART:packs}}

{{PART:collect}}

{{PART:packvalue}}

{{PART:where}}

{{CORE}}