import 'package:flutter/material.dart';

import '../../constants/colors.dart';
import '../../constants/text_styles.dart';
import '../../widgets/custom_button.dart';
import '../auth/login_screen.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Container(
            width: double.infinity,

            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 20,
            ),

            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.6),

              borderRadius: BorderRadius.circular(40),

              border: Border.all(
                color: Colors.pink.withOpacity(0.08),
              ),

              boxShadow: [
                BoxShadow(
                  color: Colors.pink.withOpacity(0.06),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),

            child: Column(
              children: [

                // 🌸 TOP BAR
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,

                  children: [

                    Text(
                      'Skip',
                      style: AppTextStyles.body.copyWith(
                        color: AppColors.textDark.withOpacity(0.7),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                // 🌸 TITLE
                Text(
                  'Welcome to',
                  style: AppTextStyles.subHeading.copyWith(
                    fontSize: 24,
                  ),
                ),

                const SizedBox(height: 12),

                // 🌸 LOGO
                Image.asset(
                  'assets/icons/logo.png',
                  height: 85,
                  fit: BoxFit.contain,
                ),

                const SizedBox(height: 18),

                // 🌸 SUBTITLE
                Text(
                  'Your journey to a healthier,\nglowing you starts here 🌸',
                  textAlign: TextAlign.center,

                  style: AppTextStyles.body.copyWith(
                    fontSize: 16,
                    height: 1.7,
                    color: AppColors.textDark.withOpacity(0.65),
                  ),
                ),

                const SizedBox(height: 28),

                // 🌸 ILLUSTRATION
                Expanded(
                  child: Container(
                    width: double.infinity,

                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          AppColors.softPink.withOpacity(0.35),
                          AppColors.lavender.withOpacity(0.15),
                        ],
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      ),

                      borderRadius: BorderRadius.circular(35),
                    ),

                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 10,
                        ),

                        child: Image.asset(
                          'assets/images/onboarding_illustration.png',
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 28),

                // 🌸 DOT INDICATOR
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [

                    dot(true),
                    dot(false),
                    dot(false),
                  ],
                ),

                const SizedBox(height: 30),

                // 🌸 BUTTON
                CustomButton(
                  text: 'Get Started',

                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const LoginScreen(),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 12),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // 🌸 DOT INDICATOR
  Widget dot(bool active) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),

      height: active ? 10 : 8,
      width: active ? 10 : 8,

      decoration: BoxDecoration(
        color: active
            ? AppColors.primaryPink
            : Colors.grey.shade300,

        shape: BoxShape.circle,
      ),
    );
  }
}