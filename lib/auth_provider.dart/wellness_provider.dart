import 'package:flutter/material.dart';

import '../models/user_model.dart';

class WellnessProvider
    extends ChangeNotifier {

  UserModel user =
      UserModel(

    uid: '', // 🌸 TAMBAHAN BUAT FIX ERROR
    email: '', // 🌸 TAMBAHAN BUAT FIX ERROR
    name: 'Ayu',

    waterIntake: 1.8,

    waterGoal: 2.5,

    calories: 1650,

    calorieGoal: 2200,

    workouts: 4,

    sleepHours: 7.2,
  );

  void updateWater({

    required double intake,

    required double goal,
  }) {

    user = user.copyWith(

      waterIntake:
          intake,

      waterGoal:
          goal,
    );

    notifyListeners();
  }

  void updateCalories({

    required int calories,

    required int goal,
  }) {

    user = user.copyWith(

      calories:
          calories,

      calorieGoal:
          goal,
    );

    notifyListeners();
  }

  void updateWorkouts(
    int workouts,
  ) {

    user = user.copyWith(
      workouts:
          workouts,
    );

    notifyListeners();
  }

  void updateSleep(
    double hours,
  ) {

    user = user.copyWith(
      sleepHours:
          hours,
    );

    notifyListeners();
  }
}