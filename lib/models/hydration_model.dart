class HydrationModel {

  final double dailyGoal;

  final double currentWater;

  final String gender;

  final String activity;

  HydrationModel({

    required this.dailyGoal,

    required this.currentWater,

    required this.gender,

    required this.activity,
  });

  // 🌸 COPY WITH
  HydrationModel copyWith({

    double? dailyGoal,

    double? currentWater,

    String? gender,

    String? activity,
  }) {

    return HydrationModel(

      dailyGoal:
          dailyGoal ??
              this.dailyGoal,

      currentWater:
          currentWater ??
              this.currentWater,

      gender:
          gender ??
              this.gender,

      activity:
          activity ??
              this.activity,
    );
  }

  // 🌸 FIREBASE MAP
  Map<String, dynamic> toMap() {

    return {

      'dailyGoal':
          dailyGoal,

      'currentWater':
          currentWater,

      'gender':
          gender,

      'activity':
          activity,
    };
  }

  factory HydrationModel.fromMap(
    Map<String, dynamic> map,
  ) {

    return HydrationModel(

      dailyGoal:
          map['dailyGoal']
              .toDouble(),

      currentWater:
          map['currentWater']
              .toDouble(),

      gender:
          map['gender'],

      activity:
          map['activity'],
    );
  }
}