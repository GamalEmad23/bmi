class BmiEntity {
  final String height;
  final String weight;
  final double bmi;
  final String risk;
  final String summary;
  final String recommendation;

  const BmiEntity({
    required this.height,
    required this.weight,
    required this.bmi,
    required this.risk,
    required this.summary,
    required this.recommendation,
  });
}

class BmiResponseEntity {
  final String status;
  final String? error;
  final BmiEntity? data;

  const BmiResponseEntity({
    required this.status,
    this.error,
    this.data,
  });
}
