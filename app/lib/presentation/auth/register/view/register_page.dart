import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:generic_app/l10n/app_localizations.dart';
import 'package:generic_app/injection/injection.dart';
import '../bloc/register_bloc.dart';
import 'register_form.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.registerTitle)),
      body: BlocProvider(
        create: (context) => getIt<RegisterBloc>(),
        child: const RegisterForm(),
      ),
    );
  }
}

