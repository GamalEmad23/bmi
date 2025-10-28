
// ignore_for_file: camel_case_types

import 'package:bmi/core/theme/colors.dart';
import 'package:flutter/material.dart';

class customeButton extends StatelessWidget {
  const customeButton({
    super.key,
    required this.text, this.onpressed,
  });

  final String text;
  final void Function()? onpressed; 

  @override
  Widget build(BuildContext context) {
    double h = MediaQuery.sizeOf(context).height;
    double w = MediaQuery.sizeOf(context).width;
    return MaterialButton(
      onPressed:onpressed,
    highlightColor: AppColors.darkPurple,
    splashColor: AppColors.darkPurple,
    color: AppColors.darkPurple,
    minWidth:w*.9,
    height: h*.06,
    shape: BeveledRectangleBorder(borderRadius: BorderRadiusGeometry.circular(5)),
        
    child: Text(text , style: TextStyle(
      color: AppColors.white,
      fontSize: 18,
      fontWeight: FontWeight.w600
    ),),
    );
  }
}