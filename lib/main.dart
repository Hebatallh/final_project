import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'firebase_options.dart';
import 'core/theme/theme_controller.dart';
import 'core/theme/app_theme.dart';
import 'core/theme/theme_ripple_switcher.dart';

import 'package:finalproject/features/auth/presentation/controller/auth_controller.dart';
import 'package:finalproject/features/auth/presentation/controller/login_controller.dart';
<<<<<<< HEAD
import 'package:finalproject/features/auth/presentation/pages/splash_screen.dart';
=======
import 'package:finalproject/features/scan/presentation/pages/camera_page.dart';
import 'package:finalproject/features/auth/presentation/pages/intelligence_screen/intelligence_center_screen.dart';
import 'package:finalproject/features/auth/presentation/pages/home_page.dart';
// import 'package:finalproject/div/seed_database.dart';
import 'package:finalproject/features/auth/presentation/pages/progress_tracking_screen.dart';
import 'package:finalproject/features/auth/presentation/pages/profile_screen.dart';
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
<<<<<<< HEAD

  final themeCtrl = ThemeController();
  await themeCtrl.init();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: themeCtrl),
        ChangeNotifierProvider(create: (_) => AuthController()),
        ChangeNotifierProvider(create: (_) => LoginController()),
      ],
      child: const SpineAIApp(),
    ),
  );
=======
  print("Firebase connected successfully");

  // await seedDatabase();

  runApp(const SpineAIApp());
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
}

class SpineAIApp extends StatelessWidget {
  const SpineAIApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeCtrl = context.watch<ThemeController>();

    return ThemeRippleSwitcher(
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Spine AI',
<<<<<<< HEAD
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: themeCtrl.themeMode,
        home: const SplashScreen(),
=======
        home: const ProfileScreen(),
>>>>>>> 58301c8178f51e1d8996bba2f2d13219ec78fdd8
      ),
    );
  }
}
