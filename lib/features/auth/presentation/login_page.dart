// lib/features/auth/presentation/login_page.dart
import 'package:app_clean_arch/app/di/locator.dart';
import 'package:app_clean_arch/features/auth/presentation/viewmodel/bloc/login_bloc.dart';
import 'package:app_clean_arch/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class LoginPage extends StatelessWidget {
  const LoginPage({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => di<LoginBloc>(),
      child: const _LoginView(),
    );
  }
}

class _LoginView extends StatefulWidget {
  const _LoginView();

  @override
  State<_LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<_LoginView> {
  final _email = TextEditingController(text: "john@mail.com");
  final _pwd = TextEditingController(text: "changeme");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context).login)),
      body: BlocConsumer<LoginBloc, LoginState>(
        listenWhen: (prev, curr) => prev.status != curr.status,
        listener: (ctx, state) {
          if (state.status == LoginStatus.success) {
            ScaffoldMessenger.of(ctx).showSnackBar(
              SnackBar(content: Text("Login Success: ${state.user!.access_token}")),
            );
            ctx.go('/home');
          }
          if (state.status == LoginStatus.failure) {
            ScaffoldMessenger.of(ctx).showSnackBar(
              SnackBar(content: Text(state.error ?? "Login failed")),
            );
          }
        },
        builder: (ctx, state) {
          final isLoading = state.status == LoginStatus.loading;
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                TextField(controller: _email, decoration: const InputDecoration(labelText: 'Email')),
                TextField(controller: _pwd, decoration: const InputDecoration(labelText: 'Password'), obscureText: true),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: isLoading
                      ? null
                      : () => ctx.read<LoginBloc>().add(LoginSubmitted(_email.text, _pwd.text)),
                  child: Text(isLoading ? "Loading…" : "Login"),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}