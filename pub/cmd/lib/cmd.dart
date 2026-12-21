// ignore_for_file: avoid_print

/// Flutter command line scripts, plus Dart and Flutter MCP and agent skill setup.
///
/// Run `dart run cmd:install` to copy the scripts into `cmd/`, and
/// `dart run cmd:ai` to set up AI agents.
library;

import 'dart:io';

export 'src/mcp_config.dart';

/// Prints how to install the cmd scripts.
class CMD {
  /// Prints how to install the cmd scripts.
  CMD() {
    print('''\x1B[33mRun "dart run cmd:install" to install Flutter Commands.
📁 cmd will be installed at \x1B[37m${Directory.current.path}/cmd/\x1B[0m
🤖 Run "dart run cmd:ai" to set up the Dart and Flutter MCP server and agent skills.
''');
  }
}
