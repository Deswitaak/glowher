import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:provider/provider.dart';

import '../../constants/colors.dart';
import '../../constants/text_styles.dart';
import '../../providers/hydration_provider.dart';

class HydrationScreen extends StatefulWidget {
  const HydrationScreen({super.key});

  @override
  State<HydrationScreen> createState() =>
      _HydrationScreenState();
}

class _HydrationScreenState
    extends State<HydrationScreen> {

  final TextEditingController
      weightController =
      TextEditingController();

  final TextEditingController
      heightController =
      TextEditingController();

  final TextEditingController
      ageController =
      TextEditingController();

  bool isCalculated = false;

  // 🌸 CALCULATE WATER GOAL
  void calculateWaterGoal() {

    final hydrationProvider =
        Provider.of<
            HydrationProvider>(
      context,
      listen: false,
    );

    final hydration =
        hydrationProvider
            .hydration;

    double weight =
        double.tryParse(
              weightController
                  .text,
            ) ??
            0;

    double height =
        double.tryParse(
              heightController
                  .text,
            ) ??
            0;

    int age =
        int.tryParse(
              ageController.text,
            ) ??
            0;

    // 🌸 VALIDATION
    if (weight <= 0 ||
        height <= 0 ||
        age <= 0) {

      ScaffoldMessenger.of(
              context)
          .showSnackBar(

        const SnackBar(
          content: Text(
            '⚠️ Please fill all information correctly!',
          ),
        ),
      );

      return;
    }

    double watsonTBW = 0;

    // 🌸 WATSON FORMULA
    if (hydration.gender ==
        'Male') {

      watsonTBW =
          2.447 -
          (0.09145 * age) +
          (0.1074 * height) +
          (0.3362 * weight);

    } else {

      watsonTBW =
          -2.097 +
          (0.1069 * height) +
          (0.2466 * weight);
    }

    // 🌸 DAILY GOAL
    double goal = 2.0;

    if (weight <= 45) {
      goal = 1.9;
    } else if (weight <= 50) {
      goal = 2.1;
    } else if (weight <= 55) {
      goal = 2.3;
    } else if (weight <= 60) {
      goal = 2.5;
    } else if (weight <= 65) {
      goal = 2.7;
    } else if (weight <= 70) {
      goal = 2.9;
    } else if (weight <= 75) {
      goal = 3.2;
    } else if (weight <= 80) {
      goal = 3.5;
    } else if (weight <= 85) {
      goal = 3.7;
    } else if (weight <= 90) {
      goal = 3.9;
    } else if (weight <= 95) {
      goal = 4.1;
    } else {
      goal = 4.3;
    }

    // 🌸 ACTIVITY ADJUSTMENT
    if (hydration.activity ==
        'Moderate') {

      goal += 0.5;

    } else if (hydration
            .activity ==
        'Heavy') {

      goal += 1.0;
    }

    hydrationProvider
        .updateGoal(goal);

    setState(() {

      isCalculated = true;
    });

    // 🌸 RESULT DIALOG
    showDialog(
      context: context,

      builder: (_) =>
          AlertDialog(

        shape:
            RoundedRectangleBorder(
          borderRadius:
              BorderRadius.circular(
                  24),
        ),

        title: const Text(
          'Hydration Result 💧',
        ),

        content: Column(
          mainAxisSize:
              MainAxisSize.min,

          crossAxisAlignment:
              CrossAxisAlignment
                  .start,

          children: [

            Text(
              'Recommended Water Intake:',

              style:
                  AppTextStyles
                      .body
                      .copyWith(
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(
                height: 8),

            Text(
              '${goal.toStringAsFixed(1)} L/day',

              style:
                  AppTextStyles
                      .heading,
            ),

            const SizedBox(
                height: 18),

            Text(
              'Watson TBW Estimate:',

              style:
                  AppTextStyles
                      .body
                      .copyWith(
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(
                height: 8),

            Text(
              '${watsonTBW.toStringAsFixed(1)} L',

              style:
                  AppTextStyles
                      .subHeading,
            ),

            const SizedBox(
                height: 20),

            Text(
              '💡 Higher activity means higher water needs.',

              style:
                  AppTextStyles
                      .body
                      .copyWith(
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🌸 ADD WATER
  void addWater(
    double amount,
  ) {

    final hydrationProvider =
        Provider.of<
            HydrationProvider>(
      context,
      listen: false,
    );

    hydrationProvider
        .addWater(amount);

    final hydration =
        hydrationProvider
            .hydration;

    // 🌸 SUCCESS MESSAGE
    if (hydration
            .currentWater >=
        hydration.dailyGoal) {

      ScaffoldMessenger.of(
              context)
          .showSnackBar(

        SnackBar(
          backgroundColor:
              Colors.pink,

          content:
              const Text(
            '🎉 Daily hydration goal achieved!',
          ),

          behavior:
              SnackBarBehavior
                  .floating,
        ),
      );
    }
  }

  // 🌸 UNDO LAST DRINK
  void undoLastDrink() {

    final hydrationProvider =
        Provider.of<
            HydrationProvider>(
      context,
      listen: false,
    );

    double undoneAmount = hydrationProvider.undoWater();

    if (undoneAmount > 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.grey[800],
          content: Text(
            '↩️ Undo successful! Removed ${(undoneAmount * 1000).toInt()} ml',
          ),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  // 🌸 RESET WATER
  void resetWater() {

    final hydrationProvider =
        Provider.of<
            HydrationProvider>(
      context,
      listen: false,
    );

    hydrationProvider
        .resetHydration();

    setState(() {

      isCalculated = false;
    });
  }

  @override
  Widget build(
    BuildContext context,
  ) {

    final hydrationProvider =
        Provider.of<
            HydrationProvider>(
      context,
    );

    final hydration =
        hydrationProvider
            .hydration;

    double progress =
        hydration.dailyGoal == 0

            ? 0

            : hydration
                    .currentWater /
                hydration
                    .dailyGoal;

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

                  IconButton(
                    onPressed: () {
                      Navigator.pop(
                          context);
                    },

                    icon:
                        const Icon(
                      Icons
                          .arrow_back_ios_new_rounded,
                    ),
                  ),

                  Text(
                    'Hydration Tracker',

                    style:
                        AppTextStyles
                            .subHeading,
                  ),

                  IconButton(
                    onPressed:
                        resetWater,

                    icon:
                        const Icon(
                      Icons
                          .refresh_rounded,
                    ),
                  ),
                ],
              ),

              const SizedBox(
                  height: 20),

              // 🌸 INPUT CARD
              Container(
                padding:
                    const EdgeInsets
                        .all(20),

                decoration:
                    BoxDecoration(
                  color:
                      Colors.white,

                  borderRadius:
                      BorderRadius
                          .circular(
                              24),
                ),

                child: Column(
                  children: [

                    // 🌸 GENDER
                    DropdownButtonFormField(
                      value:
                          hydration
                              .gender,

                      decoration:
                          const InputDecoration(
                        labelText:
                            'Gender',
                      ),

                      items:
                          const [

                        DropdownMenuItem(
                          value:
                              'Male',

                          child:
                              Text(
                            'Male',
                          ),
                        ),

                        DropdownMenuItem(
                          value:
                              'Female',

                          child:
                              Text(
                            'Female',
                          ),
                        ),
                      ],

                      onChanged:
                          (value) {

                        hydrationProvider
                            .updateGender(
                          value!,
                        );
                      },
                    ),

                    const SizedBox(
                        height:
                            16),

                    // 🌸 ACTIVITY
                    DropdownButtonFormField(
                      value:
                          hydration
                              .activity,

                      decoration:
                          const InputDecoration(
                        labelText:
                            'Activity Level',
                      ),

                      items:
                          const [

                        DropdownMenuItem(
                          value:
                              'Light',

                          child:
                              Text(
                            'Light',
                          ),
                        ),

                        DropdownMenuItem(
                          value:
                              'Moderate',

                          child:
                              Text(
                            'Moderate',
                          ),
                        ),

                        DropdownMenuItem(
                          value:
                              'Heavy',

                          child:
                              Text(
                            'Heavy',
                          ),
                        ),
                      ],

                      onChanged:
                          (value) {

                        hydrationProvider
                            .updateActivity(
                          value!,
                        );
                      },
                    ),

                    const SizedBox(
                        height:
                            16),

                    // 🌸 WEIGHT
                    TextField(
                      controller:
                          weightController,

                      keyboardType:
                          TextInputType
                              .number,

                      decoration:
                          const InputDecoration(
                        labelText:
                            'Weight (kg)',
                      ),
                    ),

                    const SizedBox(
                        height:
                            16),

                    // 🌸 HEIGHT
                    TextField(
                      controller:
                          heightController,

                      keyboardType:
                          TextInputType
                              .number,

                      decoration:
                          const InputDecoration(
                        labelText:
                            'Height (cm)',
                      ),
                    ),

                    const SizedBox(
                        height:
                            16),

                    // 🌸 AGE
                    TextField(
                      controller:
                          ageController,

                      keyboardType:
                          TextInputType
                              .number,

                      decoration:
                          const InputDecoration(
                        labelText:
                            'Age',
                      ),
                    ),

                    const SizedBox(
                        height:
                            22),

                    // 🌸 BUTTON
                    SizedBox(
                      width: double
                          .infinity,

                      child:
                          ElevatedButton(
                        onPressed:
                            calculateWaterGoal,

                        style:
                            ElevatedButton.styleFrom(
                          backgroundColor:
                              AppColors
                                  .primaryPink,

                          padding:
                              const EdgeInsets.symmetric(
                            vertical:
                                16,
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
                          'Calculate Water Goal',

                          style:
                              TextStyle(
                            color:
                                Colors
                                    .white,

                            fontWeight:
                                FontWeight
                                    .bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(
                  height: 30),

              // 🌸 PROGRESS
              isCalculated
                  ? Center(
                      child:
                          CircularPercentIndicator(

                        radius:
                            120,

                        lineWidth:
                            14,

                        percent:
                            progress
                                .clamp(
                          0.0,
                          1.0,
                        ),

                        animation:
                            true,

                        circularStrokeCap:
                            CircularStrokeCap
                                .round,

                        progressColor:
                            const Color(
                          0xFF9D8CFF,
                        ),

                        backgroundColor:
                            AppColors
                                .softPink,

                        center:
                            Column(
                          mainAxisAlignment:
                              MainAxisAlignment
                                  .center,

                          children: [

                            const Text(
                              '💧',

                              style:
                                  TextStyle(
                                fontSize:
                                    48,
                              ),
                            ),

                            const SizedBox(
                                height:
                                    10),

                            Text(
                              '${(progress * 100).toInt()}%',

                              style:
                                  AppTextStyles
                                      .heading,
                            ),

                            const SizedBox(
                                height:
                                    6),

                            Text(
                              '${hydration.currentWater.toStringAsFixed(1)} / ${hydration.dailyGoal.toStringAsFixed(1)} L',

                              style:
                                  AppTextStyles
                                      .body,
                            ),
                          ],
                        ),
                      ),
                    )

                  : Container(
                      width: double
                          .infinity,

                      padding:
                          const EdgeInsets
                              .all(30),

                      decoration:
                          BoxDecoration(
                        color:
                            Colors
                                .white,

                        borderRadius:
                            BorderRadius.circular(
                                24),
                      ),

                      child:
                          Column(
                        children: [

                          const Text(
                            '💧',

                            style:
                                TextStyle(
                              fontSize:
                                  60,
                            ),
                          ),

                          const SizedBox(
                              height:
                                  16),

                          Text(
                            'Calculate your hydration goal first',

                            textAlign:
                                TextAlign
                                    .center,

                            style:
                                AppTextStyles
                                    .subHeading,
                          ),

                          const SizedBox(
                              height:
                                  10),

                          Text(
                            'Fill your information above to unlock hydration tracking ✨',

                            textAlign:
                                TextAlign
                                    .center,

                            style:
                                AppTextStyles
                                    .body
                                    .copyWith(
                              height:
                                  1.6,

                              color: AppColors
                                  .textDark
                                  .withOpacity(
                                      0.6),
                            ),
                          ),
                        ],
                      ),
                    ),

              const SizedBox(
                  height: 30),

              // 🌸 ADD WATER
              Text(
                'Add Water',

                style:
                    AppTextStyles
                        .subHeading,
              ),

              const SizedBox(
                  height: 18),

              Row(
                mainAxisAlignment:
                    MainAxisAlignment
                        .spaceAround,

                children: [

                  waterButton(
                    0.25,
                  ),

                  waterButton(
                    0.5,
                  ),

                  waterButton(
                    1.0,
                  ),
                ],
              ),

              // 🌸 UNDO BUTTON
              if (hydrationProvider.waterHistory.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(top: 20),
                  child: SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: undoLastDrink,
                      icon: const Icon(Icons.undo_rounded),
                      label: const Text('Undo Last Drink'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.primaryPink,
                        side: const BorderSide(color: AppColors.primaryPink, width: 1.5),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18),
                        ),
                      ),
                    ),
                  ),
                ),

              const SizedBox(
                  height: 30),

              // 🌸 HYDRATION TIPS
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
                          .softPink
                          .withOpacity(
                              0.45),

                      AppColors
                          .lavender
                          .withOpacity(
                              0.15),
                    ],
                  ),

                  borderRadius:
                      BorderRadius
                          .circular(
                              26),
                ),

                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,

                  children: [

                    Text(
                      '💡 Hydration Tips',

                      style:
                          AppTextStyles
                              .subHeading,
                    ),

                    const SizedBox(
                        height:
                            15),

                    Text(
                      '• Minum 8 gelas per hari\n\n'
                      '• Aktivitas tinggi = kebutuhan air lebih tinggi\n\n'
                      '• Urine kuning pekat = kurang minum\n\n'
                      '• Urine jernih = hidrasi cukup',

                      style:
                          AppTextStyles
                              .body
                              .copyWith(
                        height:
                            1.7,
                      ),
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

  // 🌸 WATER BUTTON
  Widget waterButton(
    double amount,
  ) {

    return GestureDetector(
      onTap: () {

        if (!isCalculated) {

          ScaffoldMessenger.of(
                  context)
              .showSnackBar(

            const SnackBar(
              content: Text(
                '⚠️ Please calculate your water goal first!',
              ),
            ),
          );

          return;
        }

        addWater(amount);
      },

      child: Container(
        height: 80,
        width: 90,

        decoration:
            BoxDecoration(
          color:
              Colors.white,

          borderRadius:
              BorderRadius.circular(
                  22),
        ),

        child: Column(
          mainAxisAlignment:
              MainAxisAlignment
                  .center,

          children: [

            const Text(
              '💧',

              style:
                  TextStyle(
                fontSize:
                    28,
              ),
            ),

            const SizedBox(
                height: 8),

            Text(
              '${(amount * 1000).toInt()} ml',

              style:
                  AppTextStyles
                      .body
                      .copyWith(
                fontWeight:
                    FontWeight
                        .w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}