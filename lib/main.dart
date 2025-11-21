import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:netflix/utils/routes/route_name.dart';
import 'package:netflix/utils/routes/routes.dart';
import 'package:netflix/view/home_view/view_model/home_view_model.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => HomeViewModel())
      ],
      child: ScreenUtilInit(
        designSize:  const Size(375, 812),
         minTextAdapt: true,
        child: MaterialApp(
          title: 'Flutter Demo',
          theme: ThemeData(
        
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          ),
          onGenerateRoute: Routes.onGenerateRoute,
          initialRoute: RouteName.splash,
          debugShowCheckedModeBanner: false,
         // home: SplashView(),
        ),
      ),
    );
  } 
}
