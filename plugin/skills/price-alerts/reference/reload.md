## Reload and a waiting version

A page keeps the FIRST version it loaded. When the signed update names another version, the bootstrap answers
`{ kept, wanted, reason }` (`window.futmcpSbcKept` too). Then ALWAYS run `await window.futmcpSbc.snipeStatus()` first:
- `running` true or `uncertain` set: say the new version will wait, keep working with the loaded version and do not
  ask for a reload. Ask for a reload only after the snipe ended (or `snipeStop()` returned) and any uncertain buy or
  bid was acknowledged with `snipeAcknowledge({ confirmation })` after the user checked and said what they saw
  (`snipeStatus()` no longer shows `uncertain`);
- otherwise say: "A new plugin version is waiting. Please reload the Web App tab." After the reload: the bootstrap,
  the "Start" steps from step 3, the login flow.
- Cap of one reload: if `kept` comes back right after a reload, stop and tell the user.
