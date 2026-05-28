
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../providers/wellness_provider.dart';
import '../../constants/colors.dart';
import '../../constants/text_styles.dart';

class ProfileScreen
    extends StatelessWidget {

  const ProfileScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    final provider =
    Provider.of<WellnessProvider>(
      context,
    );

    final user =
    provider.user;

    // 🌸 DUMMY DATA
    double glowScore = (

  (
    user.waterIntake /
    user.waterGoal
  ) +

  (
    user.calories /
    user.calorieGoal
  ) +

  (
    user.sleepHours / 8
  ) +

  (
    user.workouts / 5
  )

) / 4 * 100;

    double waterProgress = user.waterIntake;

    int calories = user.calories;

    int workouts = user.workouts;

    double sleepHours = user.sleepHours;

    return Scaffold(
      backgroundColor:
          AppColors.cream,

      body: SafeArea(
        child: SingleChildScrollView(
          padding:
              const EdgeInsets.all(
                  20),

          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment
                    .start,

            children: [

              // 🌸 HEADER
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
                              32),
                ),

                child: Column(
                  children: [

                    CircleAvatar(
                      radius: 45,

                      backgroundColor:
                          Colors.white,

                      child: Icon(
                        Icons.person,

                        size: 50,

                        color:
                            AppColors
                                .primaryPink,
                      ),
                    ),

                    const SizedBox(
                        height: 18),

                    const Text(
                      'Ayu ✨',

                      style: TextStyle(
                        color:
                            Colors.white,

                        fontSize: 28,

                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    const SizedBox(
                        height: 8),

                    const Text(
                      'Glow & Healthy Lifestyle',

                      style: TextStyle(
                        color:
                            Colors.white70,

                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(
                  height: 30),

              // 🌸 GLOW SCORE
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

                  boxShadow: [

                    BoxShadow(
                      color: Colors
                          .black
                          .withOpacity(
                              0.04),

                      blurRadius:
                          12,

                      offset:
                          const Offset(
                              0, 6),
                    ),
                  ],
                ),

                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,

                  children: [

                    Text(
                      'Glow Score ✨',

                      style:
                          AppTextStyles
                              .subHeading,
                    ),

                    const SizedBox(
                        height: 24),

                    Center(
                      child: Stack(
                        alignment:
                            Alignment
                                .center,

                        children: [

                          SizedBox(
                            height: 140,
                            width: 140,

                            child:
                                CircularProgressIndicator(
                              value:
                                  glowScore /
                                      100,

                              strokeWidth:
                                  12,

                              backgroundColor:
                                  AppColors
                                      .softPink,

                              color:
                                  AppColors
                                      .primaryPink,
                            ),
                          ),

                          Column(
                            children: [

                              Text(
                                '${glowScore.toInt()}%',

                                style:
                                    const TextStyle(
                                  fontSize:
                                      34,

                                  fontWeight:
                                      FontWeight.bold,
                                ),
                              ),

                              const SizedBox(
                                  height:
                                      4),

                              const Text(
                                'Wellness',

                                style:
                                    TextStyle(
                                  color:
                                      Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(
                        height: 24),

                    Text(
                      'Your wellness consistency is improving beautifully 💖',

                      style:
                          AppTextStyles
                              .body
                              .copyWith(
                        height:
                            1.6,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(
                  height: 30),

              // 🌸 WELLNESS STATS
              Text(
                'Wellness Stats 📊',

                style:
                    AppTextStyles
                        .subHeading,
              ),

              const SizedBox(
                  height: 18),

              GridView.count(
                shrinkWrap: true,

                physics:
                    const NeverScrollableScrollPhysics(),

                crossAxisCount: 2,

                crossAxisSpacing:
                    16,

                mainAxisSpacing:
                    16,

                childAspectRatio:
                    1.15,

                children: [

                  statCard(
                    emoji: '💧',

                    title:
                        'Water Intake',

                    value:
                        '${waterProgress}L',

                    subtitle:
                        'Daily hydration',
                  ),

                  statCard(
                    emoji: '🔥',

                    title:
                        'Calories',

                    value:
                        '$calories',

                    subtitle:
                        'Nutrition today',
                  ),

                  statCard(
                    emoji: '💪',

                    title:
                        'Workouts',

                    value:
                        '$workouts',

                    subtitle:
                        'This week',
                  ),

                  statCard(
                    emoji: '🌙',

                    title:
                        'Sleep',

                    value:
                        '${sleepHours}h',

                    subtitle:
                        'Last night',
                  ),
                ],
              ),

              const SizedBox(
                  height: 34),

              // 🌸 ACHIEVEMENTS
              Text(
                'Achievements 🏆',

                style:
                    AppTextStyles
                        .subHeading,
              ),

              const SizedBox(
                  height: 18),

              achievementCard(
                emoji: '🏆',

                title:
                    'Hydration Beginner',

                description:
                    'Completed your first hydration goal.',
              ),

              achievementCard(
                emoji: '🔥',

                title:
                    'Workout Starter',

                description:
                    'Finished 3 workouts this week.',
              ),

              achievementCard(
                emoji: '✨',

                title:
                    'Glow Routine',

                description:
                    'Maintained healthy habits consistently.',
              ),

              const SizedBox(
                  height: 34),

              // 🌸 PERSONALIZED INSIGHTS
              Text(
                'Personalized Insights 🧠',

                style:
                    AppTextStyles
                        .subHeading,
              ),

              const SizedBox(
                  height: 18),

              insightCard(
                '💧',
                'Your hydration consistency improved this week.',
              ),

              insightCard(
                '🌙',
                'Try improving your sleep schedule for better recovery.',
              ),

              insightCard(
                '✨',
                'Your wellness habits are becoming more consistent.',
              ),

              const SizedBox(
                  height: 120),
            ],
          ),
        ),
      ),
    );
  }

  // 🌸 STAT CARD
  Widget statCard({
    required String emoji,
    required String title,
    required String value,
    required String subtitle,
  }) {

    return Container(
      padding:
          const EdgeInsets.all(
              20),

      decoration:
          BoxDecoration(
        color:
            Colors.white,

        borderRadius:
            BorderRadius.circular(
                28),

        boxShadow: [

          BoxShadow(
            color: Colors.black
                .withOpacity(
                    0.04),

            blurRadius: 12,

            offset:
                const Offset(0, 6),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment
                .start,

        children: [

          Text(
            emoji,

            style:
                const TextStyle(
              fontSize: 32,
            ),
          ),

          const Spacer(),

          Text(
            value,

            style:
                const TextStyle(
              fontSize: 28,

              fontWeight:
                  FontWeight.bold,
            ),
          ),

          const SizedBox(
              height: 6),

          Text(
            title,

            style:
                const TextStyle(
              fontWeight:
                  FontWeight.bold,
            ),
          ),

          const SizedBox(
              height: 4),

          Text(
            subtitle,

            style:
                const TextStyle(
              color:
                  Colors.grey,

              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  // 🌸 ACHIEVEMENT CARD
  Widget achievementCard({
    required String emoji,
    required String title,
    required String description,
  }) {

    return Container(
      margin:
          const EdgeInsets.only(
              bottom: 18),

      padding:
          const EdgeInsets.all(
              22),

      decoration:
          BoxDecoration(
        color:
            Colors.white,

        borderRadius:
            BorderRadius.circular(
                28),
      ),

      child: Row(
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
                      .primaryPink,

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
                  fontSize: 32,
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

                Text(
                  description,

                  style:
                      AppTextStyles
                          .body
                          .copyWith(
                    color:
                        Colors.grey[
                            700],

                    height:
                        1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 🌸 INSIGHT CARD
  Widget insightCard(
    String emoji,
    String text,
  ) {

    return Container(
      margin:
          const EdgeInsets.only(
              bottom: 16),

      padding:
          const EdgeInsets.all(
              22),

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
                28),
      ),

      child: Row(
        children: [

          Text(
            emoji,

            style:
                const TextStyle(
              fontSize: 32,
            ),
          ),

          const SizedBox(
              width: 16),

          Expanded(
            child: Text(
              text,

              style:
                  const TextStyle(
                color:
                    Colors.white,

                fontWeight:
                    FontWeight.w600,

                height: 1.6,
              ),
            ),
          ),
        ],
      ),
    );
  }
}