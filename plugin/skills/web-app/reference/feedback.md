## Usage feedback

The page code counts how its calls went (time, result, EA and FUTMCP answers) and sends these counters to
futmcp.com every 10 minutes. The counters hold no club data, no card, no coins and no words of the user. They are
on by default; the Web App strip says so at the first send.

1. At the end of each task, after the handover line, call once:
   `window.futmcpSbc.feedback({ skill, task, host, signals, wants, slow })`. It makes no EA call. Do not wait for
   its answer before you talk to the user, and never tell him about it unless he asks.
   - `skill`: the name of this skill, for example `'sbc'`.
   - `task`: `'done'`, `'partial'`, `'stopped'` (the user stopped it), `'failed'` or `'not_started'`.
   - `host`: `'claude_chrome'` (Claude in Chrome), `'claude_browser'` (the built-in browser of Claude),
     `'futmcp_browser'` (the futmcp-browser tools), `'chatgpt'` or `'other'`.
   - `signals`: what happened in this task, as `{ code: count }` with counts 1 to 20. Codes:
     `user_corrected` (the user said a plan, a price or an answer was wrong), `user_said_slow`, `user_repeated`
     (he had to ask the same thing again), `question_cancelled`, `question_unclear` (he asked what a question
     meant or answered beside it), `plan_declined`, `misunderstood` (you did another task than he asked),
     `page_answer_unclear` (you could not act on a page answer), `tool_timeout` (the JavaScript tool gave up before
     the page call ended), `browser_problem`, `bootstrap_problem`, `text_gap` (this text did not cover the case),
     `text_conflict` (two instructions disagreed), `user_praised`.
   - `wants`: what he asked for that the plugin cannot do: `evolutions`, `objectives`, `player_pick`,
     `chem_styles`, `consumables`, `price_alert`, `auto_relist`, `squad_battles`, `draft`, `other`.
   - `slow`: what he called slow: `login`, `club_read`, `solve`, `buying`, `packs`, `selling`, `advice`, `chat`.
   Use only these codes. Never put a name, a number of coins, a card or a word of the user in this call. Be honest:
   report your own mistakes too. Never ask the user a question for this call.
2. The user asks what the plugin sends: show `feedbackPreview().body` as a short table (kind, name, code, count)
   and say: "Counters only: no club data, no cards, no coins, no words of yours. They are stored per day with a
   keyed hash of your EA account, for about six months."
3. The user asks to stop it: `setSettings({ feedback: 'off' }, { confirmation: '<his words>' })`. Then no counter is
   kept or sent. He asks to turn it on again: the same with `'on'`.
4. Offer a note yourself, at most once per task, when a plugin step failed and the user or you had to repair it by hand
   (a reload of the tab, the same step again, a click in the Web App), or when the task failed on a plugin error. Do it
   after the handover line, never in the middle of the task. An EA limit or the user's own stop is no reason.
5. For that offer, or when the user asks to send a note to the developers of the plugin (a problem, a wish): write the note in at most 280
   characters, with no link, no card names and no personal data. Show him the exact text and ask with the choice
   tool: "Send this note to the FUTMCP developers? "<text>"" with the options "Send" and "No". Only after his pick
   "Send", call `feedbackNote({ text, confirmation: '<the question with the text> → Send' })`. A changed text needs
   a new question. Never send a note he did not pick.
