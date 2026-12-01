# Needs You rules

## Tickets

- Backlog.md in the `backlog/` folder tracks all work. Never use Linear for Needs You.
- Every new bug, feature or task becomes a Backlog task right away.
- Tasks are public. The public-repo rule below applies to them: no real names, chat titles, folders, hosts or secrets.
- Old tasks keep their old id as a label (`hm-1427`) and as an "Old id:" line, so older commit messages still lead to them.
- Commit messages reference the task id, for example `fix: island stays stuck (TASK-12)`.
- Statuses match reality (global RULES.md; release flow in FACTS.md): Backlog = not planned; To Do = planned next, or waiting on the owner (label `needs-owner`); In Progress = someone works on it now; In Review = pushed to main, release or deploy not yet checked; Done = released and verified, proof (version, commit, check) in the task.

## Releases

- Commit subjects decide the next release version (README → Releases): `feat:` for features, `fix:` for fixes, `feat!:` for breaking changes, `[skip release]` to skip one.

## Public repo

- This repo is public: tests, comments, docs and commit messages use made-up chat titles, folders and names, never the owner's real ones.

## Testing and signing

- Never run `needs-you wake-test` against real chats; tests use an armed throwaway herdr pane only.
- Installing a build is pre-approved (the owner, 26 Nov 2026): run `SKIP_MODELS=1 scripts/install.sh` from the repo or worktree whenever you need to test a change in the real app. It replaces ~/Applications/Needs You.app and restarts it; no need to ask first.
- Never sign with an Apple Development certificate: macOS ties Accessibility, Microphone and Speech Recognition grants to the certificate, so a different one resets them. Local builds and release builds both sign with the Developer ID certificate in FACTS.md.
