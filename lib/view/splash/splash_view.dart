import 'package:flutter/material.dart';
import 'package:netflix/resources/app_assets.dart';
import 'package:netflix/resources/theme/color_scheme.dart';
import 'package:netflix/utils/routes/route_name.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
   @override
  void initState() {
    Future.delayed(Duration(seconds: 3),(){
      Navigator.pushNamed(context, RouteName.getStarted);
    });
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      body: Center(
        child: Image.asset(AppAssets.netflixlogo),
      ),
    );
  }
}