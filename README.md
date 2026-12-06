# Stappez plugin for Codex

A Codex plugin marketplace with one plugin, `stappez`: the Stappez MCP server (the `stappez-agent` helper inside Stappez.app) plus the `stappez-mockups` skill.

## Install

Requires Stappez installed (`/Applications`, `~/Applications`, anywhere Spotlight finds it, or `STAPPEZ_APP=/path/to/Stappez.app`).

```sh
codex plugin marketplace add <this folder or its Git URL>
codex plugin add stappez@stappez
```

Then turn on Stappez › Settings › MCP › Allow AI clients and the rights you want to grant (the first connection asks in Stappez anyway).

## Layout

- `.agents/plugins/marketplace.json`: the marketplace (one local plugin).
- `plugins/stappez/.codex-plugin/plugin.json`: manifest and listing.
- `plugins/stappez/.mcp.json` and `scripts/stappez-mcp.sh`: finds Stappez.app, checks its code signature and runs `Contents/MacOS/stappez-agent --stdio` from its physical path (the connection rendezvous depends on it).
- `plugins/stappez/skills/stappez-mockups/`: the workflow skill, kept in line with the MCP `help` texts (`app/src-tauri/src/agent_service/help.rs`).

Bump `version` in `plugin.json` with every change. Publishing this folder (public Git repository or listing) is a user decision.
