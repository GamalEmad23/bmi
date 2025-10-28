
// ignore_for_file: camel_case_types, unnecessary_import

import 'dart:ui';

import 'package:bmi/core/theme/colors.dart' show AppColors;
import 'package:bmi/features/bmi_calc/presentation/screens/data_screen.dart';
import 'package:bmi/features/bmi_calc/presentation/widgets/custome_button.dart';
import 'package:flutter/material.dart';

class onbordingCart extends StatelessWidget {
  const onbordingCart({
    super.key,});



  @override
  Widget build(BuildContext context) {
    double h = MediaQuery.sizeOf(context).height;
    double w = MediaQuery.sizeOf(context).width;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: w*.05 , vertical: h*.025),
       height: h*.48,
       width: w,
       decoration: BoxDecoration(
        color: AppColors.purble,
        borderRadius: BorderRadius.only(topLeft: Radius.circular(25), topRight: Radius.circular(25))
       ),
    
       child: Column(
        children: [
          SizedBox(height: h*.025,),
          const Text(
            "Know Your Body Better , Get Your BMI Score in Less Than a Minute!" ,
            textAlign:TextAlign.left,
            overflow: TextOverflow.ellipsis,
            maxLines: 3,
             style: TextStyle(
            color: AppColors.white, 
            fontSize: 24,
            fontWeight: FontWeight.w500,
          ),),
    
          SizedBox(height: h*.035,),
    
          const Text("It takes just 30 seconds – and your health is worth it!" , style: TextStyle(
            color: AppColors.offWhite,
            fontSize: 16,
            fontWeight: FontWeight.w400,
          ),),
    
          SizedBox(height: h*.05,),
    
          Divider(height: 2,thickness: 2,),
    
          SizedBox(height: h*.045,),
    
          customeButton(text: "Get Start",onpressed: () => Navigator.of(context).pushAndRemoveUntil(MaterialPageRoute(builder: (context) => DataScreen(),), (route) =>false ,),)
    
        ],
       ),
    );
  }
}
