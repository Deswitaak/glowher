import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../constants/colors.dart';
import '../../constants/text_styles.dart';

import '../../providers/hydration_provider.dart';
import '../../providers/meal_provider.dart';
import '../../providers/workout_provider.dart';

import '../../screens/tips/skin_health_screen.dart';

class TipsScreen extends StatefulWidget {
  const TipsScreen({super.key});

  @override
  State<TipsScreen> createState() =>
      _TipsScreenState();
}

class _TipsScreenState
    extends State<TipsScreen> {

  String selectedCategory = 'All';

  Map<int, bool> expandedCards = {};

  final List<String> quotes = [

    'You deserve rest too 💖',

    'Small healthy habits create big results ✨',

    'Progress, not perfection 🌸',

    'Take care of yourself first 🤍',

    'Healthy mind, healthy body 🧠',
  ];

  // 🌸 SMART PERSONALIZED MESSAGE
  String personalizedWellnessMessage({

    required double waterIntake,

    required double waterGoal,

    required double totalCalories,

    required double calorieGoal,

    required int totalWorkouts,
  }) {

    // 💧 HYDRATION
    if (waterGoal > 0 &&
        waterIntake <
            waterGoal * 0.5) {

      return
          '💧 Your hydration looks low today. Try drinking more water.';
    }

    // 🥗 NUTRITION
    if (calorieGoal > 0 &&
        totalCalories <
            calorieGoal * 0.6) {

      return
          '🥗 Your nutrition intake may be too low today.';
    }

    // 💪 WORKOUT
    if (totalWorkouts == 0) {

      return
          '💪 Try adding light movement or stretching today.';
    }

    // ✨ GOOD
    return
        '✨ You are maintaining healthy wellness habits today!';
  }

  // 🌸 FINAL ADVANCED TIPS DATA
  final List<Map<String, dynamic>>
      tips = [

    // 💧 HYDRATION
    {
      'emoji': '💧',

      'title':
          'Signs of Dehydration',

      'category':
          'Hydration',

      'time':
          '4 min read',

      'description':
          'Your body may need more water if you often feel tired or dizzy.',

      'details': [

        'Headaches and dizziness',

        'Dry lips and dry skin',

        'Dark yellow urine',

        'Low energy and poor focus',

        'Feeling thirsty frequently',
      ],

      'tip':
          'Drink water right after waking up ✨',
    },

    {
      'emoji': '✨',

      'title':
          'Best Time to Drink Water',

      'category':
          'Hydration',

      'time':
          '3 min read',

      'description':
          'Drinking water at the right time improves hydration and digestion.',

      'details': [

        'After waking up',

        'Before meals',

        'After workouts',

        'During hot weather',

        'Before sleeping (small amount)',
      ],

      'tip':
          'Keep a water bottle near you 💖',
    },

    {
      'emoji': '🥗',

      'title':
          'Balanced Meal Guide',

      'category':
          'Nutrition',

      'time':
          '5 min read',

      'description':
          'Balanced meals help improve energy, hormones, and overall wellness.',

      'details': [

        'Protein for muscles and recovery',

        'Healthy carbs for energy',

        'Fiber for digestion',

        'Healthy fats for hormones',

        'Vegetables for vitamins',
      ],

      'tip':
          'Add protein to every meal 🍳',
    },

    {
      'emoji': '💪',

      'title':
          'Recovery Days Matter',

      'category':
          'Workout',

      'time':
          '4 min read',

      'description':
          'Your muscles need recovery to grow stronger and prevent burnout.',

      'details': [

        'Rest reduces injury risk',

        'Recovery improves performance',

        'Sleep supports muscle repair',

        'Stretching helps recovery',

        'Overtraining causes fatigue',
      ],

      'tip':
          'Resting is productive too 🤍',
    },

    {
      'emoji': '🌙',

      'title':
          'Why Sleep Matters',

      'category':
          'Sleep',

      'time':
          '5 min read',

      'description':
          'Sleep is important for hormones, skin health, and energy.',

      'details': [

        'Sleep repairs the body',

        'Supports glowing skin',

        'Improves focus and memory',

        'Reduces stress',

        'Balances hunger hormones',
      ],

      'tip':
          'Try sleeping before 11 PM 🌙',
    },

    {
      'emoji': '🧠',

      'title':
          'Overthinking Tips',

      'category':
          'Mental Health',

      'time':
          '4 min read',

      'description':
          'Grounding techniques help calm anxious and racing thoughts.',

      'details': [

        'Take deep breaths',

        'Focus on your surroundings',

        'Write your thoughts down',

        'Reduce doomscrolling',

        'Rest your mind regularly',
      ],

      'tip':
          'Breathe slowly for 30 seconds 🌿',
    },

    {
      'emoji': '🌸',

      'title':
          'Self Care Essentials',

      'category':
          'Self Care',

      'time':
          '4 min read',

      'description':
          'Self care helps improve emotional and physical wellbeing.',

      'details': [

        'Take relaxing showers',

        'Journal your thoughts',

        'Practice skincare',

        'Get enough sleep',

        'Spend time offline',
      ],

      'tip':
          'Small self care habits matter ✨',
    },

    {
      'emoji': '✨',

      'title':
          'Glow From Inside',

      'category':
          'Beauty',

      'time':
          '4 min read',

      'description':
          'Healthy habits improve your natural glow and skin health.',

      'details': [

        'Drink enough water',

        'Sleep consistently',

        'Eat fruits and vegetables',

        'Reduce stress levels',

        'Protect your skin barrier',
      ],

      'tip':
          'Beauty starts with healthy habits 💖',
    },
  ];

  @override
  Widget build(BuildContext context) {

    // 🌸 FIREBASE-READY PROVIDERS
    final hydrationProvider =
        Provider.of<
            HydrationProvider>(
      context,
    );

    final mealProvider =
        Provider.of<
            MealProvider>(
      context,
    );

    final workoutProvider =
        Provider.of<
            WorkoutProvider>(
      context,
    );

    // 🌸 TRACKER DATA
    final hydration =
        hydrationProvider
            .hydration;

    double waterIntake =
        hydration.currentWater;

    double waterGoal =
        hydration.dailyGoal;

    double totalCalories =
        mealProvider
            .currentCalories;

    double calorieGoal =
        mealProvider
            .calorieGoal;

    int totalWorkouts =
        workoutProvider
            .completedWorkouts;

    // 🌸 PERSONALIZED MESSAGE
    final smartTip =
        personalizedWellnessMessage(

      waterIntake:
          waterIntake,

      waterGoal:
          waterGoal,

      totalCalories:
          totalCalories,

      calorieGoal:
          calorieGoal,

      totalWorkouts:
          totalWorkouts,
    );

    // 🌸 FILTERED TIPS
    List<Map<String, dynamic>>
        filteredTips =
        selectedCategory == 'All'

            ? tips

            : tips.where(
                (tip) {

                  return tip[
                          'category'] ==
                      selectedCategory;
                },
              ).toList();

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
              Text(
                'Wellness Tips ✨',

                style:
                    AppTextStyles
                        .heading,
              ),

              const SizedBox(
                  height: 10),

              Text(
                'Daily wellness and self care inspiration 💖',

                style:
                    AppTextStyles
                        .body
                        .copyWith(
                  color:
                      Colors.grey,
                ),
              ),

              const SizedBox(
                  height: 28),

              // 🌸 DAILY QUOTE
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
                              30),
                ),

                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,

                  children: [

                    const Text(
                      'Daily Quote ✨',

                      style: TextStyle(
                        color:
                            Colors.white,

                        fontWeight:
                            FontWeight.bold,

                        fontSize: 18,
                      ),
                    ),

                    const SizedBox(
                        height: 18),

                    Text(
                      quotes[
                          DateTime.now()
                                  .day %
                              quotes.length],

                      style:
                          const TextStyle(
                        color:
                            Colors.white,

                        fontSize: 24,

                        height: 1.5,

                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(
                  height: 24),

              // 🌸 SMART WELLNESS CARD
              Container(
                width:
                    double.infinity,

                padding:
                    const EdgeInsets
                        .all(24),

                decoration:
                    BoxDecoration(
                  color:
                      Colors.white,

                  borderRadius:
                      BorderRadius
                          .circular(
                              30),
                ),

                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,

                  children: [

                    Text(
                      'My Wellness Habits ✨',

                      style:
                          AppTextStyles
                              .subHeading,
                    ),

                    const SizedBox(
                        height: 16),

                    Text(
                      smartTip,

                      style:
                          AppTextStyles
                              .body
                              .copyWith(
                        height: 1.6,
                      ),
                    ),

                    const SizedBox(
                        height: 24),

                    // 🌸 TRACKER STATUS
                    Row(
                      children: [

                        Expanded(
                          child:
                              trackerStatusCard(
                            emoji:
                                '💧',

                            title:
                                'Hydration',

                            value:
                                '${waterIntake.toStringAsFixed(1)}L',
                          ),
                        ),

                        const SizedBox(
                            width:
                                12),

                        Expanded(
                          child:
                              trackerStatusCard(
                            emoji:
                                '🍱',

                            title:
                                'Nutrition',

                            value:
                                '${totalCalories.toInt()} kcal',
                          ),
                        ),

                        const SizedBox(
                            width:
                                12),

                        Expanded(
                          child:
                              trackerStatusCard(
                            emoji:
                                '💪',

                            title:
                                'Workout',

                            value:
                                '$totalWorkouts done',
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(
                  height: 30),

              // 🌸 SKIN HEALTH CARD
              GestureDetector(
                onTap: () {

                  Navigator.push(
                    context,

                    MaterialPageRoute(
                      builder: (_) =>
                          const SkinHealthScreen(),
                    ),
                  );
                },

                child: Container(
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
                        BorderRadius.circular(
                            30),
                  ),

                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment
                            .start,

                    children: [

                      const Text(
                        '✨ Skin Health Guide',

                        style:
                            TextStyle(
                          color:
                              Colors
                                  .white,

                          fontSize:
                              24,

                          fontWeight:
                              FontWeight
                                  .bold,
                        ),
                      ),

                      const SizedBox(
                          height:
                              14),

                      const Text(
                        'Learn how hydration, sleep, nutrition, stress, and healthy habits affect your skin glow naturally 💖',

                        style:
                            TextStyle(
                          color:
                              Colors
                                  .white,

                          height:
                              1.6,

                          fontSize:
                              15,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(
                  height: 30),

              // 🌸 CATEGORY FILTER
              SizedBox(
                height: 60,

                child: ListView(

                  scrollDirection:
                      Axis.horizontal,

                  physics:
                      const BouncingScrollPhysics(),

                  children: [

                    categoryChip(
                        'All'),

                    categoryChip(
                        'Hydration'),

                    categoryChip(
                        'Nutrition'),

                    categoryChip(
                        'Workout'),

                    categoryChip(
                        'Self Care'),

                    categoryChip(
                        'Mental Health'),

                    categoryChip(
                        'Sleep'),

                    categoryChip(
                        'Beauty'),
                  ],
                ),
              ),

              const SizedBox(
                  height: 30),

              // 🌸 TIPS TITLE
              Text(
                'Educational Wellness Tips 💖',

                style:
                    AppTextStyles
                        .subHeading,
              ),

              const SizedBox(
                  height: 18),

              // 🌸 TIPS LIST
              ...filteredTips
                  .asMap()
                  .entries
                  .map(
                (entry) {

                  int index =
                      entry.key;

                  var tip =
                      entry.value;

                  return tipCard(

                    index: index,

                    emoji:
                        tip['emoji'],

                    title:
                        tip['title'],

                    description:
                        tip[
                            'description'],

                    category:
                        tip[
                            'category'],

                    time:
                        tip['time'],

                    details:
                        tip[
                            'details'],

                    tip:
                        tip['tip'],
                  );
                },
              ),

              const SizedBox(
                  height: 120),
            ],
          ),
        ),
      ),
    );
  }

  // 🌸 TRACKER STATUS CARD
  Widget trackerStatusCard({

    required String emoji,

    required String title,

    required String value,
  }) {

    return Container(
      padding:
          const EdgeInsets.all(
              16),

      decoration:
          BoxDecoration(
        color:
            AppColors.softPink,

        borderRadius:
            BorderRadius.circular(
                20),
      ),

      child: Column(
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
            title,

            style:
                const TextStyle(
              fontWeight:
                  FontWeight.bold,

              fontSize: 12,
            ),
          ),

          const SizedBox(
              height: 6),

          Text(
            value,

            textAlign:
                TextAlign.center,

            style:
                const TextStyle(
              fontSize: 11,

              color:
                  Colors.grey,
            ),
          ),
        ],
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
          horizontal: 20,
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

  // 🌸 TIP CARD
  Widget tipCard({

    required int index,

    required String emoji,

    required String title,

    required String description,

    required String category,

    required String time,

    required List details,

    required String tip,
  }) {

    bool isExpanded =
        expandedCards[index] ??
            false;

    return Container(
      margin:
          const EdgeInsets.only(
              bottom: 22),

      padding:
          const EdgeInsets.all(
              24),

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
                height: 74,
                width: 74,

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
                      BorderRadius
                          .circular(
                              24),
                ),

                child: Center(
                  child: Text(
                    emoji,

                    style:
                        const TextStyle(
                      fontSize:
                          36,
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
                        height: 8),

                    Container(
                      padding:
                          const EdgeInsets.symmetric(
                        horizontal:
                            12,
                        vertical: 6,
                      ),

                      decoration:
                          BoxDecoration(
                        color:
                            AppColors
                                .softPink,

                        borderRadius:
                            BorderRadius.circular(
                                14),
                      ),

                      child: Text(
                        '$category • $time',

                        style:
                            TextStyle(
                          color:
                              AppColors
                                  .primaryPink,

                          fontSize:
                              11,

                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(
              height: 22),

          Text(
            description,

            style:
                AppTextStyles.body
                    .copyWith(
              height: 1.7,

              color:
                  Colors.grey[700],
            ),
          ),

          const SizedBox(
              height: 18),

          GestureDetector(
            onTap: () {

              setState(() {

                expandedCards[
                        index] =
                    !isExpanded;
              });
            },

            child: Row(
              children: [

                Text(
                  isExpanded

                      ? 'Show Less'

                      : 'Read More ✨',

                  style:
                      TextStyle(
                    color:
                        AppColors
                            .primaryPink,

                    fontWeight:
                        FontWeight.bold,
                  ),
                ),

                const SizedBox(
                    width: 6),

                Icon(
                  isExpanded

                      ? Icons.keyboard_arrow_up

                      : Icons.keyboard_arrow_down,

                  color:
                      AppColors
                          .primaryPink,
                ),
              ],
            ),
          ),

          if (isExpanded) ...[

            const SizedBox(
                height: 22),

            Container(
              width:
                  double.infinity,

              padding:
                  const EdgeInsets
                      .all(18),

              decoration:
                  BoxDecoration(
                color:
                    AppColors
                        .softPink,

                borderRadius:
                    BorderRadius.circular(
                        22),
              ),

              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment
                        .start,

                children: [

                  const Text(
                    'Why it matters ✨',

                    style:
                        TextStyle(
                      fontWeight:
                          FontWeight.bold,

                      fontSize: 15,
                    ),
                  ),

                  const SizedBox(
                      height: 14),

                  ...details.map(
                    (detail) {

                      return Padding(
                        padding:
                            const EdgeInsets.only(
                          bottom: 10,
                        ),

                        child: Row(
                          crossAxisAlignment:
                              CrossAxisAlignment
                                  .start,

                          children: [

                            const Text(
                              '• ',
                            ),

                            Expanded(
                              child: Text(
                                detail,

                                style:
                                    AppTextStyles
                                        .body,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ).toList(),
                ],
              ),
            ),

            const SizedBox(
                height: 20),

            Container(
              width:
                  double.infinity,

              padding:
                  const EdgeInsets
                      .all(18),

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
                    BorderRadius.circular(
                        22),
              ),

              child: Row(
                children: [

                  const Text(
                    '💖',

                    style:
                        TextStyle(
                      fontSize: 28,
                    ),
                  ),

                  const SizedBox(
                      width: 14),

                  Expanded(
                    child: Text(
                      tip,

                      style:
                          const TextStyle(
                        color:
                            Colors.white,

                        fontWeight:
                            FontWeight.bold,

                        height: 1.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}