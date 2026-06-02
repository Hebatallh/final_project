import 'dart:io';

import 'package:finalproject/features/auth/presentation/pages/login_page/login_page.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:rive/rive.dart';
import 'package:finalproject/features/auth/presentation/pages/loading_page.dart';
// import 'package:finalproject/features/auth/presentation/pages/intro/base_intro_page.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await RiveNative.init();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  print("Firebase connected successfully");
  runApp(const SpineAIApp());
}

class SpineAIApp extends StatelessWidget {
  const SpineAIApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Spine AI',
      home: SignInPage(),
    );
  }
}