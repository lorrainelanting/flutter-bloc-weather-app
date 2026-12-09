enum PasswordStrength { weak, fair, strong }

class PasswordValidationResult {
  const PasswordValidationResult({
    required this.isValid,
    required this.strength,
  });

  final bool isValid;
  final PasswordStrength strength;

  @override
  bool operator ==(Object other) =>
      other is PasswordValidationResult &&
      isValid == other.isValid &&
      strength == other.strength;

  @override
  int get hashCode => Object.hash(isValid, strength);
}

class PasswordValidator {
  const PasswordValidator._();

  static const int minimumLength = 6;
  static const int fairLength = 8;
  static const int strongLength = 12;

  static final RegExp _letterPattern = RegExp(r'[A-Za-z]');
  static final RegExp _digitPattern = RegExp(r'[0-9]');
  static final RegExp _symbolPattern = RegExp(r'[^A-Za-z0-9\s]');

  static PasswordValidationResult validate(String password) {
    final length = password.runes.length;
    final categoryCount = [
      _letterPattern.hasMatch(password),
      _digitPattern.hasMatch(password),
      _symbolPattern.hasMatch(password),
    ].where((hasCategory) => hasCategory).length;

    final strength = length < fairLength || categoryCount < 2
        ? PasswordStrength.weak
        : length >= strongLength && categoryCount == 3
        ? PasswordStrength.strong
        : PasswordStrength.fair;

    return PasswordValidationResult(
      isValid: length >= minimumLength,
      strength: strength,
    );
  }
}
