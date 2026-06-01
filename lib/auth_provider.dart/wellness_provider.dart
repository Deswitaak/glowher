import 'package:flutter/material.dart';

import '../models/user_model.dart';

class WellnessProvider extends ChangeNotifier {
  UserModel user = UserModel(
    uid: '',
    email: '',
    name: '',

    waterIntake: 0,
    waterGoal: 2.5,

    calories: 0,
    calorieGoal: 0,

    workouts: 0,
    sleepHours: 0,
  );

  void updateWater({required double intake, required double goal}) {
    user = user.copyWith(waterIntake: intake, waterGoal: goal);

    notifyListeners();
  }

  void updateCalories({required int calories, required int goal}) {
    user = user.copyWith(calories: calories, calorieGoal: goal);

    notifyListeners();
  }

  void updateWorkouts(int workouts) {
    user = user.copyWith(workouts: workouts);

    notifyListeners();
  }

  void updateSleep(double hours) {
    user = user.copyWith(sleepHours: hours);

    notifyListeners();
  }
}
