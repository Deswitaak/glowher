import 'package:flutter/material.dart';
import '../models/bmi_model.dart';

class BMIProvider extends ChangeNotifier {
  BMIModel? bmiData;

  // ✅ TAMBAHAN: Variabel untuk menyimpan input sementara dari TextField
  double tempHeight = 0;
  double tempWeight = 0;

  void calculateBMI({
    required double weight,
    required double height,
  }) {
    double heightMeter = height / 100;
    double bmi = weight / (heightMeter * heightMeter);

    String status = 'Normal';

    if (bmi < 18.5) {
      status = 'Underweight';
    } else if (bmi >= 25) {
      status = 'Overweight';
    }

    bmiData = BMIModel(
      height: height,
      weight: weight,
      bmi: bmi,
      status: status,
    );

    notifyListeners();
  }
}