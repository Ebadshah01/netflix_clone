// import 'package:carousel_slider/carousel_slider.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:netflix/resources/theme/color_scheme.dart';
// import 'package:netflix/view/home_view/view_model/home_view_model.dart';
// import 'package:provider/provider.dart';

// class ProfileView extends StatefulWidget {
//   const ProfileView({super.key});

//   @override
//   State<ProfileView> createState() => _ProfileViewState();
// }

// class _ProfileViewState extends State<ProfileView> {

//   @override
//   void initState() {
//     super.initState();
//     // Post frame callback me fetch karo taake context properly available ho
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       Provider.of<HomeViewModel>(context, listen: false).fetchImages();
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: bgColor,
//       body: Consumer<HomeViewModel>(
//         builder: (context, viewModel, child) {
//           if (viewModel.urlImages.isEmpty) {
//             // Loading indicator
//             return const Center(child: CircularProgressIndicator());
//           }

//           return Column(
//             children: [
//               30.h.verticalSpace,
//               SizedBox(
//                 height: 360,
//                 child: CarouselSlider.builder(
//                   itemCount: viewModel.urlImages.length,
//                   itemBuilder: (context, index, realIndex) {
//                     final image = viewModel.urlImages[index];
//                     return Image.network(
//                       image,
//                       fit: BoxFit.cover,
//                       loadingBuilder: (context, child, loadingProgress) {
//                         if (loadingProgress == null) return child;
//                         return const Center(child: CircularProgressIndicator());
//                       },
//                       errorBuilder: (context, error, stackTrace) {
//                         return const Center(child: Icon(Icons.error));
//                       },
//                     );
//                   },
//                   options: CarouselOptions(
//                     height: 400,
//                     autoPlay: true,
//                     enlargeCenterPage: true,
//                     enlargeStrategy: CenterPageEnlargeStrategy.height,
//                   ),
//                 ),
//               ),
//             ],
//           );
//         },
//       ),
//     );
//   }
// }
