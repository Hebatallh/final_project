import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:rive/rive.dart';
import 'package:finalproject/features/auth/presentation/pages/loading_page.dart';
import 'firebase_options.dart';
import 'core/theme/theme_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await RiveNative.init();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  print("Firebase connected successfully");

  await ThemeController.init();

  runApp(const SpineAIApp());
}

class SpineAIApp extends StatelessWidget {
  const SpineAIApp({super.key});

  @override
  Widget build(BuildContext context) {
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
    );
  }
}
