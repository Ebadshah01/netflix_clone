import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:netflix/resources/extension/custom_padding.dart';
import 'package:netflix/resources/theme/color_scheme.dart';

// ignore: must_be_immutable
class CustomNavContainer extends StatelessWidget {
  final String title;
  final Color? borderColor;
  bool isBorderRadius;
  final Color bgcolor;
  final VoidCallback? onTap;
  CustomNavContainer({
    super.key,
    required this.title,
    this.borderColor,
    this.isBorderRadius = false,
     this.bgcolor = themeColor,
     this.onTap, 
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
       // height: 40.h,
      
        decoration: BoxDecoration(
          borderRadius: isBorderRadius ? BorderRadius.circular(10.r) : null,
          color: bgcolor,
          border: borderColor != null ? Border.all(color: borderColor!) : null,
        ),
        child: Center(
          child: Text(
            title,
            style: TextStyle(
              fontSize: 16.sp,
              color: whiteColor,
              // fontWeight: FontWeight.bold,
            ),
          ).paddingSymmetric(vertical: 8.h),
        ),
      ),
    );
  }
}
