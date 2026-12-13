## Errors, limits and the EA queue

If a call returns `{ error }`, show the sentence to the user. On a FUTMCP limit (429) say when it resets, as the
sentence says. The plugin path of FUTMCP is free and has an hourly limit per network.

All calls to EA go through one queue in the page: one call at a time, a random pause of 0.5 to 1.2 s between calls,
and at most 30 calls in any 60 s, like a person in the Web App. A long call is slow on purpose: do not call again.
After EA answers 426 or 429, the page keeps an "EA limits" mode for 5 minutes (a new 426 or 429 extends it): it skips
the optional reads (set-list scans, `costOverview` estimates) and spaces the other
calls 3 to 6 s apart. Each answer then has `eaThrottled: { until, inS, status }` and a line in `notes`: tell the user that EA limits the account and that the plugin slows down to protect it. Do not
start new overviews or many calls before `until`. When EA answers
"too many requests" or a server error (429, 426, 512, 521, 5xx), the page waits (5 s, 10 s, 20 s, up to 60 s) and
reads again at most two times; it never repeats a buy, a move or a save. If the error has `retryInS`, EA still
limits the account: tell the user, wait at least that many seconds, and do not send another call before. The
journal shows each wait as an `ea.backoff` entry with `status` and `waitMs`; tell the user each wait in one plain line
(the status and the seconds). A pause longer than 20 s
is not waited for: the call returns at once with the sentence and `retryInS`. The queue is shared by every version of
the page code in the tab, so loading a new version does not clear a pause.
After a back-off error on `fill` or on a snipe, ask the user again before you run it again: his earlier "yes" does
not cover a second try. Never run it again on your own, not even after `retryInS` seconds. Every refusal of `fill`,
`submit`, `oneClickSubmit` and `snipeStart` says `retrySafe` (nothing was written to EA: the call can be repeated) and
`sameConfirmationValid` (also the same plan: repeat with the same quote, after `retryInS` if any). `retrySafe` true but
`sameConfirmationValid` false: ask again. Both false: something may have gone out; follow the error text.
