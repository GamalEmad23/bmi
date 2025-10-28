// ignore_for_file: unnecessary_string_interpolations, unused_local_variable

import 'package:bmi/core/theme/colors.dart';
import 'package:bmi/features/bmi_calc/domin/entities/bmi_entity.dart';
import 'package:bmi/features/bmi_calc/presentation/screens/details_screen.dart';
import 'package:bmi/features/bmi_calc/presentation/widgets/custome_gender.dart';
import 'package:flutter/material.dart';

class BmiCartDetails extends StatelessWidget {
  const BmiCartDetails({super.key, required this.widget, required this.data });

  final DetailsScreen widget;
  final BmiEntity data;
  @override
  Widget build(BuildContext context) {
    double h = MediaQuery.sizeOf(context).height;
    double w = MediaQuery.sizeOf(context).width;
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        SizedBox(height: h * .03),
        Text(
          "${widget.name}",
          style: TextStyle(
            color: AppColors.white,
            fontWeight: FontWeight.w700,
            fontSize: 22,
          ),
        ),

        SizedBox(height: h * .009),
        Text(
          "A ${widget.age} years old ${myGender == true ? "male" : "female"}",
          style: TextStyle(
            color: AppColors.white,
            fontWeight: FontWeight.w400,
            fontSize: 15,
          ),
        ),
        Text(
          "${data.bmi.roundToDouble()}",
          overflow: TextOverflow.ellipsis,
          maxLines: 1,
          style: TextStyle(
            color: AppColors.white,
            fontWeight: FontWeight.bold,
            fontSize: 35,
          ),
        ),
        SizedBox(height: h * .01),

        Text(
          "BMI Calc",
          style: TextStyle(
            color: AppColors.white,
            fontWeight: FontWeight.w500,
            fontSize: 18,
          ),
        ),
        SizedBox(height: h * .01),

        Row(
          children: [
            Column(
              children: [
                Text(
                  "${widget.height}",
                  
                  style: TextStyle(
                    color: AppColors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 22,
                  ),
                ),

                Text(
                  "Height",
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 15,
                    color: AppColors.white,
                  ),
                ),
              ],
            ),

            SizedBox(height: h * .009),

            Container(
              margin: EdgeInsets.all(9),
              color: AppColors.white,
              height: h * .05,
              width: 2,
            ),

            Column(
              children: [
                Text(
                  "${widget.weight}",
                  style: TextStyle(
                    color: AppColors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 22,
                  ),
                ),

                Text(
                  "Weight",
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 15,
                    color: AppColors.white,
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
