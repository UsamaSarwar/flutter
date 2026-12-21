import 'dart:convert';
import 'dart:io';

/// An AI client that reads a project-level MCP configuration file.
class McpClient {
  /// Creates a client description.
  const McpClient(this.id, this.name, this.path, this.serversKey);

  /// Short id used on the command line, such as `cursor`.
  final String id;

  /// Display name, such as `Cursor`.
  final String name;

  /// Config file path, relative to the project root.
  final String path;

  /// Top-level key that holds the server map (`mcpServers` or `servers`).
  final String serversKey;
}

/// Clients that `dart run cmd:ai mcp` can configure.
const mcpClients = [
  McpClient('claude', 'Claude Code', '.mcp.json', 'mcpServers'),
  McpClient('cursor', 'Cursor', '.cursor/mcp.json', 'mcpServers'),
  McpClient(
      'vscode', 'VS Code (GitHub Copilot)', '.vscode/mcp.json', 'servers'),
  McpClient('gemini', 'Gemini CLI', '.gemini/settings.json', 'mcpServers'),
];

/// Name the Dart and Flutter MCP server is registered under.
const dartServerName = 'dart';

/// The server entry recommended by the Dart and Flutter docs.
const dartServer = {
  'command': 'dart',
  'args': ['mcp-server'],
};

/// Result of [addDartServer].
enum McpResult {
  /// The file did not exist and was created.
  created,

  /// The server was added to an existing file.
  added,

  /// A `dart` server was already configured, nothing changed.
  unchanged,
}

/// Adds the Dart MCP server to [config] under [serversKey].
///
/// Returns `true` when [config] changed. Other servers and settings are kept.
bool mergeDartServer(Map<String, dynamic> config, String serversKey) {
  final servers = config[serversKey];
  if (servers is Map && servers.containsKey(dartServerName)) return false;
  final map =
      servers is Map ? Map<String, dynamic>.from(servers) : <String, dynamic>{};
  map[dartServerName] = dartServer;
  config[serversKey] = map;
  return true;
}

/// Writes the Dart MCP server into [client]'s config file under [root].
///
/// Throws [FormatException] if the existing file is not a JSON object, and
/// leaves the file untouched in that case.
McpResult addDartServer(McpClient client, Directory root) {
  final file = File('${root.path}/${client.path}');
  final exists = file.existsSync();
  final Map<String, dynamic> config;
  if (exists) {
    final text = file.readAsStringSync().trim();
    final decoded = text.isEmpty ? <String, dynamic>{} : jsonDecode(text);
    if (decoded is! Map<String, dynamic>) {
      throw FormatException('${client.path} is not a JSON object');
    }
    config = decoded;
  } else {
    config = <String, dynamic>{};
  }
  if (!mergeDartServer(config, client.serversKey)) return McpResult.unchanged;
  file.parent.createSync(recursive: true);
  file.writeAsStringSync(
      '${const JsonEncoder.withIndent('  ').convert(config)}\n');
  return exists ? McpResult.added : McpResult.created;
}
