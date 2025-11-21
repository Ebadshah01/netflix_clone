import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:netflix/resources/extension/custom_padding.dart';
import 'package:netflix/resources/theme/color_scheme.dart';
import 'package:netflix/view/generic_widgets/custom_appbar.dart';
import 'package:netflix/view/home_view/view_model/home_view_model.dart';
import 'package:netflix/view/home_view/widget/home_bottom_options.dart';
import 'package:provider/provider.dart';

class HomeView extends StatelessWidget {
  final String selectedScreen;
  const HomeView({super.key, required this.selectedScreen});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<HomeViewModel>(context);
    final List<String> categories = [
      "TV Shows",
      "Movies",
      "Categories",
      "Charming",
      "Feel-Good",
      "Dramedy",
      "Movie",
    ];

    // final movieList = [
    //   {'imglink': 'assets/images/srk.png'},
    //   {'imglink': 'assets/images/money_heist.png'},
    //   {'imglink': 'assets/images/stranger_thing.png'},
    // ];

    return Scaffold(
      appBar: CustomAppBar(
        backArrow: false,
        child: Row(
          children: [
            Icon(Icons.search, color: whiteColor, size: 25.sp),
            10.w.horizontalSpace,
            ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(5.r),
              child: Image(
                image: AssetImage(selectedScreen),
                height: 30.h,
                width: 30.w,
              ),
            ),
          ],
        ),
      ),
      backgroundColor: bgColor,
      body: ListView(
     //   crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          20.h.verticalSpace,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: categories
                .sublist(0, 3)
                .map(
                  (category) => Text(
                    category,
                    style: TextStyle(
                      color: whiteColor,
                      fontWeight: FontWeight.w600,
                      fontSize: 16.sp,
                    ),
                  ),
                )
                .toList(),
          ),
          10.h.verticalSpace,
          CarouselSlider.builder(
            itemCount: provider.urlImages.length,
            itemBuilder: (context, index, realIndex) {
              return Image.asset(provider.urlImages[index], fit: BoxFit.cover);
            },
            options: CarouselOptions(
              height: 300.h,
              autoPlay: true,
              enlargeCenterPage: true,

              //  enableInfiniteScroll: false
              //  onPageChanged: (index, reason) {
              //    provider.updateIndex(index);
              //  },
            ),
          ),

          10.h.verticalSpace,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: categories
                .sublist(3, 7)
                .map(
                  (cat) => Text(
                    cat,
                    style: TextStyle(
                      color: whiteColor,
                      fontWeight: FontWeight.w600,
                      fontSize: 16.sp,
                    ),
                  ),
                )
                .toList(),
          ),
          HomeBottomOptions().paddingSymmetric(vertical: 20.h),

          CustomLabelText(),
          10.h.verticalSpace,
          CustomMovieRow(provider: provider),
        ],
      ),
    );
  }
}

class CustomMovieRow extends StatelessWidget {
  const CustomMovieRow({
    super.key,
    required this.provider,
  });

  final HomeViewModel provider;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(provider.urlImages.length, (index) {
          return Image.asset(
            provider.urlImages[index],
            height: 150.h,
            width: 100.w,
            fit: BoxFit.cover,
          ).paddingOnly(left: 20.w);
        }),
      ),
    );
  }
}

class CustomLabelText extends StatelessWidget {
  const CustomLabelText({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      'Release in the Past Year',
      style: TextStyle(
        fontSize: 20.sp,
        color: whiteColor,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}
