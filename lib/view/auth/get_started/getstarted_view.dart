import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:netflix/resources/app_assets.dart';
import 'package:netflix/resources/theme/color_scheme.dart';
import 'package:netflix/utils/routes/route_name.dart';
import 'package:netflix/view/auth/get_started/widget/custom_nav_container.dart';

class GetstartedView extends StatelessWidget {
  const GetstartedView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Stack(
              children: [
                Container(
                  height: 600.h,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(AppAssets.getStartedImage),
                      //  fit: BoxFit.cover,
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Text(
                    'Unlimited\nentertainment,',
                    style: TextStyle(
                      fontSize: 26.sp,
                      color: whiteColor,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
            Text(
              'one low price.',
              style: TextStyle(
                fontSize: 26.sp,
                color: whiteColor,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            10.h.verticalSpace,
            SingleChildScrollView(
              child: Column(
                children: [
                  Text(
                    "All of Netflix, starting at just\n₹149.",
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: whiteColor,
                      // fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  20.h.verticalSpace,
                  
                  CustomNavContainer(title: 'Get Started',onTap: () {
                    Navigator.pushNamed(context, RouteName.loginView);
                  },),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
