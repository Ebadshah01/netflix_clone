import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:netflix/resources/app_assets.dart';
import 'package:netflix/resources/theme/color_scheme.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final bool backArrow;
  final Widget? child;
  const CustomAppBar({super.key, this.backArrow = true, this.child});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: bgColor,
      leading: backArrow
          ? Icon(Icons.arrow_back, color: whiteColor)
          : null,
        //  Image(image: AssetImage('')     ),
      title: Image(image: AssetImage(AppAssets.netflixlogo), height: 50.h),
      centerTitle: true,
      actions:      
      child != null
      ? [
        Padding(
          padding: EdgeInsets.only(right: 10.w),
          child: child,
        )
      ]: null,
      //  [
      //   SizedBox(child: child).paddingOnly(right: 10.w)
      //   ],
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
