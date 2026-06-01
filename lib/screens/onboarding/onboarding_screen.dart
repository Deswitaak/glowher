import 'package:flutter/material.dart';

import '../../constants/colors.dart';
import '../../constants/text_styles.dart';
import '../../widgets/custom_button.dart';
import '../auth/login_screen.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _pageController = PageController();

  int currentPage = 0;

  final List<Map<String, String>> pages = [
    {
      'title': 'Welcome to GlowHer 🌸',
      'subtitle': 'Your journey to a healthier, glowing you starts here.',
      'image': 'assets/images/onboarding_illustration.png',
    },

    {
      'title': 'Track Your Wellness 💧',
      'subtitle': 'Monitor hydration, sleep, workouts and nutrition easily.',
      'image': 'assets/images/onboarding_illustration.png',
    },

    {
      'title': 'Build Healthy Habits ✨',
      'subtitle': 'Stay consistent and achieve your wellness goals.',
      'image': 'assets/images/onboarding_illustration.png',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Container(
            width: double.infinity,

            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),

            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.6),

              borderRadius: BorderRadius.circular(40),

              border: Border.all(color: Colors.pink.withOpacity(0.08)),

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
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,

                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const LoginScreen(),
                          ),
                        );
                      },

                      child: Text(
                        'Skip',

                        style: AppTextStyles.body.copyWith(
                          color: AppColors.textDark.withOpacity(0.7),

                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),

                Expanded(
                  child: PageView.builder(
                    controller: _pageController,

                    itemCount: pages.length,

                    onPageChanged: (index) {
                      setState(() {
                        currentPage = index;
                      });
                    },

                    itemBuilder: (context, index) {
                      return Column(
                        children: [
                          const SizedBox(height: 20),

                          Text(
                            pages[index]['title']!,

                            textAlign: TextAlign.center,

                            style: AppTextStyles.subHeading,
                          ),

                          const SizedBox(height: 20),

                          Text(
                            pages[index]['subtitle']!,

                            textAlign: TextAlign.center,

                            style: AppTextStyles.body.copyWith(height: 1.6),
                          ),

                          const SizedBox(height: 30),

                          Expanded(
                            child: Image.asset(
                              pages[index]['image']!,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: List.generate(
                    pages.length,

                    (index) => Container(
                      margin: const EdgeInsets.symmetric(horizontal: 4),

                      width: currentPage == index ? 12 : 8,

                      height: currentPage == index ? 12 : 8,

                      decoration: BoxDecoration(
                        shape: BoxShape.circle,

                        color: currentPage == index
                            ? AppColors.primaryPink
                            : Colors.grey.shade300,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                CustomButton(
                  text: currentPage == 2 ? 'Get Started' : 'Next',

                  onPressed: () {
                    if (currentPage == 2) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const LoginScreen()),
                      );
                    } else {
                      _pageController.nextPage(
                        duration: const Duration(milliseconds: 300),

                        curve: Curves.easeInOut,
                      );
                    }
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
}
