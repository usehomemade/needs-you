---
id: TASK-75
title: needs-you ask/say/done restart the app after the user quits it
status: Done
assignee: []
created_date: '2026-12-01T23:07:34Z'
updated_date: '2026-12-02T08:46:01Z'
labels: []
dependencies: []
ordinal: 75000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
## Problem
The needs-you CLI (ask, say, done, status and the test commands) and the MCP server's ask/say/done start the app with `open` when it is not running. Agents call them often, so the app comes back right after the user quits it.

## Done means
- No needs-you command and no MCP tool ever starts the app. Only the user does.
- When the app is closed, the CLI prints `{"status":"not_running",...}` and exits 2; the MCP tool returns a plain "not running, carry on in chat" result (not an error).
- The agent instructions say what not_running means.

## Out of scope
- Any setting to opt back into auto-start.

## Checklist
- [x] Client.send defaults to launch: false; the open-the-app path is gone
- [x] CLI and MCP answer not_running
- [x] AgentInstructions text + version bump
- [x] swift test passes; checked with the app quit
- [x] Released and verified
<!-- SECTION:DESCRIPTION:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
Released in v1.7.1 (34fb5b3). On 2 Dec the Mac still ran 1.7.0 (Sparkle had not updated it), so the old CLI kept opening the app. Installed main (same code as 1.7.1) with scripts/install.sh, quit the app, then ran `needs-you ask "test"`: printed not_running, exit 2, app stayed closed. ~/.claude/needs-you.md now has the not_running line. MCP server processes started before the install still run the old code until their chat reconnects the MCP server.
<!-- SECTION:NOTES:END -->
