// ignore_for_file: avoid_print

import 'dart:convert';
import 'dart:io';
import 'dart:isolate';

part 'scripts.dart';

const _source =
    'https://raw.githubusercontent.com/UsamaSarwar/flutter/main/pub/cmd/cmd';

/// `dart run cmd:install` copies the cmd scripts into `./cmd`.
///
/// Scripts come from this package version, so they match what you depend on.
/// If the bundled copy can't be found, they are downloaded from GitHub.
Future<void> main() async {
  final bundled = await _bundledDir();
  final client = HttpClient();
  try {
    for (final script in scripts) {
      final String body;
      final source = bundled == null ? null : File('${bundled.path}/$script');
      if (source != null && source.existsSync()) {
        body = source.readAsStringSync();
      } else {
        final response =
            await (await client.getUrl(Uri.parse('$_source/$script'))).close();
        if (response.statusCode != 200) {
          throw HttpException(
              'Could not download $script (HTTP ${response.statusCode})');
        }
        body = await response.transform(utf8.decoder).join();
      }
      final target = File('cmd/$script')..createSync(recursive: true);
      target.writeAsStringSync(body, flush: true);
      if (!Platform.isWindows) await Process.run('chmod', ['+x', target.path]);
      print(
          '🚀 \x1B[36m$script has been installed at \x1B[37m${Directory.current.path}/\x1B[36mcmd/$script\x1B[0m');
    }
    print('''\n
📁 \x1B[33mcmd has been installed at \x1B[37m${Directory.current.path}/\x1B[33mcmd\x1B[0m\n
✅ \x1B[32mcmd installed successfully!\x1B[0m
▶️  Open the menu:      \x1B[37mbash cmd/dialer.sh\x1B[0m
🤖 Set up AI agents:   \x1B[37mbash cmd/ai.sh\x1B[0m
''');
  } catch (exception) {
    print('⚠️  \x1B[31m$exception\x1B[0m');
    exitCode = 1;
  } finally {
    client.close();
  }
}

/// The `cmd/` folder shipped inside this package, if it can be located.
Future<Directory?> _bundledDir() async {
  final lib =
      await Isolate.resolvePackageUri(Uri.parse('package:cmd/cmd.dart'));
  if (lib == null || lib.scheme != 'file') return null;
  final dir = Directory.fromUri(lib.resolve('../cmd/'));
  return dir.existsSync() ? dir : null;
}
