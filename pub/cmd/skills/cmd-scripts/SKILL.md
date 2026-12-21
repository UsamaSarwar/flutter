---
name: cmd-scripts
description: >-
  Run the cmd package's Flutter scripts (doctor, run, build, clean, pub,
  testing, performance, app signing, deploy) non-interactively from a
  project's cmd/ folder. Use when a Flutter project depends on package:cmd
  and the user asks to build, clean, test, sign or deploy the app.
---

# Run cmd Scripts

## Guidelines

* Run scripts from the project root, where `pubspec.yaml` is: `bash cmd/<script>.sh <subcommand>`.
* If `cmd/` is missing, install the scripts first with `dart run cmd:install`.
* Always pass a subcommand. Without one, scripts open an interactive menu that an agent can't answer.
* Some subcommands still ask questions (package names, keystore passwords, bucket names). Prefer the plain `flutter` command for those, or ask the user.
* Never pass signing passwords on the command line or write them to files.
* `bash cmd/dialer.sh` is the interactive menu for humans. Don't run it from an agent.

## Subcommands

| Script | Subcommands |
| :--- | :--- |
| `doctor.sh` | `basic`, `verbose`, `version`, `upgrade`, `channel`, `config` |
| `run.sh` | `debug`, `release`, `profile`, `device`, `web`, `flavor`, `restart` |
| `build.sh` | `android-apk`, `android-bundle`, `ios`, `web`, `macos`, `windows`, `linux`, `all` |
| `clean.sh` | `basic`, `deep`, `ios`, `android`, `pub`, `full`, `reinstall` |
| `pub.sh` | `get`, `upgrade`, `deps`, `dry-run`, `validate`, `global-list` |
| `testing.sh` | `unit`, `widget`, `integration`, `all`, `coverage`, `report` |
| `performance.sh` | `size`, `startup`, `profile`, `report`, `devices` |
| `android_signing.sh` | `keystore-info`, `verify`, `build-apk`, `build-bundle` |
| `ios_signing.sh` | `list-certs`, `list-profiles`, `show-settings`, `build`, `export` |
| `deploy.sh` | `build`, `deploy`, `preview`, `history` |
| `macos_utils.sh` | `xcode`, `simulators`, `system`, `clean` |
| `windows_utils.sh` | `vs`, `flutter`, `system` |
| `ai.sh` | `check`, `mcp`, `skills`, `package-skills`, `update`, `rules`, `all` |

## Examples

### Clean and rebuild an Android release

```bash
bash cmd/clean.sh full
bash cmd/pub.sh get
bash cmd/build.sh android-bundle
```

### Run all tests with coverage

```bash
bash cmd/testing.sh coverage
```
