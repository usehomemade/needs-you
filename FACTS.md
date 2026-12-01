# Needs You facts

- Tracker: Backlog.md, folder `backlog/` (config `backlog/config.yml`, task prefix `task`). Not Linear.
- Release flow: main only. Work lands on `main`; every push to `main` that changes the app becomes a new version, built, signed, notarized and published by `.github/workflows/release.yml`. Feature branches (`feat/*`, `bug/*`) exist but are not required.
- Automatic releases stay off until the repo variable `RELEASES_ENABLED` is `true`. Manual runs (`workflow_dispatch`) default to a dry run.
- Repo: https://github.com/usehomemade/needs-you (public).
- The app installs and updates its agent instructions itself: `~/.claude/needs-you.md`, imported from `~/.claude/CLAUDE.md` with `@needs-you.md`. The text is `AgentInstructions.defaultText(name:)` in `Sources/NeedsYouShared/AgentInstructions.swift`, with the user's name from Settings → General ("the user" when none is set).
- Signing: local builds (`scripts/install.sh`) and release builds (GitHub Actions) both use the Needs You Developer ID certificate, SHA-1 `F5F5EF29141AD0A613C1B7AAEB2DE13D432068A2` (team 34LRG4TQRP). The certificate and its password are the `MACOS_CERT_P12` / `MACOS_CERT_PASSWORD` secrets (GitHub Actions secrets and the team's secret store). On a new Mac, import the p12 into the login keychain with `-T /usr/bin/codesign`.
