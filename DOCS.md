# Needs You docs

- Overview and releases: [README.md](README.md).
- Agent setup: [docs/agents.md](docs/agents.md). Building: [docs/building.md](docs/building.md). Permissions: [docs/permissions.md](docs/permissions.md). Voice: [docs/voice.md](docs/voice.md). Privacy: [docs/privacy.md](docs/privacy.md).
- Tasks: `backlog/tasks/`. Commands:
  - `backlog task list --plain` (`-s "In Progress"` filters by status)
  - `backlog task view TASK-12 --plain`
  - `backlog task create "Title" -d "What and why" -s "To Do" -l bug`
  - `backlog task edit TASK-12 -s "In Review" --append-notes "..."`
  - `backlog board`

## How to verify

- Tests: `swift test` (`Tests/`). Test a change in the real app with `SKIP_MODELS=1 scripts/install.sh`.
