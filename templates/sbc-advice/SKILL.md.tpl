---
name: sbc-advice
description: Find the EA FC Squad Building Challenges (SBCs) that are worth doing now for the user's own club: new SBCs worth doing, the cheapest ones, the free ones from club cards, the reward against the cost, and a daily round of free upgrades. Use when the user asks which SBCs to do for their club, which new SBCs are worth doing, or for a daily SBC round. Not for what is new or live in general (skill ea-news) or a plan of the whole day (skill club-assistant).
---

# Which SBCs to do: advice for the EA FC Web App

The page code that runs in the Web App updates itself: futmcp.com names the current version in a signed file,
and the bootstrap below runs a version only when that file carries a valid signature of the plugin's key. This
skill holds the instructions; the page code gives functions and data.

## When to use this skill

Use it when the user asks which SBCs are worth doing, which new SBCs are worth doing, what an SBC costs against its reward, or
wants a daily round of the SBCs their club does for free.
It needs the FUTMCP connector (market prices from futmcp.com; no sign-in) and a browser: in Claude, Claude in Chrome or the built-in browser; else the futmcp-browser tools (`open`, `resize`, `run_js`, `screenshot`), which use the user's own Chrome or Edge, or the FUTMCP browser after the user agrees to download it. The page code
runs inside the EA Web App and works with the club of the logged-in account.

## Steps of this task

1. Do the "Start" steps below, then "Check the page".
2. The `snapshot()` loop: `await window.futmcpSbc.snapshot()`, again after `retryInS` s while it answers `more: true`.
   Never on a timer or in the background. Again (`snapshot()` loop, then `advise()`) only after an action or when the
   user asks. With `eaThrottled` in an answer, say its note once and do not ask for a new snapshot before it ends.
3. `await window.futmcpSbc.advise()`. An error of `snapshot` or `advise`: say it in one line, go on with what the user
   asked; do not loop.
4. Show the table, as the "How to show the advice list" section below says. A row is advice. It is never a yes.
   The page sends only the SBCs this account can do now. Never mention an SBC that the answer left out unless the
   user asks about it.
5. After the user picks one row or several (or says "all of them"): `reference/plan.md`, one question for all of
   them and one about packs in the same call. `solve(setId, challengeId)` as `reference/solve.md` says (a one-click row:
   `reference/oneclick.md`); if the exact cost differs from the row by more than 10 %, say so in the plan table. To
   submit, follow `reference/submit.md`.
6. Rows with 0 coins and 0 buys: offer the daily round of the free SBCs, as the "Daily round" section below says.

{{PART:advice}}

{{PART:daily}}

{{PART:where}}

{{CORE}}