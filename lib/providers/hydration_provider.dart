import 'package:flutter/material.dart';

import '../models/hydration_model.dart';

class HydrationProvider
    extends ChangeNotifier {

  HydrationModel hydration =
      HydrationModel(

    dailyGoal: 0,

    currentWater: 0,

    gender: 'Female',

    activity: 'Light',
  );

  // 🌸 HISTORY FOR UNDO
  List<double> _waterHistory = [];
  List<double> get waterHistory => _waterHistory;

  // 🌸 UPDATE GOAL
  void updateGoal(
    double goal,
  ) {

    hydration =
        hydration.copyWith(
      dailyGoal: goal,
    );

    notifyListeners();
  }

  // 🌸 ADD WATER
  void addWater(
    double amount,
  ) {

    // Dihilangkan cap-nya supaya undo akurat (bisa melebihi goal)
    double updated =
        hydration.currentWater +
            amount;

    hydration =
        hydration.copyWith(
      currentWater:
          updated,
    );

    // Simpan jumlah air yang dimasukkin ke history
    _waterHistory.add(amount);

    notifyListeners();
  }

  // 🌸 UNDO LAST DRINK
  double undoWater() {

    if (_waterHistory.isNotEmpty) {

      double lastAmount = _waterHistory.removeLast();

      double updated =
          hydration.currentWater - lastAmount;

      // Mencegah minus kalau undo berlebihan
      if (updated < 0) {

        updated = 0;
      }

      hydration =
          hydration.copyWith(
        currentWater:
            updated,
      );

      notifyListeners();

      return lastAmount; // Return jumlah yang di-undo untuk SnackBar
    }

    return 0; // Kalau history kosong
  }

  // 🌸 RESET
  void resetHydration() {

    hydration =
        hydration.copyWith(

      currentWater: 0,

      dailyGoal: 0,
    );

    // Bersihkan history saat reset
    _waterHistory.clear();

    notifyListeners();
  }

  // 🌸 UPDATE GENDER
  void updateGender(
    String value,
  ) {

    hydration =
        hydration.copyWith(
      gender: value,
    );

    notifyListeners();
  }

  // 🌸 UPDATE ACTIVITY
  void updateActivity(
    String value,
  ) {

    hydration =
        hydration.copyWith(
      activity: value,
    );

    notifyListeners();
  }
}