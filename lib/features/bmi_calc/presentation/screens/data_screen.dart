// ignore_for_file: camel_case_types, unused_local_variable, body_might_complete_normally_nullable

import 'package:bmi/core/theme/colors.dart';
import 'package:bmi/features/bmi_calc/presentation/screens/details_screen.dart';
import 'package:bmi/features/bmi_calc/presentation/widgets/custome_button.dart';
import 'package:bmi/features/bmi_calc/presentation/widgets/custome_gender.dart';
import 'package:bmi/features/bmi_calc/presentation/widgets/custome_text_formfield.dart';
import 'package:flutter/material.dart';


class DataScreen extends StatefulWidget {
  const DataScreen({super.key});

  @override
  State<DataScreen> createState() => _DataScreenState();
}

class _DataScreenState extends State<DataScreen> {
  GlobalKey<FormState> global = GlobalKey();
  TextEditingController name = TextEditingController();
  TextEditingController birthData = TextEditingController();
  TextEditingController height = TextEditingController();
  TextEditingController weight = TextEditingController();

  @override
  Widget build(BuildContext context) {
    double h = MediaQuery.sizeOf(context).height;
    double w = MediaQuery.sizeOf(context).width;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        title: Text(
          "BMI",
          style: TextStyle(
            color: AppColors.green,
            fontWeight: FontWeight.w900,
            fontSize: 40,
            letterSpacing: 7,
          ),
        ),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        child: Form(
          key: global,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //
              CustomeTextFormField(
                text: "Name",
                fillColor: AppColors.textFormFieldColor,
                controller: name,
                type: TextInputType.text,
                 valid: (String? value) { 
                  if (value!.isEmpty) {
                    return "You should enter your name ";
                  }
                  },
              ),
              //
              CustomeTextFormField(
                text: "Age",
                fillColor: AppColors.textFormFieldColor,
                controller: birthData,
                type: TextInputType.number,
                 valid: (String? value) { 
                  if (value!.isEmpty) {
                    return "You should enter your age";
                  }
                  },
              ),
              //
              CustomeGender(text: "Choose Gender"),
              //
              CustomeTextFormField(
                fillColor: AppColors.textFormFieldColor,
                controller: height,
                alignText: true,
                text: "Your Height(cm)",
                type: TextInputType.number,
                prefixIcon: Icon(Icons.remove),
                suffixIcon: Icon(Icons.add_outlined), 
                valid: (String? value) { 
                   if (value!.isEmpty) {
                    return "You should enter your height";
                  }
                 },
              ),
              //
               CustomeTextFormField(
                fillColor: AppColors.textFormFieldColor,
                controller: weight,
                alignText: true,
                text: "Your Weight(kg)",
                type: TextInputType.number,
                prefixIcon: Icon(Icons.remove),
                suffixIcon: Icon(Icons.add_outlined),
                 valid: (String? value) {
                   if (value!.isEmpty) {
                    return "You should enter your weight";
                  }
                   },
              ),
             //
             Center(
               child: customeButton(text: "Calculate BMI" , onpressed: () {
                if (global.currentState!.validate()) {
                  
                   Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context) =>  DetailsScreen(
                    name: name.text,
                    age: birthData.text,
                    height: double.tryParse(height.text) ?? 0.0,
                    weight: double.tryParse(weight.text) ?? 0.0,
                    gender: myGender,
                 ),), (route) => false,);
                }
               },),
             )

            ],
          ),
        ),
      ),
    );
  }
}

// Future<BmiResponse> getApiData(double weight, double height) async {
//   Dio dio = Dio();
//   Response response = await dio.get(
//     "https://api.apiverve.com/v1/bmicalculator",
//     queryParameters: {
//       "weight": weight,
//       "height": height,
//       "unit": "metric",
//     },
//     options: Options(
//       headers: {
//         "x-api-key": "5269dd9a-af37-49de-9b82-10f4da624a7a",
//         "Accept": "application/json",
//       },
//     ),
//   );

//   return BmiResponse.fromJson(response.data);
// }

