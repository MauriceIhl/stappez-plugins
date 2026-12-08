---
name: stappez-mockups
description: Build and export device mockup presentations in the Stappez Mac app through its MCP tools (status, project, get, catalog, media, edit, preview, export, help). Use when the user asks for a device mockup, an app or website screenshot on an iPhone, MacBook, iPad, watch or display, a product shot, or a short animated device video made with Stappez.
---

# Build mockups with Stappez

Stappez is a Mac app. Every edit appears live in its window and the user can undo or fine-tune it there. The Stappez app must be installed; the tools start it when needed.

## Workflow

1. Call `status` alone first. It reports the connection, the permissions the user granted, the export folder and the open project. If a needed permission is missing, tell the user which switch to turn on in Stappez › Settings › MCP; do not retry.
2. Start or open a project: `project {action:"new", name}` or `project {action:"open", name}`. Then `get` for the compact summary with scene and device ids. Never invent ids.
3. Call `catalog` (filter with `kind` and `query`) for device models, finishes, scene kinds, aspect ratios, backgrounds, presets and camera moves before choosing any of them.
4. Put the user's screenshot or video on a screen with `media {path}`. The path must be absolute. A file outside the folders the user allowed asks the user once in Stappez.
5. Before your first `edit`, read `help {topic:"ops"}` (and `help {topic:"op:<kind>"}` for a specific op). Send related changes as one `edit {ops:[...]}`: every call is one undo step and runs all-or-nothing.
6. Check the result with `preview {times:[...]}` (1–6 times in seconds). Look at the contact sheet and fix what is off before exporting.
7. Save with `project {action:"save"}`, then `export {kind:"image", name:"shot.png", time}` or `export {kind:"video", name:"film.mp4", range:[start, end]}` (at most 10 s). Files go to the export folder the user chose in Stappez.

## Rules

- Call Stappez tools one at a time: wait for each result before making the next Stappez call (do not batch parallel calls to Stappez).
- Long saves, imports and exports return `{status:"running", operationId}`: call the same tool with only `operationId` to keep waiting.
- `liveEdit` means the user is working in the Stappez window right now: wait a moment and try again; never fight their edits.
- Errors are `{code, message, hint}`; follow the hint. `staleRevision` means the project changed: call `get` again before editing.
- Some settings are GUI-only (`help {topic:"limits"}`); tell the user what to do in the window instead of guessing an op.
- Report what you built, the preview you checked and the exported file names.
