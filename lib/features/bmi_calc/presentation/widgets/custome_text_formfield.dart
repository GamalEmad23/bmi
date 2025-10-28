import 'package:bmi/core/theme/colors.dart';
import 'package:flutter/material.dart';

class CustomeTextFormField extends StatelessWidget {
  const CustomeTextFormField({
    super.key, required this.fillColor, required this.controller, required this.text,  this.suffixIcon,  this.prefixIcon, this.onpressedSuffix, this.onpressedPrefix, required this.type, required this.valid, this.alignText,
  }  );

  final String text;
  final Color fillColor;
  final TextEditingController controller;
  final Icon? suffixIcon;
  final Icon? prefixIcon;
  final void Function()? onpressedSuffix;
  final void Function()? onpressedPrefix;
  final TextInputType type;
  final FormFieldValidator<String>? valid;
  final bool? alignText;
  

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Column(
       crossAxisAlignment: CrossAxisAlignment.start,
       children: [
         Text(text , style: TextStyle(
          color: AppColors.grey,
          fontWeight: FontWeight.w500,
          fontSize: 16,
         ),),
         SizedBox(height: 10,),
         TextFormField(
          controller: controller,
          validator:valid ,
          keyboardType:type ,
          textAlign: alignText == true ?TextAlign.center : TextAlign.start,
          decoration: InputDecoration(
            suffixIcon: suffixIcon,
            prefixIcon: prefixIcon,
            filled: true,
            fillColor:fillColor,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: Colors.transparent)
            ),

            focusedBorder: OutlineInputBorder(
               borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: Colors.transparent)
            ),
          ),
         ),
         SizedBox(height: 20,),
       ],
      ),
    );
  }
}