class WeeklyStatsModel {

  final String day;

  final double hydration;

  final double calories;

  final int workoutMinutes;

  WeeklyStatsModel({

    required this.day,

    required this.hydration,

    required this.calories,

    required this.workoutMinutes,
  });

  Map<String, dynamic> toMap() {

    return {

      'day': day,

      'hydration': hydration,

      'calories': calories,

      'workoutMinutes':
          workoutMinutes,
    };
  }

  factory WeeklyStatsModel
      .fromMap(
    Map<String, dynamic> map,
  ) {

    return WeeklyStatsModel(

      day:
          map['day'],

      hydration:
          map['hydration']
              .toDouble(),

      calories:
          map['calories']
              .toDouble(),

      workoutMinutes:
          map[
              'workoutMinutes'],
    );
  }
}