## Claim all rewards and open all packs

One yes for all: objective rewards, then every own pack. Player picks stay with the user. The only
quick sell is a cosmetic duplicate (kit, goal music …) the Web App cannot store; reward items the Web App redeems (coins,
XP, a pack, an Evolutions slot token) are redeemed. The question names each with its coins or amount.

1. `await window.futmcpSbc.collectAll()` (no words) reads what can be claimed and the own packs: `claimable`
   (category / group and its rewards), `packs`, `playerPicks`, `question`, notes. Nothing changes.
2. Show it in a short table. If he already picked an option that names the packs or the rewards ("Open packs (N)" of
   `club-assistant`), ask nothing: go to step 3 with `confirmation: '<that question> → <option>'`. Else ask
   `question` as it is (his language) with the choice tool; options "Claim all" and "Not now".
3. After "Claim all": `collectAll({ confirmation: '<question> → Claim all' })`. It claims each ready group like
   the Web App's Claim All, moves the unassigned cards (new ones to the club, duplicates to SBC storage), and opens
   packs one by one, as many as fit in the call; cosmetic duplicates are quick sold first. While it answers `more: true`, call it
   again with the same confirmation; never with other words.
4. Report `claimed`, `moved`, `redeemed`, `quickSold`, `opened` (each pack and its best card), `stopped` and every note, then judge the
   pack cards for SBCs (`reference/packvalue.md`). A refused claim or a stop is not retried: say it and stop.
