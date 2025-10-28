// ignore_for_file: public_member_api_docs, sort_constructors_first, prefer_const_constructors_in_immutables

// ignore_for_file: avoid_unnecessary_containers

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import 'package:bmi/core/theme/colors.dart';

class CustomeGenderCart extends StatefulWidget {
  CustomeGenderCart({
    super.key,
    required this.image,
    required this.text,
    required this.ontap,
    required this.isSelected,
  });

  final String image;
  final String text;
  final void Function() ontap;
  final bool isSelected;

  @override
  State<CustomeGenderCart> createState() => _CustomeGenderCartState();
}

class _CustomeGenderCartState extends State<CustomeGenderCart> {
  @override
  Widget build(BuildContext context) {
    double h = MediaQuery.sizeOf(context).height;
    double w = MediaQuery.sizeOf(context).width;
    return GestureDetector(
      onTap: widget.ontap,
      child: Container(
        decoration: BoxDecoration(
          border:
              widget.isSelected
                  ? Border.all(color: AppColors.darkPurple, width: 3)
                  : null,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Container(
              height: h * .14,
              width: w * .3,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: AppColors.textFormFieldColor,
              ),
              child: Padding(
                padding: const EdgeInsets.only(top: 5),
                child: ClipRRect(
                  borderRadius: BorderRadiusGeometry.circular(12),
                  child: SvgPicture.asset(widget.image, fit: BoxFit.cover),
                ),
              ),
            ),

            Text(widget.text),
          ],
        ),
      ),
    );
  }
}
