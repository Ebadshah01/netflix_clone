import 'package:flutter/material.dart';
import 'package:netflix/utils/routes/route_name.dart';
import 'package:netflix/view/all_screens/screen_view.dart';
import 'package:netflix/view/auth/get_started/getstarted_view.dart';
import 'package:netflix/view/auth/login_view.dart';
import 'package:netflix/view/auth/sign_in_view.dart';
import 'package:netflix/view/splash/splash_view.dart';

class Routes {
  static Route<MaterialPageRoute>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RouteName.splash:
        return pushTo(SplashView());
      case RouteName.getStarted:
        return pushTo(GetstartedView());
      case RouteName.loginView:
        return pushTo(LoginView());
      case RouteName.signInView:
        return pushTo(SignInView());
      case RouteName.screenView:
        return pushTo(ScreenView());
      //  case RouteName.profileView:
       // return pushTo(ProfileView());

      // case RouteName.homeView:
      //   return pushTo(HomeView());

      default:
        return pushTo(Scaffold(body: Center(child: Text("No data found"))));
    }
  }

  static Route<MaterialPageRoute<dynamic>>? pushTo(Widget screen) =>
      MaterialPageRoute(builder: (context) => screen);
}
