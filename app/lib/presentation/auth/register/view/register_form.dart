import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:auth/auth.dart';
import 'package:core/core.dart';
import 'package:generic_app/l10n/app_localizations.dart';
import '../bloc/register_bloc.dart';
import '../bloc/register_event.dart';
import '../bloc/register_state.dart';

class RegisterForm extends StatelessWidget {
  const RegisterForm({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return BlocListener<RegisterBloc, RegisterState>(
      listener: (context, state) {
        if (state.status == RegisterStatus.failure) {
          ErrorDialog.show(
            context,
            message: state.errorMessage ?? 'Registration Failure',
          );
        }
        if (state.status == RegisterStatus.success) {
          final navigationService = context.read<NavigationService>();
          navigationService.pushNamedAndRemoveUntil(
            '/dashboard',
            (route) => false,
          );
        }
      },
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              onChanged: (email) =>
                  context.read<RegisterBloc>().add(RegisterEmailChanged(email)),
              decoration: const InputDecoration(labelText: 'Email'),
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              autocorrect: false,
            ),
            TextField(
              onChanged: (password) => context.read<RegisterBloc>().add(
                RegisterPasswordChanged(password),
              ),
              decoration: InputDecoration(
                labelText: 'Password',
                helperText: l10n.passwordMinimumLength,
              ),
              obscureText: true,
              textInputAction: TextInputAction.done,
              autocorrect: false,
            ),
            BlocBuilder<RegisterBloc, RegisterState>(
              buildWhen: (previous, current) =>
                  previous.passwordValidation != current.passwordValidation ||
                  previous.password != current.password,
              builder: (context, state) {
                if (state.password.isEmpty) return const SizedBox.shrink();

                final strengthLabel = _passwordStrengthLabel(state, l10n);
  
                final strengthColor = _passwordStrengthColor(state);

                final strengthProgress = _passwordStrengthProgress(state);

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.passwordStrengthLabel(strengthLabel)),
                    const SizedBox(height: 8),
                    LinearProgressIndicator(
                      value: strengthProgress,
                      color: strengthColor,
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 16),
            BlocBuilder<RegisterBloc, RegisterState>(
              builder: (context, state) {
                return state.status == RegisterStatus.loading
                    ? const CircularProgressIndicator()
                    : ElevatedButton(
                        onPressed:
                            state.email.isEmpty ||
                                !state.passwordValidation.isValid
                            ? null
                            : () => context.read<RegisterBloc>().add(
                                RegisterSubmitted(),
                              ),
                        child: Text(l10n.registerButton),
                      );
              },
            ),
            TextButton(
              onPressed: () => context.read<RegisterBloc>().add(
                RegisterWithGoogleSubmitted(),
              ),
              child: Text(l10n.registerWithGoogle),
            ),
          ],
        ),
      ),
    );
  }
}

String _passwordStrengthLabel(RegisterState state, AppLocalizations l10n) {
  return switch (state.passwordValidation.strength) {
    PasswordStrength.weak => l10n.passwordStrengthWeak,
    PasswordStrength.fair => l10n.passwordStrengthFair,
    PasswordStrength.strong => l10n.passwordStrengthStrong,
  };
}

double _passwordStrengthProgress(RegisterState state) {
  return switch (state.passwordValidation.strength) {
    PasswordStrength.weak => 1 / 3,
    PasswordStrength.fair => 2 / 3,
    PasswordStrength.strong => 1.0,
  };
}

MaterialColor _passwordStrengthColor(RegisterState state) {
  return switch (state.passwordValidation.strength) {
    PasswordStrength.weak => Colors.red,
    PasswordStrength.fair => Colors.orange,
    PasswordStrength.strong => Colors.green,
  };
}