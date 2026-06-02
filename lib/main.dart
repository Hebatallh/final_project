import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:rive/rive.dart';
import 'package:finalproject/features/auth/presentation/pages/loading_page.dart';
import 'firebase_options.dart';
import 'core/theme/app_theme.dart';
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
<<<<<<< HEAD
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: ThemeController.themeMode,
      builder: (context, themeMode, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Spine AI',
          themeMode: themeMode,
          theme: AppTheme.lightTheme,
          home: const LoadingPage(),
        );
      },
=======
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Spine AI',
      home: SignInPage(),
>>>>>>> 60a7718fa0038509f62c28d28b2dd76b13afb4f6
    );
  }
}
