import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:netflix/resources/extension/custom_padding.dart';
import 'package:netflix/resources/theme/color_scheme.dart';
import 'package:netflix/utils/routes/route_name.dart';
import 'package:netflix/view/auth/get_started/widget/custom_nav_container.dart';
import 'package:netflix/view/generic_widgets/custom_textfield.dart';

class LoginView extends StatelessWidget {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteColor,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              'Ready To Watch?',
              style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.w500),
            ),
            Text(
              'Enter your email to create or sign in to\nyour account.',
              style: TextStyle(fontSize: 16.sp, color: greyColor),
              textAlign: TextAlign.center,
              maxLines: 2,
            ),
            40.h.verticalSpace,
            CustomTextField(label: 'Email', isBlackTheme: false),
            20.h.verticalSpace,
            CustomNavContainer(title: 'Get Started', isBorderRadius: true,onTap: () {
              Navigator.pushNamed(context, RouteName.signInView);
            },),
          ],
        ).paddingAll(20.h),
      ),
    );
  }
}
