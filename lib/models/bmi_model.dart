class BMIModel {

  final double height;

  final double weight;

  final double bmi;

  final String status;

  BMIModel({

    required this.height,

    required this.weight,

    required this.bmi,

    required this.status,
  });

  Map<String, dynamic> toMap() {

    return {

      'height': height,

      'weight': weight,

      'bmi': bmi,

      'status': status,
    };
  }

  factory BMIModel.fromMap(
    Map<String, dynamic> map,
  ) {

    return BMIModel(

      height:
          map['height']
              .toDouble(),

      weight:
          map['weight']
              .toDouble(),

      bmi:
          map['bmi']
              .toDouble(),

      status:
          map['status'],
    );
  }
}