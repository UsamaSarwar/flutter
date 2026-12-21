import 'dart:convert';
import 'dart:io';

import 'package:cmd/cmd.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('mergeDartServer', () {
    test('adds the server to an empty config', () {
      final config = <String, dynamic>{};
      expect(mergeDartServer(config, 'mcpServers'), isTrue);
      expect(config['mcpServers'][dartServerName], dartServer);
    });

    test('keeps other servers and settings', () {
      final config = <String, dynamic>{
        'theme': 'dark',
        'servers': {
          'github': {'command': 'gh'}
        },
      };
      expect(mergeDartServer(config, 'servers'), isTrue);
      expect(config['theme'], 'dark');
      expect((config['servers'] as Map).keys,
          containsAll(['github', dartServerName]));
    });

    test('leaves an existing dart server alone', () {
      final config = <String, dynamic>{
        'mcpServers': {
          'dart': {
            'command': 'fvm',
            'args': ['dart', 'mcp-server']
          }
        },
      };
      expect(mergeDartServer(config, 'mcpServers'), isFalse);
      expect(config['mcpServers']['dart']['command'], 'fvm');
    });
  });

  group('addDartServer', () {
    late Directory root;
    setUp(() => root = Directory.systemTemp.createTempSync('cmd_ai_'));
    tearDown(() => root.deleteSync(recursive: true));

    test('creates the config file and is idempotent', () {
      final cursor = mcpClients.firstWhere((c) => c.id == 'cursor');
      expect(addDartServer(cursor, root), McpResult.created);
      expect(addDartServer(cursor, root), McpResult.unchanged);
      final json =
          jsonDecode(File('${root.path}/.cursor/mcp.json').readAsStringSync());
      expect(json['mcpServers']['dart']['args'], ['mcp-server']);
    });

    test('refuses a file that is not a JSON object', () {
      final vscode = mcpClients.firstWhere((c) => c.id == 'vscode');
      File('${root.path}/.vscode/mcp.json')
        ..createSync(recursive: true)
        ..writeAsStringSync('[]');
      expect(() => addDartServer(vscode, root), throwsFormatException);
      expect(File('${root.path}/.vscode/mcp.json').readAsStringSync(), '[]');
    });
  });
}
