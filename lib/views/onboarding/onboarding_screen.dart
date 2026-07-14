import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/providers.dart';
import '../../core/widgets/primary_button.dart';
import '../../routes/app_router.dart';
import '../widgets/doodle_ripple_background.dart';

class OnboardingScreen extends ConsumerWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return DoodleRippleBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 32),
                Text(
                  'Build your internship story.',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 12),
                const Text(
                  'Capture wins, bugs, lessons, and the roadmap that turns them into portfolio-ready growth.',
                ),
                const Spacer(),
                PrimaryButton(
                  label: 'Start journaling',
                  icon: Icons.arrow_forward_rounded,
                  onPressed: () async {
                    await ref
                        .read(settingsViewModelProvider.notifier)
                        .completeOnboarding();
                    if (!context.mounted) return;
                    context.goNamed(RouteNames.login);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
