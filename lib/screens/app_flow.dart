import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/providers/app_providers.dart';
import '../widgets/app_shell.dart';
import 'login_page.dart';
import 'onboarding_page.dart';
import 'otp_verification_page.dart';

class AppFlow extends ConsumerWidget {
  const AppFlow({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authStage = ref.watch(appFlowProvider);
    final flowNotifier = ref.read(appFlowProvider.notifier);

    if (authStage == AuthStage.authenticated) {
      return const AppShell();
    }

    if (authStage == AuthStage.otp) {
      return OTPVerificationPage(
        onBack: () => flowNotifier.backToLogin(),
        onVerify: () => flowNotifier.login(),
        onResend: () {
          // Implement resend logic
        },
      );
    }

    if (authStage == AuthStage.login) {
      return LoginPage(
        onBack: () => flowNotifier.backToOnboarding(),
        onSendOTP: () => flowNotifier.showOTP(),
      );
    }

    return OnboardingPage(
      onGetStarted: () => flowNotifier.showLogin(),
    );
  }
}
