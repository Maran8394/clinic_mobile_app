import 'package:flutter/material.dart';
import '../app_theme.dart';
import '../widgets/mobile_widgets.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key, required this.onBack, required this.onSendOTP});

  final VoidCallback onBack;
  final VoidCallback onSendOTP;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: AppTheme.slate50,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: AppTheme.primaryDefault,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Icon(Icons.add_box_rounded, color: Colors.white, size: 20),
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        'Clinical Sanctuary',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.primary700,
                        ),
                      ),
                    ],
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.help_outline_rounded, color: AppTheme.slate400),
                  ),
                ],
              ),
              const SizedBox(height: 25),
              // Welcome Title
              Text('Welcome\nback', style: theme.textTheme.displayLarge?.copyWith(height: 1.1)),
              const SizedBox(height: 20),
              // Description with blue line
              IntrinsicHeight(
                child: Row(
                  children: [
                    Container(
                      width: 4,
                      decoration: BoxDecoration(
                        color: AppTheme.primaryDefault,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        'Enter your mobile number to securely access your clinical dashboard.',
                        style: theme.textTheme.bodyLarge?.copyWith(
                          color: AppTheme.slate500,
                          height: 1.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),
              // Phone Input Label
              const Text(
                'PHONE NUMBER',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.slate500,
                  letterSpacing: 0.5,
                ),
              ),
              const SizedBox(height: 12),
              // Phone Input Field
              Container(
                decoration: BoxDecoration(
                  color: AppTheme.slate200.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(12),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),

                      child: IntrinsicHeight(
                        child: Row(
                          children: [
                            const SizedBox(width: 8),
                            const Text(
                              '+60',
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                            ),

                            const SizedBox(width: 4),
                            VerticalDivider(
                              color: AppTheme.primaryDefault,
                              thickness: 1.2,
                              width: 16,
                              indent: 1,
                              endIndent: 1,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: CustomTextField(
                        hintText: '000 000 0000',
                        keyboardType: TextInputType.phone,
                        textStyle: const TextStyle(
                          fontSize: 18,
                          color: AppTheme.slate900,
                          letterSpacing: 1.2,
                          fontWeight: FontWeight.w600,
                        ),
                        hintStyle: const TextStyle(
                          fontSize: 18,
                          color: AppTheme.slate400,
                          letterSpacing: 1.2,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              // Send OTP Button
              CustomGradientButton(onPressed: onSendOTP, text: 'Send OTP'),
              const SizedBox(height: 20),
              // Info Cards
              const Row(
                children: [
                  Expanded(
                    child: _InfoCard(
                      icon: Icons.verified_user_rounded,
                      title: 'HIPAA Compliant\nData Storage',
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: _InfoCard(icon: Icons.lock_rounded, title: 'End-to-End\nEncryption'),
                  ),
                ],
              ),
              const SizedBox(height: 48),
              // Footer Links
              const Center(child: _FooterLinks()),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.icon, required this.title});

  final IconData icon;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppTheme.slate100.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppTheme.primary700),
          const SizedBox(height: 16),
          Text(
            title,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: Color(0xFF475569),
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}

class _FooterLinks extends StatelessWidget {
  const _FooterLinks();

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.center,
      text: const TextSpan(
        style: TextStyle(color: AppTheme.slate500, fontSize: 14, height: 1.6),
        children: [
          TextSpan(text: 'By continuing, you agree to our '),
          TextSpan(
            text: 'Terms of Service',
            style: TextStyle(color: AppTheme.primary700, fontWeight: FontWeight.bold),
          ),
          TextSpan(text: '\nand '),
          TextSpan(
            text: 'Privacy Policy',
            style: TextStyle(color: AppTheme.primary700, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}
