class WorkoutModel {

  final String id;

  final String name;

  final String category;

  final String difficulty;

  final int duration;

  final int caloriesBurned;

  final bool completed;

  final DateTime createdAt;

  WorkoutModel({

    required this.id,

    required this.name,

    required this.category,

    required this.difficulty,

    required this.duration,

    required this.caloriesBurned,

    required this.completed,

    required this.createdAt,
  });

  // 🌸 COPY WITH
  WorkoutModel copyWith({

    String? id,

    String? name,

    String? category,

    String? difficulty,

    int? duration,

    int? caloriesBurned,

    bool? completed,

    DateTime? createdAt,
  }) {

    return WorkoutModel(

      id: id ?? this.id,

      name: name ?? this.name,

      category:
          category ?? this.category,

      difficulty:
          difficulty ??
              this.difficulty,

      duration:
          duration ?? this.duration,

      caloriesBurned:
          caloriesBurned ??
              this.caloriesBurned,

      completed:
          completed ?? this.completed,

      createdAt:
          createdAt ??
              this.createdAt,
    );
  }

  // 🌸 TO MAP
  Map<String, dynamic> toMap() {

    return {

      'id': id,

      'name': name,

      'category': category,

      'difficulty':
          difficulty,

      'duration':
          duration,

      'caloriesBurned':
          caloriesBurned,

      'completed':
          completed,

      'createdAt':
          createdAt
              .toIso8601String(),
    };
  }

  // 🌸 FROM MAP
  factory WorkoutModel
      .fromMap(
    Map<String, dynamic> map,
  ) {

    return WorkoutModel(

      id: map['id'],

      name: map['name'],

      category:
          map['category'],

      difficulty:
          map['difficulty'],

      duration:
          map['duration'],

      caloriesBurned:
          map[
              'caloriesBurned'],

      completed:
          map['completed'],

      createdAt:
          DateTime.parse(
        map['createdAt'],
      ),
    );
  }
}