// ignore_for_file: unused_local_variable

import 'package:bmi/core/theme/colors.dart';
import 'package:bmi/features/bmi_calc/presentation/widgets/custome_gender_cart.dart';
import 'package:flutter/material.dart';

bool myGender = false;

class CustomeGender extends StatefulWidget {
  CustomeGender({super.key, required this.text});

  final String text;

  @override
  State<CustomeGender> createState() => _CustomeGenderState();
}

class _CustomeGenderState extends State<CustomeGender> {
 
  bool isSelected = true;
  @override
  Widget build(BuildContext context) {
    myGender= isSelected;
    double h = MediaQuery.sizeOf(context).height;
    double w = MediaQuery.sizeOf(context).width;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.text,
            style: TextStyle(
              color: AppColors.grey,
              fontWeight: FontWeight.w500,
              fontSize: 16,
            ),
          ),
          SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
            CustomeGenderCart(image: 'assets/svgs/male.svg', text: 'Male', ontap: () {  
              setState(() {
                isSelected = true;
                myGender=isSelected;
              });
            }, isSelected: isSelected,),
            CustomeGenderCart(image: 'assets/svgs/female.svg', text: 'Female', ontap: () { 
            setState(() {
              isSelected = false;
                myGender=isSelected;
            });
             }, isSelected: !isSelected,),
            ]),

          SizedBox(height: 20),
        ],
      ),
    );
  }
}
