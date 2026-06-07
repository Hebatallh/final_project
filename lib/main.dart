import 'dart:io';

import 'package:finalproject/core/theme/mixins/loading_guard.dart';
import 'package:finalproject/features/auth/presentation/pages/intro/intro_page.dart';
import 'package:finalproject/features/auth/presentation/pages/login_page/login_page.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // ✅ أضف هذا الاستيراد
import 'package:finalproject/features/auth/presentation/pages/loading_page.dart';
import 'firebase_options.dart';

import 'package:finalproject/features/auth/presentation/controller/auth_controller.dart';
import 'package:finalproject/features/auth/presentation/controller/login_controller.dart';
import 'package:finalproject/features/scan/presentation/pages/camera_page.dart';
import 'package:finalproject/features/auth/presentation/pages/intelligence_screen/intelligence_center_screen.dart';
import 'package:finalproject/features/auth/presentation/pages/home_page.dart';
// import 'package:finalproject/div/seed_database.dart';
import 'package:finalproject/features/auth/presentation/pages/progress_tracking_screen.dart';
import 'package:finalproject/features/auth/presentation/pages/profile_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  print("Firebase connected successfully");

  // await seedDatabase();

  runApp(const SpineAIApp());
}

class SpineAIApp extends StatelessWidget {
  const SpineAIApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthController()),
        ChangeNotifierProvider(create: (_) => LoginController()),
      ],
      child: const MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Spine AI',
        home: const ProfileScreen(),
      ),
    );
  }
}
