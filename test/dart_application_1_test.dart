import 'package:test/test.dart';
import 'package:dart_application_1/main.dart' as app;

void main() {
  test('Game runs without crashing', () {
    // Just call main to see if it runs (cannot test stdin easily)
    expect(() => app.main(), returnsNormally);
  });
}
