import 'package:flutter/material.dart';
import '../app_theme.dart';
import '../widgets/mobile_widgets.dart';

class OTPVerificationPage extends StatelessWidget {
  const OTPVerificationPage({
    super.key,
    required this.onBack,
    required this.onVerify,
    required this.onResend,
  });

  final VoidCallback onBack;
  final VoidCallback onVerify;
  final VoidCallback onResend;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: AppTheme.slate50,
      appBar: AppBar(
        leading: IconButton(
          onPressed: onBack,
          icon: const Icon(Icons.arrow_back_rounded, color: AppTheme.primaryDefault),
        ),
        title: const Text('Aura Health'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 40),
              // Shield Icon in a Card
              const Center(child: _ShieldBadge()),
              const SizedBox(height: 48),
              Text('Verify Identity', style: theme.textTheme.headlineMedium),
              const SizedBox(height: 16),
              const _CodeSentIndicator(),
              const SizedBox(height: 40),
              // OTP Input Fields
              const _OtpInputs(),
              const SizedBox(height: 40),
              CustomGradientButton(
                onPressed: onVerify,
                text: 'Verify OTP',
              ),
              const SizedBox(height: 40),
              const Text(
                "Didn't receive the code?",
                style: TextStyle(color: AppTheme.slate500, fontSize: 16),
              ),
              TextButton(
                onPressed: onResend,
                child: const Text(
                  'Resend Code',
                  style: TextStyle(
                    color: AppTheme.primaryDefault,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
              const Spacer(),
              const _EncryptionFooter(),
            ],
          ),
        ),
      ),
    );
  }
}

class _ShieldBadge extends StatelessWidget {
  const _ShieldBadge();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      height: 100,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: const Center(
        child: Icon(Icons.shield_outlined, size: 48, color: AppTheme.primaryDefault),
      ),
    );
  }
}

class _CodeSentIndicator extends StatelessWidget {
  const _CodeSentIndicator();

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.center,
      text: const TextSpan(
        style: TextStyle(fontSize: 16, color: AppTheme.slate500, height: 1.5),
        children: [
          TextSpan(text: "We've sent a 6-digit verification code\nto "),
          TextSpan(
            text: "+1 ( • • • ) • • • - 4829",
            style: TextStyle(color: AppTheme.primaryDefault, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

class _OtpInputs extends StatelessWidget {
  const _OtpInputs();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(
        6,
        (index) => Container(
          width: 50,
          height: 60,
          decoration: BoxDecoration(
            color: AppTheme.slate200.withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Text(
              index == 0 ? '5' : (index == 1 ? '2' : ''),
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppTheme.slate900,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _EncryptionFooter extends StatelessWidget {
  const _EncryptionFooter();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.lock_outline_rounded,
            size: 16,
            color: AppTheme.slate400.withValues(alpha: 0.5),
          ),
          const SizedBox(width: 8),
          Text(
            'END-TO-END ENCRYPTED',
            style: TextStyle(
              fontSize: 14,
              letterSpacing: 1.2,
              fontWeight: FontWeight.w600,
              color: AppTheme.slate400.withValues(alpha: 0.5),
            ),
          ),
        ],
      ),
    );
  }
}
