
import 'package:bmi/features/bmi_calc/domin/entities/bmi_entity.dart';

class BmiModel extends BmiEntity {
  const BmiModel({
    required super.height,
    required super.weight,
    required super.bmi,
    required super.risk,
    required super.summary,
    required super.recommendation,
  });

  factory BmiModel.fromJson(Map<String, dynamic> json) {
    return BmiModel(
      height: json['height'] ?? '',
      weight: json['weight'] ?? '',
      bmi: (json['bmi'] != null) ? (json['bmi'] as num).toDouble() : 0.0,
      risk: json['risk'] ?? '',
      summary: json['summary'] ?? '',
      recommendation: json['recommendation'] ?? '',
    );
  }

}

class BmiResponseModel extends BmiResponseEntity {
  const BmiResponseModel({
    required super.status,
    super.error,
    super.data,
  });

  factory BmiResponseModel.fromJson(Map<String, dynamic> json) {
    return BmiResponseModel(
      status: json['status'],
      error: json['error'],
      data: json['data'] != null ? BmiModel.fromJson(json['data']) : null,
    );
  }


}
