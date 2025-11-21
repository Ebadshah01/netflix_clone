import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:netflix/resources/extension/custom_padding.dart';
import 'package:netflix/resources/theme/color_scheme.dart';
import 'package:netflix/utils/routes/route_name.dart';
import 'package:netflix/view/auth/get_started/widget/custom_nav_container.dart';
import 'package:netflix/view/generic_widgets/custom_appbar.dart';
import 'package:netflix/view/generic_widgets/custom_textfield.dart';

class SignInView extends StatelessWidget {
  const SignInView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(),
      backgroundColor: bgColor,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CustomTextField(label: 'Email or Phone Number', isBlackTheme: true),
          10.h.verticalSpace,
          CustomTextField(
            label: 'Password',
            isBlackTheme: true,
            isObscureText: true,
          ),
          30.h.verticalSpace,
          CustomNavContainer(
            title: 'Sign In',
            bgcolor: Colors.transparent,
            borderColor: whiteColor,
            isBorderRadius: true,
            onTap: () {
              Navigator.pushNamed(context, RouteName.screenView);
            },
          ),
          20.h.verticalSpace,
          Text(
            'Need Help?',
            style: TextStyle(
              fontSize: 16.sp,
              color: whiteColor,
              fontWeight: FontWeight.bold,
            ),
          ), 10.h.verticalSpace,
          Text(
            'New to Netflix? Sign up now.',
            style: TextStyle(
              fontSize: 16.sp,
              color: whiteColor,
              fontWeight: FontWeight.bold,
            ),
          ),
          20.h.verticalSpace,
          Text(
            "Sign in is protected by Google\nreCAPTCHA to ensure you’re not a bot.\n Learn more.",
            style: TextStyle(
              fontSize: 16.sp,
              color: whiteColor,
            ),textAlign: TextAlign.center,
          ),
        ],
      ).paddingSymmetric(horizontal: 20.w),
    );
  }
}
