import 'package:equatable/equatable.dart';
import 'package:auth/auth.dart';

enum RegisterStatus { initial, loading, success, failure }

class RegisterState extends Equatable {
  final String email;
  final String password;
  final PasswordValidationResult passwordValidation;
  final RegisterStatus status;
  final String? errorMessage;

  const RegisterState({
    this.email = '',
    this.password = '',
    this.passwordValidation = const PasswordValidationResult(
      isValid: false,
      strength: PasswordStrength.weak,
    ),
    this.status = RegisterStatus.initial,
    this.errorMessage,
  });

  RegisterState copyWith({
    String? email,
    String? password,
    PasswordValidationResult? passwordValidation,
    RegisterStatus? status,
    String? errorMessage,
  }) {
    return RegisterState(
      email: email ?? this.email,
      password: password ?? this.password,
      passwordValidation: passwordValidation ?? this.passwordValidation,
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    email,
    password,
    passwordValidation,
    status,
    errorMessage,
  ];
}
