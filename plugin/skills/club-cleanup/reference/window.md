## Window and screen

The skill sets a 1440x900 viewport ONCE (the `resize` tool of futmcp-browser, or the window or viewport setting of another browser). Set it again only when the Web App shows "Resize Window"
(`status().screen.resizeScreen`, or `{ error, resizeScreen: true }`), then call again ONCE; same answer: stop and tell
the user.

`fill`, `submit` and `oneClickSubmit` show each step first, then do it (`visual: true` by default). An SBC snipe
keeps the market on screen while it buys, places the bought cards one by one at the end and does not start in a
narrow window. Request and one-click buy runs open no market screen: each buy is a line of the plugin's action feed,
which the strip in the Web App's top bar shows when it is on the page (a click opens the last 6).
Nothing presses Submit, Buy Now, Make Bid, Quick Sell, Open, List, Claim, Auto-Select or Review. A step that cannot be
shown is refused ("too narrow", "not usable", "could not be shown"): ask the user to fix the window. `{ visual: false }`
only when he says to go on without seeing it (then `fill` skips the narrow check too). To show a screen he asks for:
`uiOpen(['Home', 'SBC', 'All', '<set>', '<challenge>'])`.

When you show a plan with several steps, call `planShow({ step, of, title, waiting: true })` before you ask and
`planShow(null)` when the plan ends. The strip only shows. A click on the page is never a yes.

`status().screen.usable` false (`hint` says why): `await window.futmcpSbc.recoverScreen()` (refused while a snipe, a
call or the EA queue is busy: wait, try again). Ask for a tab reload only on `reloadNeeded: true` or `askReload: true`
(also `stuckShield: true`), never while a snipe runs or a buy is uncertain; the plugin cannot reload the tab. After
the reload: the bootstrap, `loginGrace()`, then `resume()` when `status().resumable` is set (`solve` of a challenge
with bought cards not yet resumed is refused until `resume()`). `status().screen.modal`: an open window. The plugin
closes the reward window of an SBC; the user answers any other.
