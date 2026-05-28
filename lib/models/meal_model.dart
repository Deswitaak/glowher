// 🌸 FIREBASE-READY MEAL MODEL
// FILE: lib/models/meal_model.dart

class MealModel {

  final String? id; // Ditambahin id untuk Firebase nanti
  final String name;
  final String category;
  final double calories;
  final double protein;
  final double carbs;
  final double fat;
  final int serving;
  final DateTime createdAt;

  MealModel({
    this.id, // ID jadi opsional untuk sekarang
    required this.name,
    required this.category,
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fat,
    required this.serving,
    required this.createdAt,
  });

  // 🌸 COPYWITH (Wajib untuk Edit)
  MealModel copyWith({
    String? id,
    String? name,
    String? category,
    double? calories,
    double? protein,
    double? carbs,
    double? fat,
    int? serving,
    DateTime? createdAt,
  }) {
    return MealModel(
      id: id ?? this.id,
      name: name ?? this.name,
      category: category ?? this.category,
      calories: calories ?? this.calories,
      protein: protein ?? this.protein,
      carbs: carbs ?? this.carbs,
      fat: fat ?? this.fat,
      serving: serving ?? this.serving,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  // 🌸 FIREBASE MAP
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'calories': calories,
      'protein': protein,
      'carbs': carbs,
      'fat': fat,
      'serving': serving,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory MealModel.fromMap(
    Map<String, dynamic> map,
  ) {
    return MealModel(
      id: map['id'],
      name: map['name'] ?? '',
      category: map['category'] ?? '',
      calories: (map['calories'] ?? 0).toDouble(),
      protein: (map['protein'] ?? 0).toDouble(),
      carbs: (map['carbs'] ?? 0).toDouble(),
      fat: (map['fat'] ?? 0).toDouble(),
      serving: map['serving'] ?? 1,
      createdAt: map['createdAt'] != null
          ? DateTime.parse(map['createdAt'])
          : DateTime.now(),
    );
  }
}