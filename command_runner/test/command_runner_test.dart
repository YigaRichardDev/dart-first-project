import 'package:command_runner/command_runner.dart';
import 'package:test/test.dart';

void main() {
  group('CommandRunner tests', () {
    test('can add and run commands', () async {
      final runner = CommandRunner()..addCommand(HelpCommand());
      await runner.run(['help']);
      expect(runner.commands.length, equals(1));
    });
  });
}
