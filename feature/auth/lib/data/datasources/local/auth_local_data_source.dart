import 'package:core/core.dart';
import 'package:auth/auth.dart';
import '../../models/remote/auth_response.dart';

abstract class AuthLocalDataSource {
  Future<AuthResponse> registerWithEmailAndPassword({
    required String email,
    required String password,
  });

  Future<AuthResponse> loginWithEmailAndPassword({
    required String email,
    required String password,
  });
}

@Injectable(as: AuthLocalDataSource)
class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  AuthLocalDataSourceImpl();

  @override
  Future<AuthResponse> registerWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 2));

    if (email == 'test1@example.com') {
      return AuthResponse(
        id: 'mock_id_${DateTime.now().millisecondsSinceEpoch}',
        email: email,
        displayName: email.split('@').first,
      );
    } else if (email == 'test2@example.com') {
      throw WeakPasswordFailure(
        "Password is too weak. Please choose a stronger password.",
      );
    } else {
      throw EmailAlreadyInUseFailure(
        "Email is already in use. Please use a different email.",
      );
    }
  }

  @override
  Future<AuthResponse> loginWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 2));

    if (!PasswordValidator.validate(password).isValid) {
      throw const PasswordTooShortFailure();
    }

    if (email == 'test@example.com') {
      return AuthResponse(
        id: '1',
        email: 'test@example.com',
        displayName: 'Jane',
      );
    } else if (email == 'test0@example.com') {
      throw InvalidEmailAndPasswordFailure();
    } else {
      throw UserNotFoundFailure(
        "User does not exist. Please check your email and password.",
      );
    }
  }
}
