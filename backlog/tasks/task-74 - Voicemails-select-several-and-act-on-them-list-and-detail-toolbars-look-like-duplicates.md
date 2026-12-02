---
id: TASK-74
title: >-
  Voicemails: select several and act on them; list and detail toolbars look like
  duplicates
status: Done
assignee: []
created_date: '2026-12-01T12:41:23Z'
updated_date: '2026-12-02T11:09:37Z'
labels:
  - bug
  - feature
dependencies: []
ordinal: 74000
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The owner, 1 Dec 2026: needs to select several voicemails and act on them together (play, mark heard/unheard, delete). Also the Voicemails page shows play and delete twice: the list toolbar has Play Unheard and Clear Heard (MainWindow.swift ~670), the detail pane has Play, Mark as Heard and Delete for the open voicemail (~794). Same icons, so it reads as duplicates.

## Proof

- 2026-12-02 Done: 34fb5b3c0 on main. served Coolify needs-you-site@cc8f973; CI https://github.com/usehomemade/needs-you/actions/runs/46766854455 (tracker-sync)
<!-- SECTION:DESCRIPTION:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
Branch feat/task-74-voicemail-multiselect (not pushed).
- Voicemails and Conversations lists select several rows: Command-click, Shift-click, Command-A, Delete key. Nav keeps a Set of selected ids.
- One toolbar acts on the selection: the detail column's Play / Mark as Heard or Unheard (Shift-Command-U) / Delete, titled with the count ("Delete 3 Voicemails"). Several selected: the detail shows "3 Voicemails Selected" with a short summary.
- The list column's Play Unheard and Clear Heard buttons are gone; a single "All Voicemails" menu (ellipsis) holds Play All Unheard, Mark All as Heard, Delete All Heard... (asks first).
- Right-click acts on the selection when the clicked row is in it (contextMenu(forSelectionType:)).
- Delete and Mark as Heard/Unheard can be undone (Edit > Undo, with redo). After a delete the next row is selected, as in Mail.
- Conversations: same multi-select, Delete with Undo, Copy N Transcripts; the live conversation is never deleted.
- Logic in NeedsYouShared/ListSelection.swift, tested in ListSelectionTests (swift test: 210 pass).
- Checked in the app (ui-demo, read-only data): one selected, three selected, the All Voicemails menu, toolbar delete moving to the next row. Right-click menu and Undo not driven in the app (needs physical input).

Released in v1.7.0 (commit 83534c8). Owner tested Cmd-click select, delete and Cmd-Z undo on the local build. Notarized release installed.
<!-- SECTION:NOTES:END -->
