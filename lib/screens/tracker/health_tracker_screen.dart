import 'package:flutter/material.dart';

import '../../constants/colors.dart';
import '../../constants/text_styles.dart';

import '../hydration/hydration_screen.dart';
import '../sleep/sleep_tracker_screen.dart';
import '../meal/meal_tracker_screen.dart';

class HealthTrackerScreen extends StatelessWidget {
  const HealthTrackerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              const SizedBox(height: 10),

              Text('Health Tracker 🌸', style: AppTextStyles.heading),

              const SizedBox(height: 10),

              Text(
                'Track your hydration and nutrition everyday ✨',

                style: AppTextStyles.body.copyWith(
                  height: 1.6,
                  color: AppColors.textDark.withOpacity(0.6),
                ),
              ),

              const SizedBox(height: 35),

              // 🌸 HYDRATION CARD
              trackerCard(
                context: context,
                title: 'Hydration Tracker',
                subtitle: 'Track your daily water intake 💧',

                emoji: '💧',

                onTap: () {
                  Navigator.push(
                    context,

                    MaterialPageRoute(builder: (_) => const HydrationScreen()),
                  );
                },
              ),

              const SizedBox(height: 22),

              // 🌸 MEAL TRACKER CARD
              trackerCard(
                context: context,
                title: 'Meal Tracker',
                subtitle: 'Track calories and meals 🥗',

                emoji: '🥗',

                onTap: () {
                  Navigator.push(
                    context,

                    MaterialPageRoute(
                      builder: (_) => const MealTrackerScreen(),
                    ),
                  );
                },
              ),
              const SizedBox(height: 22),

              trackerCard(
                context: context,

                title: 'Sleep Tracker',

                subtitle: 'Track your sleep duration 😴',

                emoji: '😴',

                onTap: () {
                  Navigator.push(
                    context,

                    MaterialPageRoute(
                      builder: (_) => const SleepTrackerScreen(),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 🌸 CARD
  Widget trackerCard({
    required BuildContext context,
    required String title,
    required String subtitle,
    required String emoji,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,

      child: Container(
        width: double.infinity,

        padding: const EdgeInsets.all(24),

        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.softPink.withOpacity(0.45),

              AppColors.lavender.withOpacity(0.2),
            ],
          ),

          borderRadius: BorderRadius.circular(30),
        ),

        child: Row(
          children: [
            Container(
              height: 80,
              width: 80,

              decoration: BoxDecoration(
                color: Colors.white,

                borderRadius: BorderRadius.circular(24),
              ),

              child: Center(
                child: Text(emoji, style: const TextStyle(fontSize: 42)),
              ),
            ),

            const SizedBox(width: 20),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(title, style: AppTextStyles.subHeading),

                  const SizedBox(height: 8),

                  Text(
                    subtitle,

                    style: AppTextStyles.body.copyWith(
                      height: 1.5,
                      color: AppColors.textDark.withOpacity(0.65),
                    ),
                  ),
                ],
              ),
            ),

            const Icon(
              Icons.arrow_forward_ios_rounded,
              color: AppColors.primaryPink,
            ),
          ],
        ),
      ),
    );
  }
}
