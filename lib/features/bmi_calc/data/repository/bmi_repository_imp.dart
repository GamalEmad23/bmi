import 'package:bmi/features/bmi_calc/data/models/bmi_model.dart';
import 'package:bmi/features/bmi_calc/domin/entities/bmi_entity.dart';
import 'package:bmi/features/bmi_calc/domin/repository/bmi_repository_abs.dart';
import 'package:dio/dio.dart';

class BmiRepositoryImp extends BmiRepositoryAbs {
  @override
  Future<BmiEntity> getApiData(double weight, double height) async{
      Dio dio = Dio();
      Response response = await dio.get(
    "https://api.apiverve.com/v1/bmicalculator",
    queryParameters: {
      "weight": weight,
      "height": height,
      "unit": "metric",
    },
    options: Options(
      headers: {
        "x-api-key": "5269dd9a-af37-49de-9b82-10f4da624a7a",
        "Accept": "application/json",
      },
    ),
  );

  return BmiModel.fromJson(response.data['data']);
  }
  
}