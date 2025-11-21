import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:netflix/resources/extension/custom_navigation.dart';
import 'package:netflix/resources/extension/custom_padding.dart';
import 'package:netflix/resources/theme/color_scheme.dart';
import 'package:netflix/view/generic_widgets/custom_appbar.dart';
import 'package:netflix/view/home_view/home_view.dart';

class ScreenView extends StatelessWidget {
  const ScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    final screenList = [
      {'imglink': 'assets/images/screen_one.png', 'title': 'Ebad'},
      {'imglink': 'assets/images/screen_two.png', 'title': 'Ali'},
      {'imglink': 'assets/images/screen_three.png', 'title': 'Affan'},
      {'imglink': 'assets/images/screen_four.png', 'title': 'Anas'},
      {'imglink': 'assets/images/screen_five.png', 'title': 'Hammad'},
    ];
    return Scaffold(
      backgroundColor: bgColor,
      appBar: CustomAppBar(
       backArrow: false,
        child: Icon(Icons.edit,color: whiteColor,size: 25.sp,),
      ),
      body: Column(
        children: [
          Center(
            child: Text(
              "Who's Watching?",
              style: TextStyle(
                fontSize: 18.sp,
                color: whiteColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          20.h.verticalSpace,
          Expanded(
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 20,
                mainAxisSpacing: 20,
              ),
              itemCount: screenList.length,
              itemBuilder: (context, index) {
                final screens = screenList[index];
                return CustomScreenContsiner(
                  imglink: screens['imglink'] as String,
                  title: screens['title'] as String,
                ).gestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            HomeView(selectedScreen: screenList[index]['imglink']!),
                      ),
                    );
                  },
                );
                // .gestureDetector(
                //   onTap: () {
                //     Navigator.push(
                //       context,
                //       MaterialPageRoute(builder: (context) => HomeView(
                //         selectedScreen: screenList[index]['imglink']!,
                //       )),
                //     );
                //   },
                // );
                // Container(
                //   color: Colors.blueGrey,
                //   child: Column(
                //     children: [
                //       ClipRect(
                //         child: Image.asset(screens['imglink'] as String),
                //       ),
                //     ],
                //   ),
                // );
              },
            ),
          ),
        ],
      ).paddingAll(40),
    );
  }
}

class CustomScreenContsiner extends StatelessWidget {
  final String imglink;
  final String title;
  const CustomScreenContsiner({
    super.key,
    required this.imglink,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Image.asset(imglink, height: 90.h, width: 90.w, fit: BoxFit.cover),
        Text(
          title,
          style: TextStyle(fontSize: 16.sp, color: whiteColor),
        ),
      ],
    );
  }
}
// import 'package:flutter/material.dart';
// import 'package:netflix/resources/theme/color_scheme.dart';
// import 'package:netflix/view/generic_widgets/custom_appbar.dart';

// class ScreenView extends StatelessWidget {
//   const ScreenView({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final screenList = [
//       {'imglink': 'assets/images/screen_one.png', 'title': 'Ebad'},
//       {'imglink': 'assets/images/screen_two.png', 'title': 'Ali'},
//       {'imglink': 'assets/images/screen_three.png', 'title': 'Affan'},
//       {'imglink': 'assets/images/screen_four.png', 'title': 'Anas'},
//       {'imglink': 'assets/images/screen_five.png', 'title': 'Hammad'},
//     ];
//     return Scaffold(
//   backgroundColor: bgColor,
//       // appBar: CustomAppBar(
//       //   backArrow: false,
//       //   child: Icon(Icons.edit, color: whiteColor),
//       // ),

//     );
//   }
// }
