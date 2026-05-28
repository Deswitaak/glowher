import 'package:flutter/material.dart';

import '../../constants/colors.dart';
import '../../constants/text_styles.dart';

class SkinHealthScreen
    extends StatelessWidget {

  const SkinHealthScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:
          AppColors.cream,

      appBar: AppBar(
        backgroundColor:
            AppColors.cream,

        elevation: 0,

        centerTitle: true,

        title: const Text(
          'Skin Health ✨',
        ),
      ),

      body: SingleChildScrollView(
        padding:
            const EdgeInsets.all(
                20),

        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment
                  .start,

          children: [

            // 🌸 HERO CARD
            Container(
              width:
                  double.infinity,

              padding:
                  const EdgeInsets
                      .all(28),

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
                crossAxisAlignment:
                    CrossAxisAlignment
                        .start,

                children: [

                  const Text(
                    '✨ Glow From Within',

                    style: TextStyle(
                      color:
                          Colors.white,

                      fontSize: 28,

                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(
                      height: 18),

                  const Text(
                    'Healthy skin is deeply connected to hydration, sleep, nutrition, hormones, and stress levels 💖',

                    style: TextStyle(
                      color:
                          Colors.white,

                      height: 1.7,

                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(
                height: 30),

            // 🌸 SECTION TITLE
            Text(
              'Skin Wellness Guide 🌸',

              style:
                  AppTextStyles
                      .heading,
            ),

            const SizedBox(
                height: 10),

            Text(
              'Learn how daily habits affect your skin health naturally ✨',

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

            // 🌸 HYDRATION
            skinSection(
              emoji: '💧',

              title:
                  'Hydration & Skin',

              description:
                  'Your skin needs enough water to maintain elasticity and a healthy skin barrier.',

              points: [

                'Dehydrated skin may look dull',

                'Dry skin can feel tight and irritated',

                'Hydration helps maintain skin glow',

                'Water supports healthy skin cells',

                'Healthy skin barrier needs moisture',
              ],

              tip:
                  'Drink water consistently throughout the day ✨',
            ),

            // 🌸 SLEEP
            skinSection(
              emoji: '🌙',

              title:
                  'Sleep & Skin Recovery',

              description:
                  'Your skin repairs itself while you sleep.',

              points: [

                'Poor sleep may increase breakouts',

                'Sleep helps collagen production',

                'Skin repairs during deep sleep',

                'Less sleep can increase dark circles',

                'Good sleep supports glow naturally',
              ],

              tip:
                  'Aim for 7-9 hours of sleep 💖',
            ),

            // 🌸 NUTRITION
            skinSection(
              emoji: '🥗',

              title:
                  'Foods For Healthy Skin',

              description:
                  'Nutrition plays a huge role in skin health and hormones.',

              points: [

                'Vitamin C supports collagen',

                'Protein helps skin repair',

                'Healthy fats support skin barrier',

                'Fruits and vegetables provide antioxidants',

                'Omega 3 may reduce inflammation',
              ],

              tip:
                  'Eat colorful whole foods 🌸',
            ),

            // 🌸 STRESS
            skinSection(
              emoji: '🧠',

              title:
                  'Stress & Breakouts',

              description:
                  'Stress may affect hormones and increase skin sensitivity.',

              points: [

                'Stress increases cortisol',

                'Cortisol may trigger acne',

                'Overthinking affects sleep quality',

                'Stress can worsen inflammation',

                'Mental wellness supports skin wellness',
              ],

              tip:
                  'Rest and relaxation help your glow ✨',
            ),

            // 🌸 GLOW HABITS
            skinSection(
              emoji: '✨',

              title:
                  'Healthy Glow Habits',

              description:
                  'Small consistent habits improve your skin naturally.',

              points: [

                'Stay hydrated daily',

                'Sleep consistently',

                'Manage stress levels',

                'Eat balanced meals',

                'Protect your skin barrier',
              ],

              tip:
                  'Healthy habits create long-term glow 💖',
            ),

            const SizedBox(
                height: 120),
          ],
        ),
      ),
    );
  }

  // 🌸 SECTION CARD
  Widget skinSection({
    required String emoji,
    required String title,
    required String description,
    required List<String> points,
    required String tip,
  }) {

    return Container(
      margin:
          const EdgeInsets.only(
              bottom: 24),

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
                      BorderRadius
                          .circular(
                              22),
                ),

                child: Center(
                  child: Text(
                    emoji,

                    style:
                        const TextStyle(
                      fontSize:
                          34,
                    ),
                  ),
                ),
              ),

              const SizedBox(
                  width: 18),

              Expanded(
                child: Text(
                  title,

                  style:
                      AppTextStyles
                          .subHeading,
                ),
              ),
            ],
          ),

          const SizedBox(
              height: 22),

          Text(
            description,

            style:
                AppTextStyles
                    .body
                    .copyWith(
              height: 1.7,

              color:
                  Colors.grey[700],
            ),
          ),

          const SizedBox(
              height: 22),

          ...points.map(
            (point) {

              return Padding(
                padding:
                    const EdgeInsets.only(
                  bottom: 12,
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
                        point,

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

                  style: TextStyle(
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
      ),
    );
  }
}