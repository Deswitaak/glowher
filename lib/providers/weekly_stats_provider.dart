import 'package:flutter/material.dart';

import '../models/weekly_stats_model.dart';

class WeeklyStatsProvider
    extends ChangeNotifier {

  List<WeeklyStatsModel>
      weeklyStats = [];

  // 🌸 ADD DAILY DATA
  void addDailyStats(
    WeeklyStatsModel stats,
  ) {

    weeklyStats.add(stats);

    notifyListeners();
  }

  // 🌸 GET WEEKLY HYDRATION
  double get totalHydration {

    return weeklyStats.fold(
      0,
      (sum, item) {

        return sum +
            item.hydration;
      },
    );
  }

  // 🌸 GET WEEKLY CALORIES
  double get totalCalories {

    return weeklyStats.fold(
      0,
      (sum, item) {

        return sum +
            item.calories;
      },
    );
  }

  // 🌸 GET WEEKLY WORKOUT
  int get totalWorkoutMinutes {

    return weeklyStats.fold(
      0,
      (sum, item) {

        return sum +
            item
                .workoutMinutes;
      },
    );
  }
}