class UserModel {

  // 🌸 TAMBAHAN WAJIB BUAT FIREBASE
  final String uid;
  final String email;

  // 🌸 DATA LAINNYA
  final String name;

  final double waterIntake;

  final double waterGoal;

  final int calories;

  final int calorieGoal;

  final int workouts;

  final double sleepHours;

  UserModel({

    required this.uid, // Wajib
    required this.email, // Wajib
    required this.name,

    required this.waterIntake,

    required this.waterGoal,

    required this.calories,

    required this.calorieGoal,

    required this.workouts,

    required this.sleepHours,
  });

  // 🌸 COPY WITH
  UserModel copyWith({

    String? uid,
    String? email,
    String? name,

    double? waterIntake,

    double? waterGoal,

    int? calories,

    int? calorieGoal,

    int? workouts,

    double? sleepHours,
  }) {

    return UserModel(

      uid: uid ?? this.uid,
      email: email ?? this.email,
      name: name ?? this.name,

      waterIntake:
          waterIntake ??
              this.waterIntake,

      waterGoal:
          waterGoal ??
              this.waterGoal,

      calories:
          calories ??
              this.calories,

      calorieGoal:
          calorieGoal ??
              this.calorieGoal,

      workouts:
          workouts ??
              this.workouts,

      sleepHours:
          sleepHours ??
              this.sleepHours,
    );
  }

  // 🌸 FIREBASE MAP (Wajib buat save data ke Firestore)
  Map<String, dynamic> toMap() {

    return {

      'uid': uid,

      'email': email,

      'name': name,

      'waterIntake': waterIntake,

      'waterGoal': waterGoal,

      'calories': calories,

      'calorieGoal': calorieGoal,

      'workouts': workouts,

      'sleepHours': sleepHours,
    };
  }

  // 🌸 FROM MAP (Wajib buat baca data dari Firestore)
  factory UserModel.fromMap(
    Map<String, dynamic> map,
  ) {

    return UserModel(

      uid: map['uid'] ?? '',

      email: map['email'] ?? '',

      name: map['name'] ?? '',

      waterIntake:
          (map['waterIntake'] ?? 0).toDouble(),

      waterGoal:
          (map['waterGoal'] ?? 0).toDouble(),

      calories:
          map['calories'] ?? 0,

      calorieGoal:
          map['calorieGoal'] ?? 0,

      workouts:
          map['workouts'] ?? 0,

      sleepHours:
          (map['sleepHours'] ?? 0).toDouble(),
    );
  }
}