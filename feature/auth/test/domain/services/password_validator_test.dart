import 'package:auth/auth.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('PasswordValidator', () {
    test(
      'requires at least six characters without requiring character types',
      () {
        expect(PasswordValidator.validate('abc12').isValid, isFalse);
        expect(PasswordValidator.validate('abcdef').isValid, isTrue);
        expect(PasswordValidator.validate('🙂🙂🙂🙂🙂').isValid, isFalse);
        expect(PasswordValidator.validate('🙂🙂🙂🙂🙂🙂').isValid, isTrue);
      },
    );

    test(
      'classifies weak passwords by length or limited character variety',
      () {
        expect(
          PasswordValidator.validate('abcdef').strength,
          PasswordStrength.weak,
        );
        expect(
          PasswordValidator.validate('abcd12').strength,
          PasswordStrength.weak,
        );
      },
    );

    test('classifies fair passwords using length and character variety', () {
      expect(
        PasswordValidator.validate('abcdef12').strength,
        PasswordStrength.fair,
      );
    });

    test(
      'classifies long passwords with all character categories as strong',
      () {
        expect(
          PasswordValidator.validate('abcdef12345!').strength,
          PasswordStrength.strong,
        );
      },
    );
  });
}
