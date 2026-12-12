---
name: stappez-mockups
description: Build and export device mockup presentations in the Stappez Mac app through its MCP tools (status, project, get, catalog, media, edit, preview, export, help). Use when the user asks for a device mockup, an app or website screenshot on an iPhone, MacBook or display, a product shot, a short animated device video, or to recreate a reference shot or video in Stappez.
---

# Build mockups with Stappez

Stappez is a Mac app. Every edit appears live in its window and the user can undo or fine-tune it there. The tools start the app when needed. Spend few calls: build and check in the same call.

## Workflow

1. `status` alone first: connection, permissions, export folder, open project. A missing permission: tell the user which switch to turn on in Stappez › Settings › MCP; do not retry.
2. Build in one call: `project {action:"new", name, ops:[...], preview:[start, middle, end]}` creates the project, applies the ops as one undo step and returns the summary and a contact sheet. To change an existing project: `project {action:"open", name}`, then `get`. Never invent ids; use the ids `get` and the receipts return.
3. Look up only what you need: `catalog {kind:"models"}` (or `scenes`, `backgrounds`, `presets`, `cameraViews`), and `help {topic:"ops:camera"}` (a group, or kinds such as `ops:cameraView,cameraMove`) for op fields with examples. `help {topic:"ops"}` is the index of every op.
4. Screen content: ask the user for the screenshot or video and attach it with `media {path}` (absolute path). Without one, keep the default artwork.
5. Iterate with `edit {ops:[...], preview:[times]}`: one undo step and the contact sheet in the same reply. The receipt lists each changed field with its new value; `get` is rarely needed.
6. `export {kind:"video", name:"film.mp4", range:[start, end]}` or `export {kind:"image", name:"shot.png", time}`. A My Projects project saves itself (`saved:"auto"`); export never needs a save. Files go to the export folder the user chose.

## Recreate a reference shot

Read `help {topic:"match"}` once. Then:

- Scene and device: `setScene` (`PlinthV1` enters in a three-quarter view from the left; `plinthMaterials {cube: "Concrete"|"Marble"|"Chrome", wall: "Fluted"|"Acoustic"|"Concrete"}` picks its surfaces), `deviceModel`. A model swap reframes the Plinth's untouched entry view.
- Light: see below; match the side, hardness and colour of the shadows first.
- Camera angle: `cameraView {azimuth, elevation, distance | fit:true, fov}` in the same terms `get` reports (0 front, negative left; elevation positive from above). With `at` it keys the view at that time.
- Movement: two `cameraView {..., at}` keys, or `cameraMove {moves:[{type:"orbit", amount}, {type:"pushIn", amount}], start, duration, easing}`; `turntable` turns the device.
- Compare the contact sheet with the reference; change at most 3 values per `edit`. Stop when device, angle, light side and colour and the motion match, or after 3 calls without a visible gain. Then export.

## Light a scene

- Start from a preset: `lightPreset {name}` with `Default`, `Studio Soft` (large soft lights, soft shadows), `Dramatic Key` (one hard side light), `Dark Rim` (lit from behind) or `Top`. The user's own presets work by name too.
- Then change single lights: `light {index, ...}`, `light {add:true, ...}` or `light {index, remove:true}`. Fields: `azimuth` (0 front, 90 right, 180 behind, 270 left), `elevation`, `distance`, `intensity` (1 is a normal key light; the Plinth's own is 4), `color`, `cone` (5 to 150 degrees; 150 is no cone), `softness` (0 hard to 100 a large soft light with soft shadows), `castShadow`, `target`.
- `lightRig {lights, fill, environmentRotation}` sets everything at once; `fill` is the room's light (0 is only the lights). A scene holds 1 to 5 lights; at most 2 cast shadows.
- `environment {intensity, lightRotation, exposure, shadow:{opacity, softness}}` is the master over all lights. `lightPreset {name:"Default"}` brings the scene's original light back.

## Rules

- One Stappez call at a time; wait for each result.
- Long imports and exports return `{status:"running", operationId}`: call the same tool with only `operationId` to keep waiting.
- Errors are `{code, message, hint}`; follow the hint. `internalError` is a fault inside Stappez: do not retry the same call; tell the user. `liveEdit`: the user is working in the window; wait and try again. `staleRevision`: call `get` before editing again.
- Light, shadow, grade, effects and focus are not keyable by agents; GUI-only settings: `help {topic:"limits"}`. Tell the user what to do in the window instead of guessing an op.
- Report what you built, the frames you checked and the exported file names.
