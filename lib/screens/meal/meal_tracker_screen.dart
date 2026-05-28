import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:provider/provider.dart';

import '../../constants/colors.dart';
import '../../constants/text_styles.dart';

import '../../models/meal_model.dart';
import '../../providers/meal_provider.dart';

class MealTrackerScreen extends StatefulWidget {
  const MealTrackerScreen({super.key});

  @override
  State<MealTrackerScreen> createState() =>
      _MealTrackerScreenState();
}

class _MealTrackerScreenState
    extends State<MealTrackerScreen> {

  // 🌸 USER INFO
  final TextEditingController weightController =
      TextEditingController();

  final TextEditingController heightController =
      TextEditingController();

  final TextEditingController ageController =
      TextEditingController();

  // 🌸 CUSTOM FOOD
  bool showCustomFood = false;

  final TextEditingController customFoodController =
      TextEditingController();

  final TextEditingController customCaloriesController =
      TextEditingController();

  final TextEditingController customProteinController =
      TextEditingController();

  final TextEditingController customCarbsController =
      TextEditingController();

  final TextEditingController customFatController =
      TextEditingController();

  String selectedCategory = 'Breakfast';

  int serving = 1;

  // 🌸 CALCULATE CALORIES
  void calculateCalories() {

    final provider =
        Provider.of<MealProvider>(context, listen: false);

    double weight =
        double.tryParse(weightController.text) ?? 0;

    double height =
        double.tryParse(heightController.text) ?? 0;

    int age =
        int.tryParse(ageController.text) ?? 0;

    if (weight <= 0 ||
        height <= 0 ||
        age <= 0) {

      ScaffoldMessenger.of(context).showSnackBar(

        const SnackBar(
          content: Text(
            '⚠️ Please fill all information correctly!',
          ),
        ),
      );

      return;
    }

    double bmr = 0;

    if (provider.gender == 'Male') {

      bmr =
          (10 * weight) +
          (6.25 * height) -
          (5 * age) +
          5;

    } else {

      bmr =
          (10 * weight) +
          (6.25 * height) -
          (5 * age) -
          161;
    }

    double multiplier = 1.2;

    if (provider.activity == 'Moderate') {
      multiplier = 1.55;
    }

    else if (provider.activity == 'Heavy') {
      multiplier = 1.9;
    }

    double finalCalories =
        bmr * multiplier;

    provider.setCalorieGoal(finalCalories);

    showDialog(
      context: context,

      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius:
              BorderRadius.circular(24),
        ),

        title: const Text(
          'Calories Calculated 🥗',
        ),

        content: Column(
          mainAxisSize: MainAxisSize.min,

          children: [

            Text(
              '${finalCalories.toInt()} kcal/day',

              style: AppTextStyles.heading,
            ),

            const SizedBox(height: 14),

            Text(
              'Your calorie needs are personalized based on your body and activity 💖',

              style:
                  AppTextStyles.body.copyWith(
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 🌸 ADD MEAL
  void addMeal({
    required String name,
    required String category,
    required double calories,
    required double proteinValue,
    required double carbsValue,
    required double fatValue,
  }) {

    final provider =
        Provider.of<MealProvider>(context, listen: false);

    if (!provider.isCalculated) {

      ScaffoldMessenger.of(context).showSnackBar(

        const SnackBar(
          content: Text(
            '⚠️ Calculate your calories first!',
          ),
        ),
      );

      return;
    }

    provider.addMeal(

      MealModel(

        name: name,

        category: category,

        calories: calories,

        protein: proteinValue,

        carbs: carbsValue,

        fat: fatValue,

        serving: 1,

        createdAt: DateTime.now(),
      ),
    );

    if (provider.currentCalories >= provider.calorieGoal) {

      ScaffoldMessenger.of(context).showSnackBar(

        const SnackBar(
          content: Text(
            '🎉 Daily calorie goal achieved!',
          ),
        ),
      );
    }
  }

  // 🌸 ADD CUSTOM FOOD
  void addCustomFood() {

    String name =
        customFoodController.text;

    double calories =
        double.tryParse(
              customCaloriesController.text,
            ) ??
            0;

    double proteinValue =
        double.tryParse(
              customProteinController.text,
            ) ??
            0;

    double carbsValue =
        double.tryParse(
              customCarbsController.text,
            ) ??
            0;

    double fatValue =
        double.tryParse(
              customFatController.text,
            ) ??
            0;

    if (name.isEmpty || calories <= 0) {

      ScaffoldMessenger.of(context).showSnackBar(

        const SnackBar(
          content: Text(
            '⚠️ Please fill food info correctly!',
          ),
        ),
      );

      return;
    }

    addMeal(
      name: '$name x$serving',

      category: selectedCategory,

      calories: calories * serving,

      proteinValue: proteinValue * serving,

      carbsValue: carbsValue * serving,

      fatValue: fatValue * serving,
    );

    customFoodController.clear();

    customCaloriesController.clear();

    customProteinController.clear();

    customCarbsController.clear();

    customFatController.clear();

    setState(() {

      showCustomFood = false;

      serving = 1;
    });
  }

  // 🌸 RESET
  void resetCalories() {

    final provider =
        Provider.of<MealProvider>(context, listen: false);

    provider.resetMeals();
  }

  // 🌸 DELETE MEAL
  void _deleteMeal(MealModel meal) {
    final provider = Provider.of<MealProvider>(context, listen: false);
    provider.deleteMeal(meal);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('🗑️ Meal deleted successfully!'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  // 🌸 EDIT MEAL DIALOG
  void _showEditDialog(MealModel meal) {
    TextEditingController editNameController = TextEditingController(text: meal.name);
    TextEditingController editCaloriesController = TextEditingController(text: meal.calories.toString());
    TextEditingController editProteinController = TextEditingController(text: meal.protein.toString());
    TextEditingController editCarbsController = TextEditingController(text: meal.carbs.toString());
    TextEditingController editFatController = TextEditingController(text: meal.fat.toString());
    TextEditingController editServingController = TextEditingController(text: meal.serving.toString());
    
    String editCategory = meal.category;

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
              title: const Text('Edit Meal ✏️'),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: editNameController,
                      decoration: const InputDecoration(labelText: 'Food Name'),
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField(
                      value: editCategory,
                      decoration: const InputDecoration(labelText: 'Category'),
                      items: const [
                        DropdownMenuItem(value: 'Breakfast', child: Text('Breakfast 🍳')),
                        DropdownMenuItem(value: 'Lunch', child: Text('Lunch 🍱')),
                        DropdownMenuItem(value: 'Dinner', child: Text('Dinner 🌙')),
                        DropdownMenuItem(value: 'Snack', child: Text('Snack 🍪')),
                        DropdownMenuItem(value: 'Drink', child: Text('Drink 🥤')),
                      ],
                      onChanged: (value) {
                        setDialogState(() {
                          editCategory = value!;
                        });
                      },
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: editCaloriesController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(labelText: 'Calories'),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: editProteinController,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(labelText: 'Protein'),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextField(
                            controller: editCarbsController,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(labelText: 'Carbs'),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextField(
                            controller: editFatController,
                            keyboardType: TextInputType.number,
                            decoration: const InputDecoration(labelText: 'Fat'),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    TextField(
                      controller: editServingController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(labelText: 'Serving'),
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
                    final provider = Provider.of<MealProvider>(context, listen: false);
                    
                    final updatedMeal = meal.copyWith(
                      name: editNameController.text,
                      calories: double.tryParse(editCaloriesController.text) ?? meal.calories,
                      category: editCategory,
                      protein: double.tryParse(editProteinController.text) ?? meal.protein,
                      carbs: double.tryParse(editCarbsController.text) ?? meal.carbs,
                      fat: double.tryParse(editFatController.text) ?? meal.fat,
                      serving: int.tryParse(editServingController.text) ?? meal.serving,
                    );

                    provider.editMeal(updatedMeal);
                    Navigator.pop(context);
                    
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('✅ Meal updated successfully!'),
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

  @override
  Widget build(BuildContext context) {

    final provider = Provider.of<MealProvider>(context);

    double progress =
        provider.calorieGoal == 0
            ? 0
            : provider.currentCalories / provider.calorieGoal;

    return Scaffold(
      backgroundColor: AppColors.cream,

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,

            children: [

              // 🌸 HEADER
              Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,

                children: [

                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },

                    icon: const Icon(
                      Icons.arrow_back_ios_new_rounded,
                    ),
                  ),

                  Text(
                    'Meal Tracker',
                    style: AppTextStyles.subHeading,
                  ),

                  IconButton(
                    onPressed: resetCalories,

                    icon: const Icon(
                      Icons.refresh_rounded,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // 🌸 USER INFO CARD
              Container(
                padding: const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius:
                      BorderRadius.circular(28),
                ),

                child: Column(
                  children: [

                    DropdownButtonFormField(
                      value: provider.gender,

                      decoration:
                          const InputDecoration(
                        labelText: 'Gender',
                      ),

                      items: const [

                        DropdownMenuItem(
                          value: 'Male',
                          child: Text('Male'),
                        ),

                        DropdownMenuItem(
                          value: 'Female',
                          child: Text('Female'),
                        ),
                      ],

                      onChanged: (value) {

                        provider.updateGender(value!);
                      },
                    ),

                    const SizedBox(height: 16),

                    DropdownButtonFormField(
                      value: provider.activity,

                      decoration:
                          const InputDecoration(
                        labelText:
                            'Activity Level',
                      ),

                      items: const [

                        DropdownMenuItem(
                          value: 'Light',
                          child: Text('Light'),
                        ),

                        DropdownMenuItem(
                          value: 'Moderate',
                          child: Text('Moderate'),
                        ),

                        DropdownMenuItem(
                          value: 'Heavy',
                          child: Text('Heavy'),
                        ),
                      ],

                      onChanged: (value) {

                        provider.updateActivity(value!);
                      },
                    ),

                    const SizedBox(height: 16),

                    TextField(
                      controller:
                          weightController,

                      keyboardType:
                          TextInputType.number,

                      decoration:
                          const InputDecoration(
                        labelText:
                            'Weight (kg)',
                      ),
                    ),

                    const SizedBox(height: 16),

                    TextField(
                      controller:
                          heightController,

                      keyboardType:
                          TextInputType.number,

                      decoration:
                          const InputDecoration(
                        labelText:
                            'Height (cm)',
                      ),
                    ),

                    const SizedBox(height: 16),

                    TextField(
                      controller: ageController,

                      keyboardType:
                          TextInputType.number,

                      decoration:
                          const InputDecoration(
                        labelText: 'Age',
                      ),
                    ),

                    const SizedBox(height: 24),

                    SizedBox(
                      width: double.infinity,

                      child: ElevatedButton(
                        onPressed:
                            calculateCalories,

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
                          'Calculate Calories',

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

              const SizedBox(height: 30),

              // 🌸 PROGRESS
              if (provider.isCalculated)

                Center(
                  child:
                      CircularPercentIndicator(
                    radius: 120,

                    lineWidth: 14,

                    percent:
                        progress.clamp(
                            0.0, 1.0),

                    animation: true,

                    circularStrokeCap:
                        CircularStrokeCap
                            .round,

                    progressColor:
                        AppColors.primaryPink,

                    backgroundColor:
                        AppColors.softPink,

                    center: Column(
                      mainAxisAlignment:
                          MainAxisAlignment
                              .center,

                      children: [

                        const Text(
                          '🍱',

                          style: TextStyle(
                            fontSize: 46,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          '${(progress * 100).toInt()}%',

                          style:
                              AppTextStyles
                                  .heading,
                        ),

                        const SizedBox(height: 6),

                        Text(
                          '${provider.currentCalories.toInt()} / ${provider.calorieGoal.toInt()} kcal',

                          style:
                              AppTextStyles
                                  .body,
                        ),
                      ],
                    ),
                  ),
                )

              else

                Container(
                  width: double.infinity,

                  padding:
                      const EdgeInsets.all(28),

                  decoration: BoxDecoration(
                    color: Colors.white,

                    borderRadius:
                        BorderRadius.circular(
                            28),
                  ),

                  child: Column(
                    children: [

                      const Text(
                        '🥗',

                        style: TextStyle(
                          fontSize: 60,
                        ),
                      ),

                      const SizedBox(height: 16),

                      Text(
                        'Calculate your calorie goal first',

                        textAlign:
                            TextAlign.center,

                        style:
                            AppTextStyles
                                .subHeading,
                      ),
                    ],
                  ),
                ),

              const SizedBox(height: 30),

              // 🌸 NUTRITION SUMMARY
              Text(
                'Nutrition Summary',
                style: AppTextStyles.subHeading,
              ),

              const SizedBox(height: 18),

              macroCard(
                title: 'Protein',

                value:
                    '${provider.protein.toInt()}g',

                progress:
                    (provider.protein / 100)
                        .clamp(0.0, 1.0),
              ),

              const SizedBox(height: 16),

              macroCard(
                title: 'Carbs',

                value:
                    '${provider.carbs.toInt()}g',

                progress:
                    (provider.carbs / 250)
                        .clamp(0.0, 1.0),
              ),

              const SizedBox(height: 16),

              macroCard(
                title: 'Fat',

                value:
                    '${provider.fat.toInt()}g',

                progress:
                    (provider.fat / 70)
                        .clamp(0.0, 1.0),
              ),

              const SizedBox(height: 35),

              // 🌸 BREAKFAST
              mealSectionTitle(
                'Breakfast 🍳',
              ),

              const SizedBox(height: 16),

              Wrap(
                spacing: 14,
                runSpacing: 14,

                children: [

                  foodCard(
                    emoji: '🥑',
                    title: 'Avocado Toast',
                    category: 'Breakfast',
                    calories: 320,
                    proteinValue: 9,
                    carbsValue: 28,
                    fatValue: 14,
                  ),

                  foodCard(
                    emoji: '🥣',
                    title: 'Oatmeal',
                    category: 'Breakfast',
                    calories: 260,
                    proteinValue: 8,
                    carbsValue: 40,
                    fatValue: 6,
                  ),

                  foodCard(
                    emoji: '🍌',
                    title: 'Banana Smoothie',
                    category: 'Breakfast',
                    calories: 220,
                    proteinValue: 5,
                    carbsValue: 38,
                    fatValue: 4,
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // 🌸 LUNCH
              mealSectionTitle(
                'Lunch 🍱',
              ),

              const SizedBox(height: 16),

              Wrap(
                spacing: 14,
                runSpacing: 14,

                children: [

                  foodCard(
                    emoji: '🍛',
                    title: 'Nasi Goreng',
                    category: 'Lunch',
                    calories: 450,
                    proteinValue: 12,
                    carbsValue: 50,
                    fatValue: 15,
                  ),

                  foodCard(
                    emoji: '🍗',
                    title: 'Chicken Bowl',
                    category: 'Lunch',
                    calories: 500,
                    proteinValue: 35,
                    carbsValue: 45,
                    fatValue: 12,
                  ),

                  foodCard(
                    emoji: '🍜',
                    title: 'Mie Ayam',
                    category: 'Lunch',
                    calories: 480,
                    proteinValue: 18,
                    carbsValue: 60,
                    fatValue: 10,
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // 🌸 DINNER
              mealSectionTitle(
                'Dinner 🌙',
              ),

              const SizedBox(height: 16),

              Wrap(
                spacing: 14,
                runSpacing: 14,

                children: [

                  foodCard(
                    emoji: '🍣',
                    title: 'Sushi',
                    category: 'Dinner',
                    calories: 320,
                    proteinValue: 20,
                    carbsValue: 35,
                    fatValue: 6,
                  ),

                  foodCard(
                    emoji: '🥩',
                    title: 'Steak Dinner',
                    category: 'Dinner',
                    calories: 650,
                    proteinValue: 45,
                    carbsValue: 20,
                    fatValue: 25,
                  ),

                  foodCard(
                    emoji: '🐟',
                    title: 'Grilled Fish',
                    category: 'Dinner',
                    calories: 290,
                    proteinValue: 30,
                    carbsValue: 8,
                    fatValue: 9,
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // 🌸 SNACKS
              mealSectionTitle(
                'Snacks 🍪',
              ),

              const SizedBox(height: 16),

              Wrap(
                spacing: 14,
                runSpacing: 14,

                children: [

                  foodCard(
                    emoji: '🍫',
                    title: 'Dark Chocolate',
                    category: 'Snack',
                    calories: 180,
                    proteinValue: 2,
                    carbsValue: 16,
                    fatValue: 11,
                  ),

                  foodCard(
                    emoji: '🥜',
                    title: 'Almonds',
                    category: 'Snack',
                    calories: 220,
                    proteinValue: 8,
                    carbsValue: 10,
                    fatValue: 18,
                  ),

                  foodCard(
                    emoji: '🍿',
                    title: 'Popcorn',
                    category: 'Snack',
                    calories: 150,
                    proteinValue: 3,
                    carbsValue: 22,
                    fatValue: 5,
                  ),
                ],
              ),

              const SizedBox(height: 35),

              // 🌸 CUSTOM FOOD
              Container(
                padding:
                    const EdgeInsets.all(22),

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius:
                      BorderRadius.circular(
                          28),
                ),

                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,

                  children: [

                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment
                              .spaceBetween,

                      children: [

                        Text(
                          'Add Custom Food 🍔',

                          style: AppTextStyles
                              .subHeading,
                        ),

                        IconButton(
                          onPressed: () {

                            setState(() {

                              showCustomFood =
                                  !showCustomFood;
                            });
                          },

                          icon: Icon(
                            showCustomFood
                                ? Icons.close
                                : Icons.add_circle,

                            color: AppColors
                                .primaryPink,
                          ),
                        ),
                      ],
                    ),

                    if (showCustomFood) ...[

                      const SizedBox(height: 20),

                      TextField(
                        controller:
                            customFoodController,

                        decoration:
                            const InputDecoration(
                          labelText:
                              'Food Name',
                        ),
                      ),

                      const SizedBox(height: 16),

                      DropdownButtonFormField(
                        value:
                            selectedCategory,

                        decoration:
                            const InputDecoration(
                          labelText:
                              'Category',
                        ),

                        items: const [

                          DropdownMenuItem(
                            value:
                                'Breakfast',

                            child: Text(
                              'Breakfast 🍳',
                            ),
                          ),

                          DropdownMenuItem(
                            value: 'Lunch',

                            child: Text(
                              'Lunch 🍱',
                            ),
                          ),

                          DropdownMenuItem(
                            value: 'Dinner',

                            child: Text(
                              'Dinner 🌙',
                            ),
                          ),

                          DropdownMenuItem(
                            value: 'Snack',

                            child: Text(
                              'Snack 🍪',
                            ),
                          ),

                          DropdownMenuItem(
                            value: 'Drink',

                            child: Text(
                              'Drink 🥤',
                            ),
                          ),
                        ],

                        onChanged: (value) {

                          setState(() {
                            selectedCategory =
                                value!;
                          });
                        },
                      ),

                      const SizedBox(height: 16),

                      TextField(
                        controller:
                            customCaloriesController,

                        keyboardType:
                            TextInputType
                                .number,

                        decoration:
                            const InputDecoration(
                          labelText:
                              'Calories',
                        ),
                      ),

                      const SizedBox(height: 16),

                      Row(
                        children: [

                          Expanded(
                            child: TextField(
                              controller:
                                  customProteinController,

                              keyboardType:
                                  TextInputType
                                      .number,

                              decoration:
                                  const InputDecoration(
                                labelText:
                                    'Protein',
                              ),
                            ),
                          ),

                          const SizedBox(
                              width: 12),

                          Expanded(
                            child: TextField(
                              controller:
                                  customCarbsController,

                              keyboardType:
                                  TextInputType
                                      .number,

                              decoration:
                                  const InputDecoration(
                                labelText:
                                    'Carbs',
                              ),
                            ),
                          ),

                          const SizedBox(
                              width: 12),

                          Expanded(
                            child: TextField(
                              controller:
                                  customFatController,

                              keyboardType:
                                  TextInputType
                                      .number,

                              decoration:
                                  const InputDecoration(
                                labelText:
                                    'Fat',
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      Row(
                        children: [

                          Text(
                            'Serving:',
                            style:
                                AppTextStyles
                                    .body,
                          ),

                          const SizedBox(
                              width: 14),

                          IconButton(
                            onPressed: () {

                              if (serving >
                                  1) {

                                setState(() {
                                  serving--;
                                });
                              }
                            },

                            icon: const Icon(
                              Icons
                                  .remove_circle,
                            ),
                          ),

                          Text(
                            '$serving',

                            style:
                                AppTextStyles
                                    .subHeading,
                          ),

                          IconButton(
                            onPressed: () {

                              setState(() {
                                serving++;
                              });
                            },

                            icon: const Icon(
                              Icons.add_circle,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 22),

                      SizedBox(
                        width:
                            double.infinity,

                        child: ElevatedButton(
                          onPressed:
                              addCustomFood,

                          style:
                              ElevatedButton.styleFrom(
                            backgroundColor:
                                AppColors
                                    .primaryPink,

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
                            'Add Food',

                            style: TextStyle(
                              color:
                                  Colors.white,

                              fontWeight:
                                  FontWeight
                                      .bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),

              const SizedBox(height: 35),

              // 🌸 RECENT MEALS (WITH EDIT & DELETE)
              Text(
                'Recent Meals',
                style:
                    AppTextStyles.subHeading,
              ),

              const SizedBox(height: 18),

              Container(
                padding:
                    const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius:
                      BorderRadius.circular(
                          24),
                ),

                child: provider.meals.isEmpty

                    ? Text(
                        'No meals added yet',

                        style:
                            AppTextStyles.body,
                      )

                    : Column(
                        children:
                            provider.meals.reversed
                                .map(
                                  (meal) => Padding(
                                    padding:
                                        const EdgeInsets.only(
                                      bottom:
                                          12,
                                    ),

                                    child: Row(
                                      children: [

                                        const Text(
                                          '🍽️',
                                        ),

                                        const SizedBox(
                                            width:
                                                10),

                                        Expanded(
                                          child:
                                              Text(
                                            '${meal.name} • ${meal.calories.toInt()} kcal',

                                            style:
                                                AppTextStyles.body,
                                          ),
                                        ),
                                        
                                        // 🔥 TOMBOL ⋮ (Edit & Delete)
                                        PopupMenuButton<String>(
                                          icon: const Icon(
                                            Icons.more_vert_rounded,
                                            color: AppColors.textDark,
                                            size: 20,
                                          ),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(16),
                                          ),
                                          onSelected: (value) {
                                            if (value == 'edit') {
                                              _showEditDialog(meal);
                                            } else if (value == 'delete') {
                                              _deleteMeal(meal);
                                            }
                                          },
                                          itemBuilder: (context) => [
                                            const PopupMenuItem(
                                              value: 'edit',
                                              child: Row(
                                                children: [
                                                  Icon(Icons.edit_rounded, color: AppColors.primaryPink, size: 20),
                                                  SizedBox(width: 10),
                                                  Text('Edit'),
                                                ],
                                              ),
                                            ),
                                            const PopupMenuItem(
                                              value: 'delete',
                                              child: Row(
                                                children: [
                                                  Icon(Icons.delete_rounded, color: Colors.redAccent, size: 20),
                                                  SizedBox(width: 10),
                                                  Text('Delete'),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                )
                                .toList(),
                      ),
              ),

              const SizedBox(height: 35),

              // 🌸 HEALTH SCORE
              Container(
                width: double.infinity,

                padding:
                    const EdgeInsets.all(24),

                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [

                      AppColors.softPink
                          .withOpacity(
                              0.45),

                      AppColors.lavender
                          .withOpacity(
                              0.15),
                    ],
                  ),

                  borderRadius:
                      BorderRadius.circular(
                          30),
                ),

                child: Column(
                  children: [

                    Text(
                      'Health Score ✨',

                      style: AppTextStyles
                          .subHeading,
                    ),

                    const SizedBox(height: 14),

                    Text(
                      '${(progress * 100).toInt()}/100',

                      style: AppTextStyles
                          .heading
                          .copyWith(
                        fontSize: 42,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      'Keep maintaining balanced meals and nutrition 💖',

                      textAlign:
                          TextAlign.center,

                      style:
                          AppTextStyles.body.copyWith(
                        height: 1.6,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 150),
            ],
          ),
        ),
      ),
    );
  }

  // 🌸 FOOD CARD
  Widget foodCard({
    required String emoji,
    required String title,
    required String category,
    required double calories,

    required double proteinValue,
    required double carbsValue,
    required double fatValue,
  }) {

    return GestureDetector(
      onTap: () {

        addMeal(
          name: title,

          category: category,

          calories: calories,

          proteinValue:
              proteinValue,

          carbsValue:
              carbsValue,

          fatValue:
              fatValue,
        );
      },

      child: Container(
        width: 120,

        padding:
            const EdgeInsets.all(16),

        decoration: BoxDecoration(
          color: Colors.white,

          borderRadius:
              BorderRadius.circular(24),
        ),

        child: Column(
          children: [

            Text(
              emoji,

              style: const TextStyle(
                fontSize: 34,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              title,

              textAlign:
                  TextAlign.center,

              style:
                  AppTextStyles.body.copyWith(
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              '${calories.toInt()} kcal',

              style:
                  AppTextStyles.body.copyWith(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              'P ${proteinValue.toInt()}g',
              style: AppTextStyles.body.copyWith(fontSize: 11),
            ),

            Text(
              'C ${carbsValue.toInt()}g',
              style: AppTextStyles.body.copyWith(fontSize: 11),
            ),

            Text(
              'F ${fatValue.toInt()}g',
              style: AppTextStyles.body.copyWith(fontSize: 11),
            ),
          ],
        ),
      ),
    );
  }

  // 🌸 MACRO CARD
  Widget macroCard({
    required String title,
    required String value,
    required double progress,
  }) {

    return Container(
      padding:
          const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius:
            BorderRadius.circular(
                24),
      ),

      child: Column(
        children: [

          Row(
            mainAxisAlignment:
                MainAxisAlignment
                    .spaceBetween,

            children: [

              Text(
                title,

                style:
                    AppTextStyles
                        .subHeading,
              ),

              Text(
                value,

                style:
                    AppTextStyles.body,
              ),
            ],
          ),

          const SizedBox(height: 14),

          ClipRRect(
            borderRadius:
                BorderRadius.circular(
                    20),

            child:
                LinearProgressIndicator(
              value: progress,

              minHeight: 10,

              backgroundColor:
                  AppColors.softPink,

              valueColor:
                  const AlwaysStoppedAnimation(
                AppColors.primaryPink,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // 🌸 SECTION TITLE
  Widget mealSectionTitle(
    String title,
  ) {

    return Text(
      title,
      style:
          AppTextStyles.subHeading,
    );
  }
}