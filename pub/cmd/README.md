[![cmd](https://img.shields.io/pub/v/cmd.svg?label=cmd&color=blue)](https://pub.dev/packages/cmd)
[![Points](https://img.shields.io/pub/points/cmd)](https://pub.dev/packages/cmd/score)
[![Likes](https://img.shields.io/pub/likes/cmd)](https://pub.dev/packages/cmd/score)
[![Dart MCP](https://img.shields.io/badge/Dart_MCP-ready-0175C2?logo=dart&logoColor=white)](#-ai-agents-dart-and-flutter-mcp-and-skills)
[![Agent Skills](https://img.shields.io/badge/Agent_Skills-included-8A60F0)](#-package-skills)
[![Telegram](https://img.shields.io/badge/Telegram--blue?logo=telegram&logoColor=white)](https://t.me/UsamaSarwar)
[![WhatsApp](https://img.shields.io/badge/WhatsApp--tgreen?logo=whatsapp&logoColor=white)](https://wa.me/923100007773)
[![Contribute Now](https://img.shields.io/badge/Contribute--blue?logo=Github&logoColor=white)](https://github.com/UsamaSarwar/flutter/blob/main/pub/cmd/CONTRIBUTING.md)
[![Donate Now](https://img.shields.io/badge/Donate--blue?logo=buy-me-a-coffee&logoColor=white)](https://www.buymeacoffee.com/UsamaSarwar)

# cmd

**Ready-made Flutter CLI scripts with an interactive dialer, plus one-command setup for the Dart and Flutter MCP server and official agent skills.**

Stop retyping `flutter clean && flutter pub get && flutter build appbundle`. `cmd` copies 16 plain Bash scripts into your project. Run them from a numbered menu, call them directly with a subcommand, or let your AI agent run them for you.

<img align="right" alt="flutter cmd" src="https://raw.githubusercontent.com/UsamaSarwar/flutter/main/pub/cmd/assets/coding.gif" height="auto" width="150"/>

- 🎯 **Interactive dialer**: 11 menus instead of a cheat sheet
- 🔨 **Build and sign**: APK, App Bundle, iOS, web, macOS, Windows and Linux, plus Android and iOS signing
- 🧪 **Test and profile**: unit, widget and integration tests, coverage, startup and size analysis
- ☁️ **Deploy**: Firebase Hosting and Google Cloud Storage CORS
- 🤖 **AI ready**: Dart and Flutter MCP server, official Flutter and Dart skills, and the hot reload rule in one menu
- 📚 **Ships its own agent skills**, so agents know how to use these scripts

## 📦 Installation

```bash
flutter pub add -d cmd
dart run cmd:install
```

The scripts land in a `cmd/` folder at your project root. They come from the version you installed, so they work offline and stay in step with the package. Commit them, read them, edit them.

```bash
├── cmd
│   ├── dialer.sh              # 🎯 Interactive main menu
│   ├── ai.sh                  # 🤖 MCP server, agent skills and rules
│   ├── doctor.sh              # 🏥 Environment checks
│   ├── run.sh                 # 🏃 Run and debug
│   ├── build.sh               # 🔨 Build for every platform
│   ├── clean.sh               # 🧹 Deep cleaning
│   ├── pub.sh                 # 📦 Package management
│   ├── android_signing.sh     # 🔐 Android signing
│   ├── ios_signing.sh         # 🍎 iOS signing
│   ├── testing.sh             # 🧪 Testing and coverage
│   ├── performance.sh         # ⚡ Performance profiling
│   ├── setup.sh               # 🔧 Project setup
│   ├── deploy.sh              # 🚀 Firebase deployment
│   ├── cors_gcs.sh            # ☁️ Google Cloud Storage CORS
│   ├── macos_utils.sh         # 🍎 macOS and Xcode tools
│   └── windows_utils.sh       # 🪟 Windows tools
```

## 🎯 Usage

Open the menu:

```bash
bash cmd/dialer.sh
```

```text
 1. 🏥 Environment & Doctor     - Check Flutter setup and environment
 2. 🏃 Run & Debug              - Run Flutter apps with various options
 3. 🔨 Build & Deploy           - Build apps for different platforms
 4. 📦 Package Management       - Manage dependencies and packages
 5. 🧹 Clean & Maintenance      - Clean project and cache
 6. 🔐 App Signing              - Android and iOS signing tools
 7. 🧪 Testing & Analysis       - Run tests and performance analysis
 8. 🛠️  Platform Utilities       - Platform-specific tools
 9. ⚙️  Setup & Configuration    - Project setup and configuration
10. ☁️  Cloud & Deployment       - Firebase and cloud deployment
11. 🤖 AI Agents                - Dart and Flutter MCP server and skills
```

Or skip the menu and pass a subcommand. This is also how CI and AI agents use `cmd`:

```bash
bash cmd/clean.sh full
bash cmd/build.sh android-bundle
bash cmd/testing.sh coverage
```

| Script | Subcommands |
| :--- | :--- |
| `doctor.sh` | `basic`, `verbose`, `version`, `upgrade`, `channel`, `config` |
| `run.sh` | `debug`, `release`, `profile`, `device`, `web`, `flavor`, `restart` |
| `build.sh` | `android-apk`, `android-bundle`, `ios`, `web`, `macos`, `windows`, `linux`, `all` |
| `clean.sh` | `basic`, `deep`, `ios`, `android`, `pub`, `full`, `reinstall` |
| `pub.sh` | `get`, `upgrade`, `add`, `remove`, `deps`, `dry-run`, `publish`, `validate` |
| `testing.sh` | `unit`, `widget`, `integration`, `all`, `coverage`, `watch`, `report`, `template` |
| `performance.sh` | `profile`, `startup`, `frames`, `size`, `memory`, `report`, `benchmark`, `devices` |
| `android_signing.sh` | `generate`, `configure`, `sign-apk`, `verify`, `build-apk`, `build-bundle`, `keystore-info` |
| `ios_signing.sh` | `list-certs`, `list-profiles`, `show-settings`, `auto-sign`, `manual-sign`, `build`, `export` |
| `deploy.sh` | `init`, `build`, `deploy`, `custom`, `preview`, `history`, `rollback` |
| `cors_gcs.sh` | `auth`, `project`, `cors`, `cors-file`, `view-cors`, `remove-cors`, `list` |
| `setup.sh` | `project`, `environment`, `platform`, `deps`, `ide`, `git` |
| `macos_utils.sh` | `xcode`, `simulators`, `tools`, `system`, `clean`, `certificates` |
| `windows_utils.sh` | `vs`, `tools`, `flutter`, `system`, `env`, `packages`, `network` |
| `ai.sh` | `check`, `mcp`, `skills`, `package-skills`, `update`, `rules`, `plugin-claude`, `plugin-codex`, `plugin-antigravity`, `all` |

## 🤖 AI Agents: Dart and Flutter MCP and Skills

`cmd/ai.sh` follows the official [Get started developing with AI](https://docs.flutter.dev/ai/get-started) guide, so your agent gets live analyzer errors, hot reload, tests and widget inspection from the [Dart and Flutter MCP server](https://github.com/dart-lang/ai/tree/main/pkgs/dart_mcp_server), and step-by-step skills from the Flutter and Dart teams.

```bash
bash cmd/ai.sh          # menu
bash cmd/ai.sh all      # MCP for every client, all skills and the hot reload rule
```

| Option | What it does |
| :--- | :--- |
| `check` | Checks Dart 3.9+ (`dart mcp-server`), Node and npx, agent CLIs, configured clients and installed skills |
| `mcp [client]` | Adds the Dart MCP server for `claude`, `cursor`, `vscode`, `gemini` or `all` |
| `skills` | Installs the official [Flutter skills](https://github.com/flutter/agent-plugins) and [Dart skills](https://github.com/dart-lang/skills) into `.agents/skills` |
| `package-skills` | Installs skills shipped by your dependencies with `dart run skills@ get --all` |
| `update` | Updates every installed skill |
| `rules [target]` | Adds the official hot reload rule for `claude` (CLAUDE.md), `cursor`, `copilot` or `agents` |
| `plugin-claude`, `plugin-codex`, `plugin-antigravity` | Installs the official Dart and Flutter agent plugin |

### MCP config without the menu

```bash
dart run cmd:ai mcp cursor   # or claude, vscode, gemini, all
dart run cmd:ai status
```

`cmd:ai` merges into existing config files and keeps your other servers. It never replaces a `dart` server you already set up, and it leaves invalid JSON untouched. The entry it adds:

| Client | File | Entry |
| :--- | :--- | :--- |
| Claude Code | `.mcp.json` | `mcpServers.dart` |
| Cursor | `.cursor/mcp.json` | `mcpServers.dart` |
| VS Code (GitHub Copilot) | `.vscode/mcp.json` | `servers.dart` |
| Gemini CLI | `.gemini/settings.json` | `mcpServers.dart` |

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

Restart your agent afterwards, then ask it: *"Summarize the Dart and Flutter tools and skills available in this project."*

## 📚 Package Skills

`cmd` ships two [agent skills](https://dart.dev/ai/package-skills) in its `skills/` folder:

| Skill | Teaches your agent to |
| :--- | :--- |
| `cmd-scripts` | Run cmd scripts non-interactively for builds, cleaning, tests, signing and deploys |
| `cmd-ai-setup` | Add the Dart MCP server and install Flutter and Dart skills with cmd |

```bash
dart run skills@ get -p cmd
```

## 🧑🏻‍💻 Usage in VS Code

- Install the [Code Runner](https://marketplace.visualstudio.com/items?itemName=formulahendry.code-runner) extension
- Right-click the script you want and select `Run Code`, or press <kbd>Ctrl</kbd> + <kbd>Alt</kbd> + <kbd>N</kbd>

## 💙 Contribution

Contributions are welcome, from one-line scripts to whole menus like `cmd/build.sh`. Read the [contribution guide](https://github.com/UsamaSarwar/flutter/blob/main/pub/cmd/CONTRIBUTING.md).

<p align="center"> <img src="https://raw.githubusercontent.com/UsamaSarwar/flutter/main/pub/cmd/assets/contribution.svg" alt="cmd contributions" /> </p>

<p align="center">Open Source Contributor from <b>Punjab, Pakistan</b> 🇵🇰 </p>
<div align="center"><br>
<p><a href="https://www.buymeacoffee.com/UsamaSarwar"> <img align="center" src="https://cdn.buymeacoffee.com/buttons/v2/default-yellow.png" height="40" width="168" alt="Buy me a Coffee ☕" /></a></p>
</div>
