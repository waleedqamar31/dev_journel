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

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _signup(AuthViewmodel viewModel) {
    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    if (name.isEmpty || !email.contains('@') || password.length < 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Enter your name, a valid email, and a 6+ character password.')),
      );
      return;
    }
    viewModel.register(name, email, password);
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
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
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
                          title: 'Create account',
                          subtitle: 'Your details are saved securely to Firestore',
                        ),
                        const SizedBox(height: 36),
                        GlassCard(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              GlassTextField(label: 'Name', icon: Icons.person_outline, controller: _nameController, textInputAction: TextInputAction.next),
                              const SizedBox(height: 16),
                              GlassTextField(label: 'Email', icon: Icons.mail_outline, controller: _emailController, keyboardType: TextInputType.emailAddress, textInputAction: TextInputAction.next),
                              const SizedBox(height: 16),
                              GlassTextField(label: 'Password', icon: Icons.lock_outline, controller: _passwordController, obscureText: true, textInputAction: TextInputAction.done),
                              const SizedBox(height: 24),
                              PrimaryButton(
                                label: isLoading ? 'Creating account...' : 'Sign up',
                                onPressed: isLoading ? () {} : () => _signup(viewModel),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 28),
                        SwitchAuthPrompt(
                          question: 'Already have an account?',
                          actionLabel: 'Log in',
                          onTap: () => context.goNamed(RouteNames.login),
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
