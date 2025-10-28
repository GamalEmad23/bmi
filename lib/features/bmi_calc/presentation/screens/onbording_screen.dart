// ignore_for_file: camel_case_types, unused_local_variable, sized_box_for_whitespace

import 'package:bmi/features/bmi_calc/presentation/widgets/onbording_cart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class OnbordingScreen extends StatefulWidget {
  const OnbordingScreen({super.key});

  @override
  State<OnbordingScreen> createState() => _OnbordingScreenState();
}

class _OnbordingScreenState extends State<OnbordingScreen> {
  @override
  Widget build(BuildContext context) {
    double h = MediaQuery.sizeOf(context).height;
    double w = MediaQuery.sizeOf(context).width;
    return Scaffold(
      body: Container(
        height: h,
        width: w,
        child: Stack(
          children: [
            Positioned(
              bottom: 0,
              child: onbordingCart()),
        
            Positioned(
              right: 0,
              left: 0,
              bottom: h*.44,
              child:SvgPicture.asset("assets/svgs/onbording_image.svg") ),
          ],
        ),
      ),
    );
  }
}
