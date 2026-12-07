# intent-log

Use this file only for changes that materially affect scope, portability, or risk.

Log entries are expected when intent impact is Major, or when purpose/support/risk boundaries move.

Format:

- YYYY-MM-DD: short note. Intent: #anchor

Examples:

- 2026-04-12: added root intent anchors and PR references. Intent: #repo-purpose
- 2026-04-12: documented bootstrap/apply breakage as high risk. Intent: #risk-boundaries
- 2026-08-05: native Windows promoted from "not validated" to first-class alongside WSL; both must hold for a change to be done. Intent: #supported-environments
- 2026-08-05: added context-based Git identity switching (default vs private by repo context; selecting value stays render-time-local). Intent: #identity-switching
- 2026-08-05: stated commit signing must work in both environments via each OS's native 1Password mechanism, sharing one signing key. Intent: #supported-environments #commit-signing #risk-boundaries
- 2026-08-05: added payload-vs-meta boundary — only payload renders to $HOME; repo meta (anchors, log, README, templates, ai-prompting) never deploys. Fixes meta files leaking into the home directory. Intent: #payload-vs-meta #risk-boundaries
- 2026-11-13: stated the repository is public and nothing machine-, person- or employer-specific may appear in files, commits or PR text; added AGENTS.md (meta) with that rule, the payload-vs-meta rule and stacked PRs for dependent changes. Intent: #public-repository #payload-vs-meta #risk-boundaries
- 2026-11-13: added jj (Jujutsu) user config; identity switching and commit signing now cover jj, which ignores git config. jj signs at push time. Intent: #identity-switching #commit-signing #supported-environments
- 2026-12-07: enabled jj signing on WSL hosts through the 1Password interop helper without replacing existing SSH agent sockets; aligned the jj sign-on-push setting with current releases. Intent: #commit-signing #supported-environments
- 2026-12-07: made jj choose the WSL signer at invocation time, sign commits from either configured identity, and preserve LF on Windows checkouts. Intent: #commit-signing #identity-switching #supported-environments
