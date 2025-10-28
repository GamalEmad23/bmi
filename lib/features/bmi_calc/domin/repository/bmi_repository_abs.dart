import 'package:bmi/features/bmi_calc/domin/entities/bmi_entity.dart';

abstract class BmiRepositoryAbs {
  Future<BmiEntity> getApiData(double weight, double height);
}