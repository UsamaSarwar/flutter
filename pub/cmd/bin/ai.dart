// ignore_for_file: avoid_print

import 'dart:io';

import 'package:cmd/cmd.dart';

const _cyan = '\x1B[36m',
    _green = '\x1B[32m',
    _yellow = '\x1B[33m',
    _red = '\x1B[31m',
    _reset = '\x1B[0m';

/// `dart run cmd:ai` sets up AI coding agents for a Dart or Flutter project.
void main(List<String> args) {
  final command = args.isEmpty ? 'help' : args.first;
  switch (command) {
    case 'mcp':
      exitCode = _mcp(args.length > 1 ? args[1] : 'all');
    case 'status':
      _status();
    default:
      _help();
  }
}

int _mcp(String id) {
  final clients =
      id == 'all' ? mcpClients : mcpClients.where((c) => c.id == id).toList();
  if (clients.isEmpty) {
    print(
        '${_red}Unknown client "$id".$_reset Use one of: ${mcpClients.map((c) => c.id).join(', ')}, all');
    return 64;
  }
  var failed = false;
  for (final client in clients) {
    try {
      final result = addDartServer(client, Directory.current);
      final note = switch (result) {
        McpResult.created => 'created',
        McpResult.added => 'added to existing file',
        McpResult.unchanged => 'already configured',
      };
      print('$_green✅ ${client.name}$_reset: ${client.path} ($note)');
    } on FormatException catch (e) {
      failed = true;
      print(
          '$_red❌ ${client.name}$_reset: ${e.message}. Fix the file and run again.');
    }
  }
  print(
      '\n${_cyan}Restart your editor or agent so it picks up the Dart and Flutter MCP server.$_reset');
  return failed ? 1 : 0;
}

void _status() {
  print('${_cyan}Dart and Flutter MCP server$_reset');
  for (final client in mcpClients) {
    final file = File(client.path);
    final on =
        file.existsSync() && file.readAsStringSync().contains('mcp-server');
    print(
        '  ${on ? '$_green✔' : '$_yellow○'}$_reset ${client.name.padRight(26)} ${client.path}');
  }
  print('\n${_cyan}Agent skills in .agents/skills$_reset');
  final dir = Directory('.agents/skills');
  final skills = dir.existsSync()
      ? (dir
          .listSync()
          .whereType<Directory>()
          .map((d) => d.uri.pathSegments.reversed.skip(1).first)
          .toList()
        ..sort())
      : <String>[];
  if (skills.isEmpty) {
    print('  $_yellow○$_reset none yet. Run: bash cmd/ai.sh skills');
  } else {
    for (final s in skills) {
      print('  $_green✔$_reset $s');
    }
  }
}

void _help() {
  print('''
${_cyan}cmd ai$_reset: set up AI agents for this Dart or Flutter project

  dart run cmd:ai mcp [client]   Add the Dart and Flutter MCP server
                                 client: ${mcpClients.map((c) => c.id).join(', ')}, all (default)
  dart run cmd:ai status         Show configured MCP clients and installed skills

For skills, rules and agent plugins, use the menu: ${_yellow}bash cmd/ai.sh$_reset
''');
}
