# Security

## Report a problem

Use GitHub private vulnerability reporting: the Security tab of this repository → Report a vulnerability.
Or write to support@futmcp.com. Do not open a public issue for a security problem.

We answer within 7 days.

## In scope

- The loader in the skills, the signature and hash checks, the rollback check.
- `scripts/verify-release.mjs`.
- Skill text that could make Claude spend coins, submit, sell or open packs without your yes.
- The page code served from `https://futmcp.com/plugin/`.

## Out of scope

- Actions of EA on your account.
- Rate limits of futmcp.com.
- Problems that need a changed or a hostile copy of the plugin on your own machine.

## If the signing key leaks

We make a new key pair, publish a new plugin version with the new public key, and say so in the
changelog and in a security advisory. There is no way to revoke a key from a distance: an installed copy
of the plugin keeps trusting the old key, and anything signed with it, until you install the plugin version
with the new key. Update the plugin as soon as the advisory asks you to.
