# Stappez plugins

Build device mockups in [Stappez](https://stappez.com) from your AI assistant: pick devices and finishes, put screenshots or videos on screens, animate the camera, check previews and export images or videos. Every edit appears live in the Stappez window and can be undone there.

One plugin, packaged for Codex, Claude Code and Gemini CLI. Each starts the MCP helper that ships inside Stappez.app (`Contents/MacOS/stappez-agent --stdio`) and teaches the assistant the Stappez workflow.

## Requirements

- macOS with Stappez installed. The plugin finds `Stappez.app` in `/Applications`, `~/Applications` or anywhere Spotlight sees it; otherwise set `STAPPEZ_APP=/path/to/Stappez.app`.
- In Stappez: Settings › MCP › **Allow AI clients**, plus the rights you want to grant (export, media). The first connection asks in Stappez.

## Install

**Codex**

```sh
codex plugin marketplace add https://github.com/MauriceIhl/stappez-plugins.git
codex plugin add stappez@stappez
```

**Claude Code**

```text
/plugin marketplace add MauriceIhl/stappez-plugins
/plugin install stappez@stappez
```

**Gemini CLI**

```sh
gemini extensions install https://github.com/MauriceIhl/stappez-plugins
```

## What you get

- **MCP tools** `status`, `get`, `catalog`, `edit`, `preview`, `project`, `export`, `media`, `help`.
- **Skill** `stappez-mockups` (Gemini CLI: `GEMINI.md`): build a project in one call, put media on screens, light the scene, recreate a reference shot and export, with the permission and error rules.

Try: *"Use Stappez to put ~/Desktop/screenshot.png on an iPhone 17 and export a PNG."*

## Layout

| Path | Used by |
| --- | --- |
| `.agents/plugins/marketplace.json`, `plugins/stappez/.codex-plugin/plugin.json`, `plugins/stappez/.codex-mcp.json` | Codex |
| `.claude-plugin/marketplace.json`, `plugins/stappez/.claude-plugin/plugin.json`, `plugins/stappez/.mcp.json` | Claude Code |
| `gemini-extension.json`, `GEMINI.md` | Gemini CLI |
| `plugins/stappez/scripts/stappez-mcp.sh` | all: finds Stappez.app, checks its code signature, runs the helper from its physical path |
| `plugins/stappez/skills/stappez-mockups/` | Codex and Claude Code skill |

Keep the three version numbers equal and bump them with every change.

## Privacy

The plugin only starts the local helper. It talks to Stappez over a local socket owned by your macOS user; nothing is sent elsewhere by the plugin. See the [Stappez privacy policy](https://stappez.com/privacy).

## License

The plugin files in this repository are MIT licensed. Stappez itself is commercial software.
