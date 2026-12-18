## Reward packs one by one

The user picked "One by one" in the packs question of the plan (`reference/plan.md`): cards from a reward pack can
make the next SBCs of the plan cheaper (owner, 2026-12-18).

1. Before the first SBC, open the own packs that are not a player pick, as "Now" does (`reference/packs.md`).
2. After each submitted SBC that is not the last, when its rewards hold a pack that is not a player pick, stop and
   ask with the choice tool: "Open <pack names> now?", one fact per line ("— the reward of <SBC>", "— its cards can
   make the next SBCs cheaper", "— next: <next SBC>"), options "Open" and "Later".
3. "Open": run `openPacks` for those packs with `confirmation: '<that question> → Open'`, show the cards (one table,
   with the `usefulFor` hint), then go on with the plan: the next `solve` reads the club again and sees the new cards.
   "Later": go on.
4. After the last SBC: ONE question for its reward packs and every reward pack left with "Later" ("Open N packs?",
   options "Open" and "No").
5. The budget of the plan stays: this question is not a plan question, and it never covers a buy or a submit.
