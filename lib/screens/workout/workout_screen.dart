import 'dart:async';

import 'package:flutter/material.dart';

import '../../constants/colors.dart';
import '../../constants/text_styles.dart';

class WorkoutScreen extends StatefulWidget {
  const WorkoutScreen({super.key});

  @override
  State<WorkoutScreen> createState() =>
      _WorkoutScreenState();
}

class _WorkoutScreenState
    extends State<WorkoutScreen> {

  // 🌸 DAILY SUMMARY
  int totalCaloriesBurned = 0;
  int totalWorkoutMinutes = 0;
  int totalWorkouts = 0;

  // 🌸 HISTORY
  List<Map<String, dynamic>> workoutHistory = [];

  // 🌸 TIMER
  Timer? timer;

  int remainingSeconds = 0;

  bool isWorkoutRunning = false;

  bool isPaused = false;

  String currentWorkout = '';

  int currentCalories = 0;

  int currentDuration = 0;

  String currentCategory = '';
  String currentEmoji = '';
  String currentDifficulty = '';

  // 🌸 FILTER
  String selectedCategory = 'All';

  // 🌸 WORKOUT DATA
  final List<Map<String, dynamic>> workouts = [

    // 🔥 FAT BURN
    {
      'emoji': '🔥',
      'title': 'Dance Cardio',
      'category': 'Fat Burn',
      'duration': 30,
      'calories': 320,
      'difficulty': 'Intermediate',
      'focus': 'Full Body',
      'energy': 'High',
    },

    {
      'emoji': '🏃',
      'title': 'HIIT Blast',
      'category': 'Fat Burn',
      'duration': 20,
      'calories': 280,
      'difficulty': 'Advanced',
      'focus': 'Full Body',
      'energy': 'High',
    },

    {
      'emoji': '🤸',
      'title': 'Jump Rope',
      'category': 'Fat Burn',
      'duration': 15,
      'calories': 180,
      'difficulty': 'Intermediate',
      'focus': 'Cardio',
      'energy': 'Medium',
    },

    // 🍑 BODY TONING
    {
      'emoji': '🍑',
      'title': 'Glute Workout',
      'category': 'Body Toning',
      'duration': 25,
      'calories': 220,
      'difficulty': 'Intermediate',
      'focus': 'Lower Body',
      'energy': 'Medium',
    },

    {
      'emoji': '✨',
      'title': 'Pilates Core',
      'category': 'Body Toning',
      'duration': 30,
      'calories': 200,
      'difficulty': 'Beginner',
      'focus': 'Core',
      'energy': 'Low',
    },

    {
      'emoji': '🦵',
      'title': 'Leg Sculpt',
      'category': 'Body Toning',
      'duration': 35,
      'calories': 260,
      'difficulty': 'Intermediate',
      'focus': 'Lower Body',
      'energy': 'Medium',
    },

    // 🧘 RELAX
    {
      'emoji': '🧘',
      'title': 'Morning Yoga',
      'category': 'Relax & Stretch',
      'duration': 20,
      'calories': 120,
      'difficulty': 'Beginner',
      'focus': 'Relaxation',
      'energy': 'Low',
    },

    {
      'emoji': '🌸',
      'title': 'Breathing Exercise',
      'category': 'Relax & Stretch',
      'duration': 10,
      'calories': 50,
      'difficulty': 'Beginner',
      'focus': 'Mindfulness',
      'energy': 'Low',
    },

    {
      'emoji': '🤍',
      'title': 'Full Body Stretch',
      'category': 'Relax & Stretch',
      'duration': 18,
      'calories': 90,
      'difficulty': 'Beginner',
      'focus': 'Flexibility',
      'energy': 'Low',
    },

    // 💪 STRENGTH
    {
      'emoji': '💪',
      'title': 'Upper Body Strength',
      'category': 'Strength & Endurance',
      'duration': 40,
      'calories': 340,
      'difficulty': 'Advanced',
      'focus': 'Upper Body',
      'energy': 'High',
    },

    {
      'emoji': '🏋️',
      'title': 'Dumbbell Workout',
      'category': 'Strength & Endurance',
      'duration': 35,
      'calories': 310,
      'difficulty': 'Intermediate',
      'focus': 'Full Body',
      'energy': 'High',
    },

    {
      'emoji': '🔥',
      'title': 'Core Strength',
      'category': 'Strength & Endurance',
      'duration': 25,
      'calories': 230,
      'difficulty': 'Intermediate',
      'focus': 'Core',
      'energy': 'Medium',
    },

    // ❤️ HEALTHY LIFESTYLE
    {
      'emoji': '🚶',
      'title': 'Evening Walk',
      'category': 'Healthy Lifestyle',
      'duration': 30,
      'calories': 140,
      'difficulty': 'Beginner',
      'focus': 'Cardio',
      'energy': 'Low',
    },

    {
      'emoji': '☀️',
      'title': 'Morning Routine',
      'category': 'Healthy Lifestyle',
      'duration': 15,
      'calories': 100,
      'difficulty': 'Beginner',
      'focus': 'Full Body',
      'energy': 'Low',
    },

    {
      'emoji': '💃',
      'title': 'Light Dance',
      'category': 'Dance & Fun',
      'duration': 20,
      'calories': 170,
      'difficulty': 'Beginner',
      'focus': 'Cardio',
      'energy': 'Medium',
    },

    // ✨ CORE
    {
      'emoji': '✨',
      'title': 'Abs Burn',

      'category': 'Core & Abs',

      'duration': 20,

      'calories': 210,

      'difficulty': 'Intermediate',

      'focus': 'Core',

      'energy': 'Medium',
    },

    // 🍃 LOW IMPACT
    {
      'emoji': '🍃',
      'title': 'Mobility Flow',

      'category': 'Low Impact',

      'duration': 18,

      'calories': 90,

      'difficulty': 'Beginner',

      'focus': 'Flexibility',

      'energy': 'Low',
    },

    // 🌙 NIGHT RESET
    {
      'emoji': '🌙',
      'title': 'Night Yoga',

      'category': 'Night Reset',

      'duration': 20,

      'calories': 80,

      'difficulty': 'Beginner',

      'focus': 'Relaxation',

      'energy': 'Low',
    },

    // ☀️ MORNING ENERGY
    {
      'emoji': '☀️',
      'title': 'Wake Up Cardio',

      'category': 'Morning Energy',

      'duration': 15,

      'calories': 140,

      'difficulty': 'Beginner',

      'focus': 'Cardio',

      'energy': 'Medium',
    },

    // 🧠 MIND & WELLNESS
    {
      'emoji': '🧠',
      'title': 'Meditation Flow',

      'category': 'Mind & Wellness',

      'duration': 12,

      'calories': 40,

      'difficulty': 'Beginner',

      'focus': 'Mindfulness',

      'energy': 'Low',
    },

    // 🍗 FULL BODY
    {
      'emoji': '🍗',
      'title': 'Bootcamp Challenge',

      'category': 'Full Body Challenge',

      'duration': 45,

      'calories': 420,

      'difficulty': 'Advanced',

      'focus': 'Full Body',

      'energy': 'High',
    },
  ];

  // 🌸 START WORKOUT
  void startWorkout({
    required String title,
    required int duration,
    required int calories,
    required String category,
    required String emoji,
    required String difficulty,
  }) {

    if (isWorkoutRunning) return;

    setState(() {

      currentWorkout = title;

      currentCalories = calories;

      currentDuration = duration;

      currentCategory = category;
      currentEmoji = emoji;
      currentDifficulty = difficulty;

      remainingSeconds = duration * 60;

      isWorkoutRunning = true;

      isPaused = false;
    });

    timer = Timer.periodic(
      const Duration(seconds: 1),

      (timer) {

        if (remainingSeconds > 0) {

          setState(() {
            remainingSeconds--;
          });

        } else {

          timer.cancel();

          finishWorkout();
        }
      },
    );
  }

  // 🌸 PAUSE
  void pauseWorkout() {

    timer?.cancel();

    setState(() {

      isPaused = true;
    });
  }

  // 🌸 RESUME
  void resumeWorkout() {

    setState(() {

      isPaused = false;
    });

    timer = Timer.periodic(
      const Duration(seconds: 1),

      (timer) {

        if (remainingSeconds > 0) {

          setState(() {
            remainingSeconds--;
          });

        } else {

          timer.cancel();

          finishWorkout();
        }
      },
    );
  }

  // 🌸 STOP
  void stopWorkout() {

    timer?.cancel();

    finishWorkout();
  }

  // 🌸 FINISH
  void finishWorkout() {

    setState(() {

      isWorkoutRunning = false;

      isPaused = false;

      totalCaloriesBurned += currentCalories;

      totalWorkoutMinutes += currentDuration;

      totalWorkouts++;

      workoutHistory.add({

        'title': currentWorkout,

        'category': currentCategory,

        'calories': currentCalories,

        'duration': currentDuration,
        
        'emoji': currentEmoji,

        'difficulty': currentDifficulty,
        
        'completed': true,
      });
    });

    showDialog(
      context: context,

      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Text(
          'Workout Completed 🎉',
        ),

        content: Text(
          '$currentWorkout finished successfully!',
        ),
      ),
    );
  }

  // 🌸 DELETE WORKOUT HISTORY
  void _deleteWorkoutHistory(int index) {
    setState(() {
      final workout = workoutHistory[index];
      
      totalCaloriesBurned -= (workout['calories'] as int);
      totalWorkoutMinutes -= (workout['duration'] as int);
      totalWorkouts--;

      if (totalCaloriesBurned < 0) totalCaloriesBurned = 0;
      if (totalWorkoutMinutes < 0) totalWorkoutMinutes = 0;
      if (totalWorkouts < 0) totalWorkouts = 0;

      workoutHistory.removeAt(index);
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('🗑️ Workout deleted from history!'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  // 🌸 EDIT WORKOUT HISTORY DIALOG
  void _showEditWorkoutDialog(int index) {
    final workout = workoutHistory[index];
    
    TextEditingController durationCtrl = TextEditingController(text: workout['duration'].toString());
    TextEditingController caloriesCtrl = TextEditingController(text: workout['calories'].toString());
    
    String editDifficulty = workout['difficulty'] ?? 'Beginner';
    bool editCompleted = workout['completed'] ?? true;

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
              title: Text('Edit ${workout['title']} ✏️'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: durationCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(labelText: 'Duration (mins)'),
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: caloriesCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(labelText: 'Calories (kcal)'),
                    ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField(
                      value: editDifficulty,
                      decoration: const InputDecoration(labelText: 'Difficulty'),
                      items: const [
                        DropdownMenuItem(value: 'Beginner', child: Text('Beginner')),
                        DropdownMenuItem(value: 'Intermediate', child: Text('Intermediate')),
                        DropdownMenuItem(value: 'Advanced', child: Text('Advanced')),
                      ],
                      onChanged: (value) {
                        setDialogState(() {
                          editDifficulty = value!;
                        });
                      },
                    ),
                    const SizedBox(height: 12),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('Completed'),
                      value: editCompleted,
                      onChanged: (value) {
                        setDialogState(() {
                          editCompleted = value;
                        });
                      },
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryPink,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: () {
                    int oldDuration = workout['duration'];
                    int oldCalories = workout['calories'];
                    
                    int newDuration = int.tryParse(durationCtrl.text) ?? oldDuration;
                    int newCalories = int.tryParse(caloriesCtrl.text) ?? oldCalories;

                    setState(() {
                      // Update summary difference
                      totalWorkoutMinutes -= oldDuration;
                      totalWorkoutMinutes += newDuration;
                      
                      totalCaloriesBurned -= oldCalories;
                      totalCaloriesBurned += newCalories;

                      // Update the item
                      workoutHistory[index] = {
                        ...workout,
                        'duration': newDuration,
                        'calories': newCalories,
                        'difficulty': editDifficulty,
                        'completed': editCompleted,
                      };
                    });

                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('✅ Workout updated successfully!'),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  },
                  child: const Text('Save', style: TextStyle(color: Colors.white)),
                ),
              ],
            );
          },
        );
      },
    );
  }

  String formatTime(
    int seconds,
  ) {

    int minutes =
        seconds ~/ 60;

    int secs =
        seconds % 60;

    return
        '$minutes:${secs.toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {

    timer?.cancel();

    super.dispose();
  }

  @override
  Widget build(
    BuildContext context,
  ) {

    List<Map<String, dynamic>>
        filteredWorkouts =
        selectedCategory == 'All'

            ? workouts

            : workouts.where(
                (workout) {

                  return workout[
                          'category'] ==
                      selectedCategory;
                },
              ).toList();

    return Scaffold(
      backgroundColor:
          AppColors.cream,

      body: SafeArea(
        child: SingleChildScrollView(
          padding:
              const EdgeInsets.all(
                  20),

          primary: false,

          physics:
              const BouncingScrollPhysics(),

          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment
                    .start,

            children: [

              // 🌸 HEADER
              Text(
                'Workout 💪',

                style:
                    AppTextStyles
                        .heading,
              ),

              const SizedBox(
                  height: 10),

              Text(
                'Move your body and glow your energy ✨',

                style:
                    AppTextStyles
                        .body
                        .copyWith(
                  color:
                      Colors.grey,
                ),
              ),

              const SizedBox(
                  height: 30),

              // 🌸 SUMMARY
              Container(
                width:
                    double.infinity,

                padding:
                    const EdgeInsets
                        .all(24),

                decoration:
                    BoxDecoration(
                  gradient:
                      LinearGradient(
                    colors: [

                      AppColors
                          .primaryPink,

                      AppColors
                          .lavender,
                    ],
                  ),

                  borderRadius:
                      BorderRadius
                          .circular(
                              28),
                ),

                child: Row(
                  mainAxisAlignment:
                      MainAxisAlignment
                          .spaceAround,

                  children: [

                    summaryItem(
                      '🔥',
                      '$totalCaloriesBurned',
                      'kcal',
                    ),

                    summaryItem(
                      '⏱️',
                      '$totalWorkoutMinutes',
                      'minutes',
                    ),

                    summaryItem(
                      '🏃',
                      '$totalWorkouts',
                      'workouts',
                    ),
                  ],
                ),
              ),

              const SizedBox(
                  height: 30),

              // 🌸 ACTIVE WORKOUT
              if (isWorkoutRunning)

                Container(
                  width:
                      double.infinity,

                  padding:
                      const EdgeInsets
                          .all(28),

                  decoration:
                      BoxDecoration(
                    color:
                        Colors.white,

                    borderRadius:
                        BorderRadius
                            .circular(
                                28),
                  ),

                  child: Column(
                    children: [

                      const Text(
                        '🔥',

                        style:
                            TextStyle(
                          fontSize:
                              60,
                        ),
                      ),

                      const SizedBox(
                          height: 16),

                      Text(
                        currentWorkout,

                        style:
                            AppTextStyles
                                .subHeading,
                      ),

                      const SizedBox(
                          height: 18),

                      Text(
                        formatTime(
                            remainingSeconds),

                        style:
                            AppTextStyles
                                .heading
                                .copyWith(
                          fontSize:
                              48,
                        ),
                      ),

                      const SizedBox(
                          height: 12),

                      Text(
                        '$currentCalories kcal target burn',
                      ),

                      const SizedBox(
                          height: 26),

                      Row(
                        children: [

                          Expanded(
                            child:
                                ElevatedButton(
                              onPressed:
                                  () {

                                if (isPaused) {

                                  resumeWorkout();

                                } else {

                                  pauseWorkout();
                                }
                              },

                              child:
                                  Text(
                                isPaused
                                    ? 'Resume'
                                    : 'Pause',
                              ),
                            ),
                          ),

                          const SizedBox(
                              width:
                                  14),

                          Expanded(
                            child:
                                ElevatedButton(
                              onPressed:
                                  stopWorkout,

                              style:
                                  ElevatedButton.styleFrom(
                                backgroundColor:
                                    Colors.redAccent,
                              ),

                              child:
                                  const Text(
                                'Stop',
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

              const SizedBox(
                  height: 30),

// 🌸 GOAL SECTION
Text(
  'Choose Your Goal ✨',
  style: AppTextStyles.subHeading,
),

const SizedBox(height: 18),

SizedBox(
  height: 330,

  child: ListView(
    scrollDirection: Axis.horizontal,

    primary: false,

    physics:
        const BouncingScrollPhysics(),

    clipBehavior: Clip.none,

    padding: const EdgeInsets.only(bottom: 16),

    children: [

        goalCard(
          '🔥',
          'Fat Burn',
          'Burn calories and support weight loss goals.',
          Colors.orangeAccent,
        ),

        goalCard(
          '🍑',
          'Body Toning',
          'Shape your body and improve muscle tone beautifully.',
          Colors.pinkAccent,
        ),

        goalCard(
          '🧘',
          'Relax & Stretch',
          'Reduce stress and improve flexibility and recovery.',
          Colors.purpleAccent,
        ),

        goalCard(
          '💪',
          'Strength & Endurance',
          'Build stamina, strength, and body endurance.',
          Colors.blueAccent,
        ),

        goalCard(
          '❤️',
          'Healthy Lifestyle',
          'Light daily movement for healthier everyday habits.',
          Colors.redAccent,
        ),

        goalCard(
          '✨',
          'Core & Abs',
          'Focus on waist goals and stronger core muscles.',
          Colors.deepPurpleAccent,
        ),

        goalCard(
          '🍃',
          'Low Impact',
          'Gentle workouts perfect for beginners and recovery days.',
          Colors.green,
        ),

        goalCard(
          '💃',
          'Dance & Fun',
          'Fun workouts to keep movement exciting and enjoyable.',
          Colors.pink,
        ),

        goalCard(
          '🌙',
          'Night Reset',
          'Relaxing night workouts to calm your body before sleep.',
          Colors.indigo,
        ),

        goalCard(
          '☀️',
          'Morning Energy',
          'Boost your mood and energy for a productive morning.',
          Colors.amber,
        ),

        goalCard(
          '🧠',
          'Mind & Wellness',
          'Support mindfulness, calmness, and mental wellness.',
          Colors.teal,
        ),

        goalCard(
          '🍗',
          'Full Body Challenge',
          'Intense total body workouts for maximum calorie burn.',
          Colors.deepOrange,
        ),
      ],
    ),
  ),

const SizedBox(height: 30),

// 🌸 CATEGORY FILTER
SizedBox(
  height: 65,

  child: ListView(
    scrollDirection: Axis.horizontal,

    primary: false,

    physics:
        const BouncingScrollPhysics(),

    clipBehavior: Clip.none,

    children: [

        categoryChip('All'),

        categoryChip('Fat Burn'),

        categoryChip('Body Toning'),

        categoryChip('Relax & Stretch'),

        categoryChip('Strength & Endurance'),

        categoryChip('Healthy Lifestyle'),

        categoryChip('Core & Abs'),

        categoryChip('Low Impact'),

        categoryChip('Dance & Fun'),

        categoryChip('Night Reset'),

        categoryChip('Morning Energy'),

        categoryChip('Mind & Wellness'),

        categoryChip('Full Body Challenge'),
      ],
    ),
  ),

const SizedBox(height: 35),

              // 🌸 WORKOUT LIST
              Text(
                'Workout Categories',

                style:
                    AppTextStyles
                        .subHeading,
              ),

              const SizedBox(
                  height: 18),

              ...filteredWorkouts.map(
                (workout) {

                  return workoutCard(
                    emoji:
                        workout['emoji'],

                    title:
                        workout['title'],

                    category:
                        workout[
                            'category'],

                    duration:
                        workout[
                            'duration'],

                    calories:
                        workout[
                            'calories'],

                    difficulty:
                        workout[
                            'difficulty'],

                    focus:
                        workout[
                            'focus'],

                    energy:
                        workout[
                            'energy'],
                  );
                },
              ),

              const SizedBox(
                  height: 35),

              // 🌸 HISTORY
              Text(
                'Workout History',

                style:
                    AppTextStyles
                        .subHeading,
              ),

              const SizedBox(
                  height: 18),

              Container(
                width:
                    double.infinity,

                padding:
                    const EdgeInsets
                        .all(22),

                decoration:
                    BoxDecoration(
                  color:
                      Colors.white,

                  borderRadius:
                      BorderRadius
                          .circular(
                              28),
                ),

                child:
                    workoutHistory
                            .isEmpty

                        ? const Center(
                            child: Text(
                              'No workout history yet',
                            ),
                          )

                        : Column(
                            children: () {
                              // Reversed list
                              final reversedList = workoutHistory.reversed.toList();
                              return List.generate(reversedList.length, (i) {
                                final originalIndex = workoutHistory.length - 1 - i;
                                final workout = reversedList[i];
                                
                                return Container(
                                  margin: const EdgeInsets.only(bottom: 14),
                                  padding: const EdgeInsets.all(14),
                                  decoration: BoxDecoration(
                                    color: AppColors.cream,
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: Row(
                                    children: [
                                      Text(
                                        workout['emoji'] ?? '🏋️',
                                        style: const TextStyle(fontSize: 24),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              workout['title'],
                                              style: AppTextStyles.body.copyWith(
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              '${workout['category']} • ${workout['duration']} mins',
                                              style: AppTextStyles.body.copyWith(
                                                color: Colors.grey,
                                                fontSize: 13,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Text(
                                        '${workout['calories']} kcal',
                                        style: AppTextStyles.body.copyWith(
                                          fontWeight: FontWeight.w600,
                                          fontSize: 13,
                                        ),
                                      ),
                                      // ✏️ EDIT & 🗑️ DELETE BUTTONS
                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          IconButton(
                                            padding: const EdgeInsets.all(4),
                                            constraints: const BoxConstraints(),
                                            icon: const Icon(Icons.edit_rounded, color: AppColors.primaryPink, size: 20),
                                            onPressed: () => _showEditWorkoutDialog(originalIndex),
                                          ),
                                          IconButton(
                                            padding: const EdgeInsets.all(4),
                                            constraints: const BoxConstraints(),
                                            icon: const Icon(Icons.delete_rounded, color: Colors.redAccent, size: 20),
                                            onPressed: () => _deleteWorkoutHistory(originalIndex),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                );
                              });
                            }(),
                          ),
              ),

              const SizedBox(
                  height: 140),
            ],
          ),
        ),
      ),
    );
  }

  // 🌸 SUMMARY
  Widget summaryItem(
    String emoji,
    String value,
    String label,
  ) {

    return Column(
      children: [

        Text(
          emoji,

          style:
              const TextStyle(
            fontSize: 28,
          ),
        ),

        const SizedBox(
            height: 10),

        Text(
          value,

          style:
              AppTextStyles
                  .subHeading
                  .copyWith(
            color:
                Colors.white,
          ),
        ),

        Text(
          label,

          style:
              AppTextStyles
                  .body
                  .copyWith(
            color:
                Colors.white,
          ),
        ),
      ],
    );
  }

  // 🌸 GOAL CARD
Widget goalCard(
  String emoji,
  String title,
  String description,
  Color color,
) {

  return GestureDetector(
    onTap: () {

      setState(() {
        selectedCategory = title;
      });
    },

    child: Container(
      width: 290,

      margin: const EdgeInsets.only(right: 18),

      padding: const EdgeInsets.all(24),

      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,

          colors: [

            color.withOpacity(0.95),
            color.withOpacity(0.65),
          ],
        ),

        borderRadius: BorderRadius.circular(32),

        boxShadow: [

          BoxShadow(
            color: color.withOpacity(0.25),

            blurRadius: 16,

            offset: const Offset(0, 8),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        mainAxisAlignment: MainAxisAlignment.start,

        children: [

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              Text(
                emoji,
                style: const TextStyle(fontSize: 50),
              ),

              const SizedBox(height: 18),

              Text(
                title,

                style: AppTextStyles.subHeading.copyWith(
                  color: Colors.white,
                  fontSize: 22,
                ),
              ),

              const SizedBox(height: 14),

              Text(
                description,

                maxLines: 3,

                overflow: TextOverflow.ellipsis,

                style: AppTextStyles.body.copyWith(
                  color: Colors.white,
                  height: 1.5,
                  fontSize: 14,
                ),
              ),
            ],
          ),

          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 10,
            ),

            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.22),

              borderRadius: BorderRadius.circular(18),
            ),

            child: const Text(
              'Tap to Explore ✨',

              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}

  // 🌸 CATEGORY CHIP
  Widget categoryChip(
    String title,
  ) {

    bool isSelected =
        selectedCategory ==
            title;

    return GestureDetector(
      onTap: () {

        setState(() {

          selectedCategory =
              title;
        });
      },

      child: Container(
        margin:
            const EdgeInsets.only(
                right: 12),

        padding:
            const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 12,
        ),

        decoration:
            BoxDecoration(
          color: isSelected

              ? AppColors
                  .primaryPink

              : Colors.white,

          borderRadius:
              BorderRadius.circular(
                  18),
        ),

        child: Center(
          child: Text(
            title,

            style:
                TextStyle(
              color: isSelected

                  ? Colors.white

                  : Colors.black,

              fontWeight:
                  FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  // 🌸 WORKOUT CARD
  Widget workoutCard({
    required String emoji,
    required String title,
    required String category,
    required int duration,
    required int calories,
    required String difficulty,
    required String focus,
    required String energy,
  }) {

    return Container(
      margin:
          const EdgeInsets.only(
              bottom: 20),

      padding:
          const EdgeInsets.all(
              22),

      decoration:
          BoxDecoration(
        color:
            Colors.white,

        borderRadius:
            BorderRadius.circular(
                30),
      ),

      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment
                .start,

        children: [

          Row(
            children: [

              Container(
                height: 70,
                width: 70,

                decoration:
                    BoxDecoration(
                  gradient:
                      LinearGradient(
                    colors: [

                      AppColors
                          .softPink,

                      AppColors
                          .lavender,
                    ],
                  ),

                  borderRadius:
                      BorderRadius.circular(
                          22),
                ),

                child: Center(
                  child: Text(
                    emoji,

                    style:
                        const TextStyle(
                      fontSize: 34,
                    ),
                  ),
                ),
              ),

              const SizedBox(
                  width: 18),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,

                  children: [

                    Text(
                      title,

                      style:
                          AppTextStyles
                              .subHeading,
                    ),

                    const SizedBox(
                        height: 6),

                    Text(
                      category,

                      style:
                          AppTextStyles
                              .body
                              .copyWith(
                        color:
                            Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(
              height: 22),

          Wrap(
            spacing: 10,
            runSpacing: 10,

            children: [

              infoTag(
                '⏱️ $duration min',
              ),

              infoTag(
                '🔥 $calories kcal',
              ),

              infoTag(
                '⚡ $energy',
              ),

              infoTag(
                '🎯 $focus',
              ),

              infoTag(
                '💖 $difficulty',
              ),
            ],
          ),

          const SizedBox(
              height: 24),

          SizedBox(
            width:
                double.infinity,

            child:
                ElevatedButton(
              onPressed: () {

                startWorkout(
                  title:
                      title,

                  duration:
                      duration,

                  calories:
                      calories,

                  category:
                      category,
                  
                  emoji: emoji,
                  
                  difficulty: difficulty,
                );
              },

              style:
                  ElevatedButton.styleFrom(
                backgroundColor:
                    AppColors.primaryPink,

                padding:
                    const EdgeInsets.symmetric(
                  vertical: 16,
                ),

                shape:
                    RoundedRectangleBorder(
                  borderRadius:
                      BorderRadius.circular(
                          18),
                ),
              ),

              child:
                  const Text(
                'Start Workout',

                style:
                    TextStyle(
                  color:
                      Colors.white,

                  fontWeight:
                      FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 🌸 INFO TAG
  Widget infoTag(
    String text,
  ) {

    return Container(
      padding:
          const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 10,
      ),

      decoration:
          BoxDecoration(
        color:
            AppColors.softPink,

        borderRadius:
            BorderRadius.circular(
                18),
      ),

      child: Text(
        text,

        style:
            AppTextStyles
                .body
                .copyWith(
          fontSize: 12,

          color: AppColors
              .primaryPink,

          fontWeight:
              FontWeight.bold,
        ),
      ),
    );
  }
}