// ignore_for_file: unnecessary_brace_in_string_interps, unnecessary_string_interpolations

import 'package:bmi/core/theme/colors.dart';
import 'package:bmi/features/bmi_calc/data/repository/bmi_repository_imp.dart';
import 'package:bmi/features/bmi_calc/domin/use_cases/bmi_use_case.dart';
import 'package:bmi/features/bmi_calc/presentation/screens/data_screen.dart';
import 'package:bmi/features/bmi_calc/presentation/widgets/bmi_cart_details.dart';
import 'package:bmi/features/bmi_calc/presentation/widgets/custome_button.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class DetailsScreen extends StatefulWidget {
  const DetailsScreen({
    super.key,
    required this.height,
    required this.weight,
    required this.name,
    required this.age,
    required this.gender,
  });

  final String name;
  final String age;
  final double height;
  final double weight;
  final bool gender;

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {

  @override
  Widget build(BuildContext context) {
    double h = MediaQuery.sizeOf(context).height;
    double w = MediaQuery.sizeOf(context).width;

    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FutureBuilder(
              future: BmiUseCase(BmiRepositoryImp()).getData(widget.height, widget.weight),
              builder: (BuildContext context, AsyncSnapshot snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Lottie.asset('assets/lottie/loading.json');
                }

                if (snapshot.hasError) {
                  return Lottie.asset('assets/lottie/error.json');
                }

                if (snapshot.hasData ) {
                  final dynamic data = snapshot.data;
                  if (data == null) {
                    return const Center(child: Text('No data found'));
                  }

                  return Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Padding(
                        padding:
                            const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                        child: Container(
                          height: h * .35,
                          width: w,
                          decoration: BoxDecoration(
                            color: AppColors.purble,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              BmiCartDetails(widget: widget, data: data),
                              Image.asset("assets/images/Vector.png"),
                            ],
                          ),
                        ),
                      ),
                      Padding(
                        padding:
                            const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                        child: Container(
                          padding: const EdgeInsets.all(10),
                          height: h * .45,
                          width: w,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            color: AppColors.green,
                          ),
                          child: SingleChildScrollView(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Text(
                                  "${data.risk}",
                                  textAlign: TextAlign.start,
                                  style: TextStyle(
                                    color: AppColors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 22,
                                  ),
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  "${data.summary}",
                                  style: TextStyle(
                                    color: AppColors.white,
                                    fontWeight: FontWeight.w400,
                                    fontSize: 15,
                                  ),
                                ),
                                const SizedBox(height: 15),
                                Text(
                                  "${data.recommendation}",
                                  style: TextStyle(
                                    color: AppColors.white,
                                    fontWeight: FontWeight.w400,
                                    fontSize: 15,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      customeButton(
                        text: "Calculate BMI Again",
                        onpressed: () {
                          
                          Navigator.of(context).pushAndRemoveUntil(
                            MaterialPageRoute(
                              builder: (context) => const DataScreen(),
                            ),
                            (route) => false,
                          );
                        },
                      )
                    ],
                  );
                }

                return const Center(child: Text('No data available'));
              },
            ),
          ],
        ),
      ),
    );
  }
}
