import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'core/themes.dart';
import 'core/constants.dart';
import 'services/firebase_service.dart';
import 'views/desktop/splash_screen.dart';
import 'views/mobile/mobile_base.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await FirebaseService.initialize();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(1920, 1080),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          title: AppConstants.appName,
          theme: AppThemes.lightTheme,
          debugShowCheckedModeBanner: false,
          home: Platform.isWindows || Platform.isLinux || Platform.isMacOS
              ? SplashScreen()
              : MobileBase(),
        );
      },
    );
  }
}
