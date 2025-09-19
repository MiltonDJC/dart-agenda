import 'package:test/test.dart';
import 'package:dart_agenda/try_to_parse.dart';

void main() {
  group('tryToParse', () {
    test('Given a String value, when parsed, then returns true', () {
      final bool canIntBeParsed = tryToParse('1');
      expect(canIntBeParsed, isTrue);
    });
    test(
      'Given a negative number String value, when parsed, then returns true',
      () {
        final bool canIntBeParsed = tryToParse('-1');
        expect(canIntBeParsed, isTrue);
      },
    );
    test("Given a '0' value, when parsed, then returns true", () {
      final bool canIntBeParsed = tryToParse('0');
      expect(canIntBeParsed, isTrue);
    });
    test("Given a decimal value string, when parsed, then returns false", () {
      final bool canIntBeParsed = tryToParse('1.0');
      expect(canIntBeParsed, isFalse);
    });
    test('Given a text value string, when parsed, then returns false', () {
      final bool canIntBeParsed = tryToParse('abc');
      expect(canIntBeParsed, isFalse);
    });
    test('Given a alphanumeric string, when parsed, then returns false', () {
      final bool canIntBeParsed = tryToParse('123abc');
      expect(canIntBeParsed, isFalse);
    });
    test('Given an empty value, when parsed, then returns false', () {
      final bool canIntBeParsed = tryToParse('');
      expect(canIntBeParsed, isFalse);
    });
    test('Given an only spaces value, when parsed, then returns false', () {
      final bool canIntBeParsed = tryToParse('   ');
      expect(canIntBeParsed, isFalse);
    });
  });
}
