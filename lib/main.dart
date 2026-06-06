<<<<<<< HEAD
=======
import 'dart:io';

import 'package:finalproject/core/theme/mixins/loading_guard.dart';
import 'package:finalproject/features/auth/presentation/pages/intro/intro_page.dart';
import 'package:finalproject/features/auth/presentation/pages/login_page/login_page.dart';
>>>>>>> 1f7e4471e8e45ca867a43aef840df14cbd3d7f3d
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // ✅ أضف هذا الاستيراد
import 'package:finalproject/features/auth/presentation/pages/loading_page.dart';
import 'firebase_options.dart';
import 'core/theme/theme_controller.dart';

import 'package:finalproject/features/auth/presentation/controller/auth_controller.dart';
import 'package:finalproject/features/auth/presentation/controller/login_controller.dart';
import 'package:finalproject/features/scan/presentation/pages/camera_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  // Firebase connected successfully

  await ThemeController.init();

  runApp(const SpineAIApp());
}

class SpineAIApp extends StatelessWidget {
  const SpineAIApp({super.key});

  @override
  Widget build(BuildContext context) {
<<<<<<< HEAD
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: ThemeController.themeMode,
      builder: (context, mode, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Spine AI',
          themeMode: mode,
          theme: ThemeController.buildLightTheme(),
          darkTheme: ThemeController.buildDarkTheme(),
          
          home: const LoadingPage(),
        );
      },
=======
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthController()),
        ChangeNotifierProvider(create: (_) => LoginController()),
      ],
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Spine AI',
        home: CameraPage(),
      ),
>>>>>>> 1f7e4471e8e45ca867a43aef840df14cbd3d7f3d
    );
  }
}
