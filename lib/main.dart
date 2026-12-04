import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:ingalla_mobprog/constants.dart';
import 'package:ingalla_mobprog/screens/home_screen.dart';
import 'package:ingalla_mobprog/screens/profile_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(412, 715),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'MySocial',
          theme: ThemeData(
            useMaterial3: false,
            scaffoldBackgroundColor: appBackground,
            primaryColor: fbPrimary,
            colorScheme: ColorScheme.fromSeed(
              seedColor: fbPrimary,
            ),
            appBarTheme: const AppBarTheme(
              backgroundColor: Colors.white,
              foregroundColor: appTextColor,
              elevation: 1,
            ),
          ),
          home: const HomeScreen(),
          routes: {
            '/profile': (context) => const ProfileScreen(),
          },
        );
      },
    );
  }
}