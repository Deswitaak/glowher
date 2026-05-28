import 'package:flutter/material.dart';
import '../models/workout_model.dart';

class WorkoutProvider extends ChangeNotifier {

  // 🌸 WORKOUT HISTORY
  List<WorkoutModel> workouts = [];

  // 🌸 FILTER
  String selectedCategory = 'All';

  // 🌸 AUTO COMPUTED SUMMARY (Dihitung otomatis dari list, gak perlu +/- manual lagi!)
  // Ini jauh lebih aman buat fitur Edit & Delete
  int get completedWorkouts {
    return workouts.where((item) => item.completed).length;
  }

  int get totalCaloriesBurned {
    return workouts.fold(0, (sum, item) => sum + item.caloriesBurned);
  }

  int get totalWorkoutMinutes {
    return workouts.fold(0, (sum, item) => sum + item.duration);
  }

  // 🌸 ADD WORKOUT
  void addWorkout(WorkoutModel workout) {
    workouts.add(workout);
    notifyListeners();
  }

  // 🌸 COMPLETE WORKOUT
  void completeWorkout(String workoutId) {
    int index = workouts.indexWhere((workout) {
      return workout.id == workoutId;
    });

    if (index == -1) return;

    WorkoutModel workout = workouts[index];

    if (!workout.completed) {
      workouts[index] = workout.copyWith(completed: true);
      notifyListeners();
    }
  }

  // 🌸 EDIT WORKOUT (TAMBAHAN BARU)
  void editWorkout(WorkoutModel updatedWorkout) {
    int index = workouts.indexWhere((workout) {
      return workout.id == updatedWorkout.id;
    });

    if (index != -1) {
      // Langsung replace, total summary auto berubah karena pakai computed getter
      workouts[index] = updatedWorkout;
      notifyListeners();
    }
  }

  // 🌸 DELETE WORKOUT
  void deleteWorkout(String workoutId) {
    // Langsung hapus, total summary auto berkurang karena pakai computed getter
    workouts.removeWhere((item) {
      return item.id == workoutId;
    });
    
    notifyListeners();
  }

  // 🌸 UPDATE FILTER
  void updateCategory(String category) {
    selectedCategory = category;
    notifyListeners();
  }

  // 🌸 FILTERED LIST
  List<WorkoutModel> get filteredWorkouts {
    if (selectedCategory == 'All') {
      return workouts;
    }

    return workouts.where((workout) {
      return workout.category == selectedCategory;
    }).toList();
  }

  // 🌸 RESET
  void resetWorkouts() {
    workouts.clear();
    selectedCategory = 'All';
    notifyListeners();
  }

  // 🌸 INSIGHT MESSAGE
  String workoutInsight() {
    if (completedWorkouts == 0) {
      return '💪 Start with light movement today.';
    }

    if (completedWorkouts < 3) {
      return '✨ Great start! Keep your consistency going.';
    }

    if (completedWorkouts < 5) {
      return '🔥 Your workout consistency is improving beautifully.';
    }

    return '🏆 Amazing discipline! Your body is getting stronger.';
  }
}