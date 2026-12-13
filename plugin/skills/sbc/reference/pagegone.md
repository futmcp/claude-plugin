## When the page code is gone

The login takes the tab to the EA sign-in page (`signin.ea.com`, `accounts.ea.com`) and back, and a reload of the Web
App starts the page over: both remove the page code. When `window.futmcpSbc` is undefined, or a call fails because the
page navigated or reloaded, run the bootstrap again and check `window.futmcpSbc.api` again (Start, step 3), then
repeat the call. On the sign-in page the bootstrap answers `notWebApp`: the user is still logging in, never type
there. Back on the Web App it loads the code: go on with `loginWait`. If it loads another version than the one whose
instructions you follow, do the "Start" steps again from step 3.
