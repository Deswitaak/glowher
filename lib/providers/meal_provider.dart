// 🌸 FIREBASE-READY MEAL PROVIDER
// FILE: lib/providers/meal_provider.dart

import 'package:flutter/material.dart';
import '../models/meal_model.dart';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class MealProvider extends ChangeNotifier {
  // 🌸 USER INFO
  String gender = 'Female';
  String activity = 'Light';
  double calorieGoal = 0;
  double currentCalories = 0;
  double protein = 0;
  double carbs = 0;
  double fat = 0;
  bool isCalculated = false;

  // 🌸 MEAL HISTORY
  List<MealModel> meals = [];

  // 🌸 UPDATE GENDER
  void updateGender(String value) {
    gender = value;
    notifyListeners();
  }

  // 🌸 UPDATE ACTIVITY
  void updateActivity(String value) {
    activity = value;
    notifyListeners();
  }

  // 🌸 SET CALORIE GOAL
  void setCalorieGoal(double goal) {
    calorieGoal = goal;
    currentCalories = 0;
    protein = 0;
    carbs = 0;
    fat = 0;
    meals.clear();
    isCalculated = true;
    notifyListeners();
  }

  // 🌸 ADD MEAL
  void addMeal(MealModel meal) {
    meals.add(meal);

    currentCalories += meal.calories;
    protein += meal.protein;
    carbs += meal.carbs;
    fat += meal.fat;

    // Cap dihilangkan supaya perhitungan edit/delete akurat
    // if (currentCalories > calorieGoal) {
    //   currentCalories = calorieGoal;
    // }

    final uid = FirebaseAuth.instance.currentUser?.uid;

    if (uid != null) {
      FirebaseFirestore.instance.collection('users').doc(uid).update({
        'calories': currentCalories.toInt(),
      });
    }

    notifyListeners();
  }

  // 🌸 DELETE MEAL
  void deleteMeal(MealModel meal) {
    // Cari index berdasarkan id (kalau ada) atau createdAt
    meals.removeWhere(
      (m) => (m.id != null && m.id == meal.id) || m.createdAt == meal.createdAt,
    );

    // Kurangi total nutrisi
    currentCalories -= meal.calories;
    protein -= meal.protein;
    carbs -= meal.carbs;
    fat -= meal.fat;

    // Pencegahan biar ga minus
    if (currentCalories < 0) currentCalories = 0;
    if (protein < 0) protein = 0;
    if (carbs < 0) carbs = 0;
    if (fat < 0) fat = 0;

    final uid = FirebaseAuth.instance.currentUser?.uid;

    if (uid != null) {
      FirebaseFirestore.instance.collection('users').doc(uid).update({
        'calories': currentCalories.toInt(),
      });
    }

    notifyListeners();
  }

  // 🌸 EDIT MEAL
  void editMeal(MealModel updatedMeal) {
    final index = meals.indexWhere(
      (m) =>
          (m.id != null && m.id == updatedMeal.id) ||
          m.createdAt == updatedMeal.createdAt,
    );

    if (index != -1) {
      final oldMeal = meals[index];

      // Kurangi dulu nilai nutrisi dari meal yang lama
      currentCalories -= oldMeal.calories;
      protein -= oldMeal.protein;
      carbs -= oldMeal.carbs;
      fat -= oldMeal.fat;

      // Replace dengan meal yang baru
      meals[index] = updatedMeal;

      // Tambahkan nilai nutrisi dari meal yang baru di-update
      currentCalories += updatedMeal.calories;
      protein += updatedMeal.protein;
      carbs += updatedMeal.carbs;
      fat += updatedMeal.fat;

      // Pencegahan biar ga minus
      if (currentCalories < 0) currentCalories = 0;
      if (protein < 0) protein = 0;
      if (carbs < 0) carbs = 0;
      if (fat < 0) fat = 0;

      final uid = FirebaseAuth.instance.currentUser?.uid;

      if (uid != null) {
        FirebaseFirestore.instance.collection('users').doc(uid).update({
          'calories': currentCalories.toInt(),
        });
      }

      notifyListeners();
    }
  }

  // 🌸 RESET
  void resetMeals() {
    calorieGoal = 0;
    currentCalories = 0;
    protein = 0;
    carbs = 0;
    fat = 0;
    meals.clear();
    isCalculated = false;
    notifyListeners();
  }
}
