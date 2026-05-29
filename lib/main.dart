import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart'; // 🌸 TAMBAHIN INI
import 'firebase_options.dart';

import 'providers/auth_provider.dart';
import 'providers/hydration_provider.dart';
import 'providers/meal_provider.dart';
import 'providers/workout_provider.dart';
import 'providers/wellness_provider.dart';
import 'providers/bmi_provider.dart';
import 'constants/colors.dart';

import 'screens/onboarding/onboarding_screen.dart';

void main() async {
  // 🌸 WAJIB TAMBAHIN INI BUAT FLUTTER WEB/FIREBASE
  WidgetsFlutterBinding.ensureInitialized();

  // 🌸 INISIALISASI FIREBASE SEBELUM RUN APP
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => WellnessProvider()),
        ChangeNotifierProvider(create: (_) => HydrationProvider()),
        ChangeNotifierProvider(create: (_) => MealProvider()),
        ChangeNotifierProvider(create: (_) => WorkoutProvider()),
        ChangeNotifierProvider(create: (_) => BMIProvider()),
      ],
      child: const GlowHerApp(),
    ),
  );
}

class GlowHerApp extends StatelessWidget {
  const GlowHerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'GlowHer',

      theme: ThemeData(
        scaffoldBackgroundColor: AppColors.cream,

        primaryColor: AppColors.primaryPink,

        useMaterial3: true,
      ),

      // 🌸 START FROM ONBOARDING
      home: const OnboardingScreen(),
    );
  }
}
