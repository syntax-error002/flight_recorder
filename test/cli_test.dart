import 'dart:io';
import 'package:flutter_test/flutter_test.dart';

Future<ProcessResult> runCli(List<String> args) => Process.run(
      'dart',
      ['run', 'bin/synthesize.dart', ...args],
      runInShell: true,
    );

void main() {
  const timeout = Timeout(Duration(minutes: 2));

  test('--help exits 0 and shows usage', () async {
    final result = await runCli(['--help']);
    expect(result.exitCode, 0);
    expect(result.stdout, contains('--input'));
  }, timeout: timeout);

  test('--version and -v print the pubspec version', () async {
    final version = RegExp(r'^version:\s*(\S+)', multiLine: true)
        .firstMatch(File('pubspec.yaml').readAsStringSync())!
        .group(1)!;

    for (final flag in ['--version', '-v']) {
      final result = await runCli([flag]);
      expect(result.exitCode, 0);
      expect(result.stdout, contains(version));
    }
  }, timeout: timeout);

  test('missing input file exits 1', () async {
    final result = await runCli(['-i', 'does_not_exist.flightlog']);
    expect(result.exitCode, 1);
    expect(result.stderr, contains('Input file does not exist'));
  }, timeout: timeout);

  test('encrypted file without --key exits 1', () async {
    final dir = Directory.systemTemp.createTempSync('cli_test');
    addTearDown(() => dir.deleteSync(recursive: true));
    final file = File('${dir.path}/locked.eflightlog')
      ..writeAsBytesSync([...'EFLIGHT'.codeUnits, 1]);

    final result = await runCli(['-i', file.path]);
    expect(result.exitCode, 1);
    expect(result.stderr, contains('--key'));
  }, timeout: timeout);
}
