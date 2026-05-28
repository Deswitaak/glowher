import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:provider/provider.dart';

import '../../constants/colors.dart';
import '../../constants/text_styles.dart';

import '../../providers/hydration_provider.dart';
import '../../providers/meal_provider.dart';
import '../../providers/workout_provider.dart';
import '../../providers/bmi_provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {

    // 🌸 PROVIDERS
    final hydrationProvider =
        Provider.of<HydrationProvider>(
      context,
    );

    final mealProvider =
        Provider.of<MealProvider>(
      context,
    );

    final workoutProvider =
        Provider.of<WorkoutProvider>(
      context,
    );

    final bmiProvider =
        Provider.of<BMIProvider>(
      context,
    );

    // 🌸 HYDRATION
    final hydration =
        hydrationProvider
            .hydration;

    double currentWater =
        hydration.currentWater;

    double waterGoal =
        hydration.dailyGoal;

    double hydrationProgress =
        waterGoal == 0
            ? 0
            : currentWater /
                waterGoal;

    // 🌸 MEALS
    double currentCalories =
        mealProvider
            .currentCalories;

    double calorieGoal =
        mealProvider
            .calorieGoal;

    double mealProgress =
        calorieGoal == 0
            ? 0
            : currentCalories /
                calorieGoal;

    // 🌸 WORKOUT
    int totalWorkoutMinutes =
        workoutProvider
            .totalWorkoutMinutes;

    int totalCaloriesBurned =
        workoutProvider
            .totalCaloriesBurned;

    // 🌸 BMI
    final bmi =
        bmiProvider.bmiData;

    return Scaffold(
      backgroundColor:
          AppColors.cream,

      body: SafeArea(
        child:
            SingleChildScrollView(

          padding:
              const EdgeInsets.all(
                  20),

          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment
                    .start,

            children: [

              // 🌸 HEADER
              Row(
                mainAxisAlignment:
                    MainAxisAlignment
                        .spaceBetween,

                children: [

                  // 🌸 LEFT HEADER
                  Column(
                    crossAxisAlignment:
                        CrossAxisAlignment
                            .start,

                    children: [

                      Image.asset(
                        'assets/icons/logo.png',
                        height: 55,
                      ),

                      const SizedBox(
                          height:
                              10),

                      Text(
                        'Hi, Bella! 👋',

                        style:
                            AppTextStyles
                                .heading
                                .copyWith(
                          fontSize:
                              26,
                        ),
                      ),

                      const SizedBox(
                          height:
                              6),

                      Text(
                        "Let's take care of your\nhealth today",

                        style:
                            AppTextStyles
                                .body
                                .copyWith(
                          height:
                              1.6,

                          color:
                              AppColors
                                  .textDark
                                  .withValues(
                            alpha: 0.6,
                          ),
                        ),
                      ),
                    ],
                  ),

                  // 🌸 RIGHT HEADER
                  Row(
                    children: [

                      Stack(
                        children: [

                          Container(
                            padding:
                                const EdgeInsets
                                    .all(
                                        10),

                            decoration:
                                BoxDecoration(
                              color:
                                  Colors
                                      .white,

                              borderRadius:
                                  BorderRadius.circular(
                                      16),
                            ),

                            child:
                                const Icon(
                              Icons
                                  .notifications_none_rounded,

                              color:
                                  AppColors
                                      .textDark,
                            ),
                          ),

                          Positioned(
                            right: 10,
                            top: 10,

                            child:
                                Container(
                              height:
                                  10,

                              width:
                                  10,

                              decoration:
                                  const BoxDecoration(
                                color:
                                    Colors
                                        .pink,

                                shape:
                                    BoxShape.circle,
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(
                          width:
                              12),

                      const CircleAvatar(
                        radius:
                            24,

                        backgroundImage:
                            AssetImage(
                          'assets/images/dashboard_girl.png',
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(
                  height: 28),

              // 🌸 MOTIVATION CARD
              Container(
                padding:
                    const EdgeInsets
                        .all(20),

                decoration:
                    BoxDecoration(
                  gradient:
                      LinearGradient(
                    colors: [

                      AppColors
                          .softPink,

                      AppColors
                          .lavender
                          .withValues(
                        alpha: 0.3,
                      ),
                    ],
                  ),

                  borderRadius:
                      BorderRadius
                          .circular(
                              24),
                ),

                child: Row(
                  mainAxisAlignment:
                      MainAxisAlignment
                          .spaceBetween,

                  children: [

                    Expanded(
                      child: Text(
                        'Small habits today,\nglowing skin tomorrow ✨',

                        style:
                            AppTextStyles
                                .subHeading
                                .copyWith(
                          fontSize:
                              17,

                          height:
                              1.5,
                        ),
                      ),
                    ),

                    const Text(
                      '🌸',

                      style:
                          TextStyle(
                        fontSize:
                            38,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(
                  height: 28),

              // 🌸 BMI INPUT
              Container(
                width: double.infinity,

                padding:
                    const EdgeInsets.all(22),

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius:
                      BorderRadius.circular(30),
                ),

                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,

                  children: [

                    Text(
                      'BMI Calculator ✨',

                      style:
                          AppTextStyles.subHeading,
                    ),

                    const SizedBox(height: 18),

                    TextField(
                      keyboardType:
                          TextInputType.number,

                      onChanged: (value) {
                        bmiProvider.tempHeight =
                            double.tryParse(
                          value,
                        ) ??
                            0;
                      },

                      decoration:
                          InputDecoration(
                        hintText:
                            'Height (cm)',

                        filled: true,

                        fillColor:
                            AppColors.softPink,

                        border:
                            OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(
                                  20),

                          borderSide:
                              BorderSide.none,
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    TextField(
                      keyboardType:
                          TextInputType.number,

                      onChanged: (value) {
                        bmiProvider.tempWeight =
                            double.tryParse(
                          value,
                        ) ??
                            0;
                      },

                      decoration:
                          InputDecoration(
                        hintText:
                            'Weight (kg)',

                        filled: true,

                        fillColor:
                            AppColors.softPink,

                        border:
                            OutlineInputBorder(
                          borderRadius:
                              BorderRadius.circular(
                                  20),

                          borderSide:
                              BorderSide.none,
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    SizedBox(
                      width: double.infinity,

                      child: ElevatedButton(
                        onPressed: () {
                          bmiProvider.calculateBMI(
                            weight:
                                bmiProvider
                                    .tempWeight,

                            height:
                                bmiProvider
                                    .tempHeight,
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

                        child: const Text(
                          'Calculate BMI',

                          style: TextStyle(
                            color: Colors.white,

                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(
                  height: 28),

              // 🌸 BMI CARD
              if (bmi != null)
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
                        BorderRadius.circular(
                            30),
                  ),

                  child:
                      Row(
                    children: [

                      CircularPercentIndicator(
                        radius: 45,

                        lineWidth: 10,

                        percent:
                            (bmi.bmi /
                                    40)
                                .clamp(
                          0.0,
                          1.0,
                        ),

                        progressColor:
                            AppColors
                                .primaryPink,

                        backgroundColor:
                            AppColors
                                .softPink,

                        center: Text(
                          bmi.bmi
                              .toStringAsFixed(
                                  1),

                          style:
                              AppTextStyles
                                  .body
                                  .copyWith(
                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),
                      ),

                      const SizedBox(
                          width:
                              20),

                      Expanded(
                        child:
                            Column(
                          crossAxisAlignment:
                              CrossAxisAlignment
                                  .start,

                          children: [

                            Text(
                              'BMI Status ✨',

                              style:
                                  AppTextStyles.subHeading,
                            ),

                            const SizedBox(
                                height:
                                    8),

                            Text(
                              bmi.status,

                              style:
                                  AppTextStyles.heading.copyWith(
                                fontSize:
                                    28,
                              ),
                            ),

                            const SizedBox(
                                height:
                                    6),

                            Text(
                              'Healthy wellness starts from balance 💖',

                              style:
                                  AppTextStyles.body.copyWith(
                                color:
                                    Colors.grey,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

              const SizedBox(
                  height: 28),

              // 🌸 TODAY OVERVIEW
              Text(
                "Today's Overview",

                style:
                    AppTextStyles
                        .subHeading,
              ),

              const SizedBox(
                  height: 18),

              // 🌸 FIRST ROW
              Row(
                children: [

                  // 🌸 HYDRATION
                  Expanded(
                    child:
                        overviewCard(

                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment
                                .start,

                        children: [

                          Text(
                            'Hydration',

                            style:
                                AppTextStyles.body.copyWith(
                              fontWeight:
                                  FontWeight.w600,
                            ),
                          ),

                          const SizedBox(
                              height:
                                  18),

                          Row(
                            mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,

                            children: [

                              Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,

                                children: [

                                  Text(
                                    currentWater
                                        .toStringAsFixed(
                                            1),

                                    style:
                                        AppTextStyles.heading.copyWith(
                                      fontSize:
                                          28,
                                    ),
                                  ),

                                  Text(
                                    '/ ${waterGoal.toStringAsFixed(1)} L',

                                    style:
                                        AppTextStyles.body.copyWith(
                                      color:
                                          Colors.grey,
                                    ),
                                  ),
                                ],
                              ),

                              CircularPercentIndicator(
                                radius:
                                    35,

                                lineWidth:
                                    7,

                                percent:
                                    hydrationProgress.clamp(
                                  0.0,
                                  1.0,
                                ),

                                animation:
                                    true,

                                circularStrokeCap:
                                    CircularStrokeCap.round,

                                progressColor:
                                    const Color(
                                  0xFF8E97FD,
                                ),

                                backgroundColor:
                                    AppColors.softPink,

                                center:
                                    Text(
                                  '${(hydrationProgress * 100).toInt()}%',

                                  style:
                                      AppTextStyles.body.copyWith(
                                    fontWeight:
                                        FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(
                      width:
                          16),

                  // 🌸 MEALS
                  Expanded(
                    child:
                        overviewCard(

                      pink: true,

                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment
                                .start,

                        children: [

                          Text(
                            'Meals',

                            style:
                                AppTextStyles.body.copyWith(
                              fontWeight:
                                  FontWeight.w600,
                            ),
                          ),

                          const SizedBox(
                              height:
                                  18),

                          Text(
                            currentCalories
                                .toInt()
                                .toString(),

                            style:
                                AppTextStyles.heading.copyWith(
                              fontSize:
                                  30,
                            ),
                          ),

                          Text(
                            '/ ${calorieGoal.toInt()} kcal',

                            style:
                                AppTextStyles.body.copyWith(
                              color:
                                  Colors.grey,
                            ),
                          ),

                          const SizedBox(
                              height:
                                  10),

                          Align(
                            alignment:
                                Alignment.bottomRight,

                            child:
                                Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.end,

                              children: [

                                const Text(
                                  '🥗',

                                  style:
                                      TextStyle(
                                    fontSize:
                                        38,
                                  ),
                                ),

                                Text(
                                  '${(mealProgress * 100).toInt()}%',

                                  style:
                                      AppTextStyles.body.copyWith(
                                    color:
                                        Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(
                  height: 16),

              // 🌸 SECOND ROW
              Row(
                children: [

                  // 🌸 WORKOUT
                  Expanded(
                    child:
                        overviewCard(

                      purple: true,

                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment
                                .start,

                        children: [

                          Text(
                            'Workout',

                            style:
                                AppTextStyles.body.copyWith(
                              fontWeight:
                                  FontWeight.w600,
                            ),
                          ),

                          const SizedBox(
                              height:
                                  14),

                          Text(
                            '$totalWorkoutMinutes',

                            style:
                                AppTextStyles.heading.copyWith(
                              fontSize:
                                  28,
                            ),
                          ),

                          Text(
                            'minutes',

                            style:
                                AppTextStyles.body.copyWith(
                              color:
                                  Colors.grey,
                            ),
                          ),

                          const SizedBox(
                              height:
                                  10),

                          Align(
                            alignment:
                                Alignment.bottomRight,

                            child:
                                Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.end,

                              children: [

                                const Text(
                                  '🏋️',

                                  style:
                                      TextStyle(
                                    fontSize:
                                        38,
                                  ),
                                ),

                                Text(
                                  '$totalCaloriesBurned kcal',

                                  style:
                                      AppTextStyles.body.copyWith(
                                    color:
                                        Colors.grey,

                                    fontSize:
                                        11,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(
                      width:
                          16),

                  // 🌸 STREAK
                  Expanded(
                    child:
                        overviewCard(

                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment
                                .start,

                        children: [

                          Text(
                            'Consistency',

                            style:
                                AppTextStyles.body.copyWith(
                              fontWeight:
                                  FontWeight.w600,
                            ),
                          ),

                          const SizedBox(
                              height:
                                  14),

                          Text(
                            '${workoutProvider.completedWorkouts}',

                            style:
                                AppTextStyles.heading.copyWith(
                              fontSize:
                                  28,
                            ),
                          ),

                          Text(
                            'workouts',

                            style:
                                AppTextStyles.body.copyWith(
                              color:
                                  Colors.grey,
                            ),
                          ),

                          const SizedBox(
                              height:
                                  10),

                          const Align(
                            alignment:
                                Alignment.bottomRight,

                            child:
                                Text(
                              '🔥',

                              style:
                                  TextStyle(
                                fontSize:
                                    38,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(
                  height: 30),

              // 🌸 TODAY GOALS
              Text(
                "Today's Goals",

                style:
                    AppTextStyles
                        .subHeading,
              ),

              const SizedBox(
                  height: 18),

              goalTile(
                icon: '💧',

                title:
                    'Drink Water Goal',

                progress:
                    hydrationProgress,

                color:
                    const Color(
                  0xFF8E97FD,
                ),

                percent:
                    '${(hydrationProgress * 100).toInt()}%',
              ),

              const SizedBox(
                  height: 16),

              goalTile(
                icon: '🥗',

                title:
                    'Calorie Goal',

                progress:
                    mealProgress,

                color:
                    const Color(
                  0xFFFF8FAB,
                ),

                percent:
                    '${(mealProgress * 100).toInt()}%',
              ),

              const SizedBox(
                  height: 16),

              goalTile(
                icon: '🏋️',

                title:
                    'Workout Progress',

                progress:
                    workoutProvider.completedWorkouts == 0
                        ? 0
                        : (workoutProvider.completedWorkouts / 5)
                            .clamp(
                            0.0,
                            1.0,
                          ),

                color:
                    const Color(
                  0xFFFFB4A2,
                ),

                percent:
                    '${((workoutProvider.completedWorkouts / 5) * 100).toInt()}%',
              ),

              const SizedBox(
                  height: 30),

              // 🌸 WEEKLY SUMMARY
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
                          .softPink,

                      AppColors
                          .lavender
                          .withValues(
                        alpha: 0.25,
                      ),
                    ],
                  ),

                  borderRadius:
                      BorderRadius
                          .circular(
                              30),
                ),

                child:
                    Column(
                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,

                  children: [

                    Text(
                      'Weekly Wellness ✨',

                      style:
                          AppTextStyles
                              .subHeading,
                    ),

                    const SizedBox(
                        height:
                            20),

                    weeklyTile(
                      emoji:
                          '💧',

                      title:
                          'Hydration',

                      value:
                          '${currentWater.toStringAsFixed(1)} L',
                    ),

                    const SizedBox(
                        height:
                            16),

                    weeklyTile(
                      emoji:
                          '🥗',

                      title:
                          'Calories',

                      value:
                          '${currentCalories.toInt()} kcal',
                    ),

                    const SizedBox(
                        height:
                            16),

                    weeklyTile(
                      emoji:
                          '🏋️',

                      title:
                          'Workout',

                      value:
                          '$totalWorkoutMinutes mins',
                    ),
                  ],
                ),
              ),

              const SizedBox(
                  height: 120),
            ],
          ),
        ),
      ),
    );
  }

  // 🌸 OVERVIEW CARD
  Widget overviewCard({

    required Widget child,

    bool pink = false,

    bool purple = false,
  }) {

    return Container(
      padding:
          const EdgeInsets.all(
              18),

      decoration:
          BoxDecoration(
        color: pink

            ? const Color(
                0xFFFFF0F3)

            : purple

                ? const Color(
                    0xFFF3EEFF)

                : Colors.white,

        borderRadius:
            BorderRadius.circular(
                24),

        border: Border.all(
          color:
              Colors.pink
                  .withValues(
            alpha: 0.08,
          ),
        ),
      ),

      child: child,
    );
  }

  // 🌸 GOAL TILE
  Widget goalTile({

    required String icon,

    required String title,

    required double progress,

    required Color color,

    required String percent,
  }) {

    return Column(
      children: [

        Row(
          children: [

            Text(
              icon,

              style:
                  const TextStyle(
                fontSize: 20,
              ),
            ),

            const SizedBox(
                width: 12),

            Expanded(
              child: Text(
                title,

                style:
                    AppTextStyles
                        .body
                        .copyWith(
                  fontWeight:
                      FontWeight.w600,
                ),
              ),
            ),

            Text(
              percent,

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

        const SizedBox(
            height: 10),

        ClipRRect(
          borderRadius:
              BorderRadius.circular(
                  20),

          child:
              LinearProgressIndicator(

            value:
                progress,

            minHeight:
                8,

            backgroundColor:
                color.withValues(
              alpha: 0.15,
            ),

            valueColor:
                AlwaysStoppedAnimation(
              color,
            ),
          ),
        ),
      ],
    );
  }

  // 🌸 WEEKLY TILE
  Widget weeklyTile({

    required String emoji,

    required String title,

    required String value,
  }) {

    return Row(
      children: [

        Text(
          emoji,

          style:
              const TextStyle(
            fontSize: 24,
          ),
        ),

        const SizedBox(
            width: 14),

        Expanded(
          child: Text(
            title,

            style:
                AppTextStyles.body,
          ),
        ),

        Text(
          value,

          style:
              AppTextStyles.body
                  .copyWith(
            fontWeight:
                FontWeight.bold,
          ),
        ),
      ],
    );
  }
}