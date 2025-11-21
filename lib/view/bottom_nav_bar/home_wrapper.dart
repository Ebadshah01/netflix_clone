import 'package:flutter/material.dart';
import 'package:netflix/view/auth/login_view.dart';
import 'package:netflix/view/bottom_nav_bar/bottom_nav_bar.dart';
import '../home_view/home_view.dart';

class HomeWrapper extends StatefulWidget {
  const HomeWrapper({super.key});

  @override
  State<HomeWrapper> createState() => _HomeWrapperState();
}

class _HomeWrapperState extends State<HomeWrapper> {
  int currentIndex = 0;

  final List<Widget> screens = [
    HomeView(selectedScreen: 'assets/images/srk.png'),
    const LoginView(),
    const LoginView(),
    const LoginView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      body: screens[currentIndex],

      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: currentIndex,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
      ),
    );
  }
}
