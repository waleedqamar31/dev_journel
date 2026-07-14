import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../core/states/ui_states.dart';
import '../../routes/app_router.dart';
import '../../user/models/user_model.dart';
import '../viewmodels/auth_viewmodel.dart';
import 'auth_widgets.dart';
import 'doodle_ripple_background.dart';
import 'glass_text_field.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _login(AuthViewmodel viewModel) {
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    if (!email.contains('@') || password.length < 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter a valid email and 6+ character password.')),
      );
      return;
    }
    viewModel.login(email, password);
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<AuthViewmodel>(
      builder: (context, viewModel, _) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          final state = viewModel.state;
          if (state is Success<UserModel?>) {
            viewModel.clearState();
            context.goNamed(RouteNames.profile);
          } else if (state is Error<UserModel?>) {
            viewModel.clearState();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        });
        final isLoading = viewModel.state is Loading<UserModel?>;

        return Scaffold(
          backgroundColor: Colors.transparent,
          body: DoodleRippleBackground(
            child: SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 40),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 420),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const AuthHeader(
                          title: 'Welcome back',
                          subtitle: 'Sign in to view your developer profile',
                        ),
                        const SizedBox(height: 36),
                        GlassCard(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              GlassTextField(
                                label: 'Email',
                                icon: Icons.mail_outline,
                                controller: _emailController,
                                keyboardType: TextInputType.emailAddress,
                                textInputAction: TextInputAction.next,
                              ),
                              const SizedBox(height: 16),
                              GlassTextField(
                                label: 'Password',
                                icon: Icons.lock_outline,
                                controller: _passwordController,
                                obscureText: true,
                                textInputAction: TextInputAction.done,
                              ),
                              const SizedBox(height: 24),
                              PrimaryButton(
                                label: isLoading ? 'Logging in...' : 'Log in',
                                onPressed: isLoading ? () {} : () => _login(viewModel),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 28),
                        SwitchAuthPrompt(
                          question: "Don't have an account?",
                          actionLabel: 'Sign up',
                          onTap: () => context.goNamed(RouteNames.signup),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
