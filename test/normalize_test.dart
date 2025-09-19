import 'package:test/test.dart';
import 'package:dart_agenda/normalize.dart';

void main() {
  group('normalize', () {
    test(
      'Given an unormalized value, when is normalized, then returns a trimed and lower case value ',
      () {
        expect(normalize('Flutter'), 'flutter');
        expect(normalize('   flutter   '), 'flutter');
        expect(normalize('fLuTtEr'), 'flutter');
        expect(normalize('   '), '');
        expect(normalize(''), '');
      },
    );
  });
}
