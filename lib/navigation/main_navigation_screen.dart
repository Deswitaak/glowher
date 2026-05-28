import 'package:flutter/material.dart';

import '../screens/home/home_screen.dart';
import '../screens/tracker/health_tracker_screen.dart';
import '../screens/workout/workout_screen.dart';
import '../screens/tips/tips_screen.dart';
import '../screens/profile/profile_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() =>
      _MainNavigationScreenState();
}

class _MainNavigationScreenState
    extends State<MainNavigationScreen> {

  int currentIndex = 0;

  final List<Widget> screens = [

    const HomeScreen(),

    const HealthTrackerScreen(),

    const TipsScreen(),

    const WorkoutScreen(),

    const ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      body: IndexedStack(
        index: currentIndex,
        children: screens,
      ),

      bottomNavigationBar: Container(
        height: 85,

        decoration: const BoxDecoration(
          color: Colors.white,

          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(28),
            topRight: Radius.circular(28),
          ),
        ),

        child: Row(
          mainAxisAlignment:
              MainAxisAlignment.spaceAround,

          children: [

            navItem(
              icon: Icons.home_rounded,
              label: 'Home',
              index: 0,
            ),

            navItem(
              icon: Icons.water_drop_outlined,
              label: 'Track',
              index: 1,
            ),

            navItem(
              icon: Icons.spa_outlined,
              label: 'Tips',
              index: 2,
            ),

            navItem(
              icon:
                  Icons.fitness_center_rounded,
              label: 'Workout',
              index: 3,
            ),

            navItem(
              icon:
                  Icons.person_outline_rounded,
              label: 'Profile',
              index: 4,
            ),
          ],
        ),
      ),
    );
  }

  // 🌸 NAV ITEM
  Widget navItem({
    required IconData icon,
    required String label,
    required int index,
  }) {

    bool active =
        currentIndex == index;

    return GestureDetector(
      onTap: () {

        setState(() {
          currentIndex = index;
        });
      },

      child: Column(
        mainAxisAlignment:
            MainAxisAlignment.center,

        children: [

          Icon(
            icon,

            color: active
                ? const Color(0xFFFF8FAB)
                : Colors.grey,
          ),

          const SizedBox(height: 4),

          Text(
            label,

            style: TextStyle(
              fontSize: 12,

              fontWeight: active
                  ? FontWeight.bold
                  : FontWeight.normal,

              color: active
                  ? const Color(0xFFFF8FAB)
                  : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}