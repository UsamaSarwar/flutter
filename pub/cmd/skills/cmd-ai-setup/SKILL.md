---
name: cmd-ai-setup
description: >-
  Set up the Dart and Flutter MCP server, official Dart and Flutter agent
  skills and the hot reload rule with package:cmd. Use when the user asks to
  make a Dart or Flutter project ready for AI coding agents, add the Dart MCP
  server, or install Flutter or Dart skills.
---

# Set Up AI Agents With cmd

## Guidelines

* Add the MCP server with `dart run cmd:ai mcp <client>`. Clients: `claude`, `cursor`, `vscode`, `gemini`, or `all`.
* The command merges into existing config files and keeps other servers. It never overwrites an existing `dart` server.
* The MCP server needs Dart 3.9 or later. Check with `bash cmd/ai.sh check` before configuring.
* Install official skills with `bash cmd/ai.sh skills`. It runs `npx skills add` for `flutter/agent-plugins` and `dart-lang/skills` into `.agents/skills`, so Node.js must be installed.
* Install skills shipped by dependencies with `bash cmd/ai.sh package-skills` (`dart run skills@ get --all`).
* Add the hot reload rule with `bash cmd/ai.sh rules <target>`. Targets: `claude`, `cursor`, `copilot`, `agents`.
* After setup, tell the user to restart their agent so it loads the MCP server.

## Examples

### Configure Cursor and install every skill

```bash
dart run cmd:ai mcp cursor
bash cmd/ai.sh skills
bash cmd/ai.sh package-skills
```

### Check what is already set up

```bash
dart run cmd:ai status
```

### Resulting MCP entry

```json
{
  "mcpServers": {
    "dart": {
      "command": "dart",
      "args": ["mcp-server"]
    }
  }
}
```
