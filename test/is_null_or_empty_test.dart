import 'package:test/test.dart';
import 'package:dart_agenda/is_null_or_empty.dart';

void main() {
  group('isNullOrEmpty', () {
    test(
      'Given the isNullOrEmpty function, when it receives a null value, then returns true',
      () {
        expect(isNullOrEmpty(null), isTrue);
      },
    );
    test(
      'Given the isNullOrEmpty function, when it receives an empty value, then returns true',
      () {
        expect(isNullOrEmpty(""), isTrue);
      },
    );
    test(
      'Given the isNullOrEmpty function, when it receives a value that is a space, then returns true',
      () {
        expect(isNullOrEmpty("   "), isTrue);
      },
    );
    test(
      'Given the isNullOrEmpty function, when it receives a valid value, then returns false',
      () {
        expect(isNullOrEmpty("text"), isFalse);
      },
    );
  });
}
