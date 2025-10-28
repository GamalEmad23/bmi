// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:bmi/features/bmi_calc/domin/entities/bmi_entity.dart';
import 'package:bmi/features/bmi_calc/domin/repository/bmi_repository_abs.dart';

class BmiUseCase{

  BmiRepositoryAbs _bmiRepositoryAbs;
  BmiUseCase(this._bmiRepositoryAbs);

  Future<BmiEntity>getData(double height , double weight){
    return _bmiRepositoryAbs.getApiData(weight, height);
  }
}
