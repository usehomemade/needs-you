---
id: TASK-75
title: needs-you ask/say/done restart the app after the user quits it
status: In Progress
assignee: []
created_date: '2026-12-01T23:07:34Z'
updated_date: '2026-12-01T23:07:45Z'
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
- [ ] Client.send defaults to launch: false; the open-the-app path is gone
- [ ] CLI and MCP answer not_running
- [ ] AgentInstructions text + version bump
- [ ] swift test passes; checked with the app quit
- [ ] Released and verified
<!-- SECTION:DESCRIPTION:END -->
