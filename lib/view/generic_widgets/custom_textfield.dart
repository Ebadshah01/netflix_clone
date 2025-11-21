
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:netflix/resources/theme/color_scheme.dart';

class CustomTextField extends StatelessWidget {
  final String label;
  final bool isBlackTheme;
  final bool isObscureText;

  const CustomTextField({
    super.key,
    required this.label,
    this.isBlackTheme = false,
    this.isObscureText = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: isObscureText,
      style: TextStyle(color: isBlackTheme ? whiteColor : Colors.black),
      decoration: InputDecoration(
        fillColor: isBlackTheme ? greyColor.withOpacity(0.5) : whiteColor,
        filled: true,
        label: Text(label),
        labelStyle: TextStyle(
          fontSize: 14.sp,
          fontWeight: FontWeight.bold,
          color: isBlackTheme ? whiteColor : greyColor,
        ),

        border: InputBorder.none,
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
          borderSide: BorderSide(
            color: isBlackTheme ? whiteColor: Colors.green,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
           borderSide: BorderSide(color: greyColor)
        ),
      ),
    );
  }
}
