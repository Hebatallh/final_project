import 'dart:io';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:rive/rive.dart';
import 'package:finalproject/features/auth/presentation/pages/loading_page.dart';
import 'dart:io';
// import 'firebase_options.dart';
// import 'package:flutter/foundation.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // try {
  //   await Firebase.initializeApp()(
  //   options:platform.isAndroid;

  // } catch (_) {
  //   // Firebase not available on this platform (e.g., Web, Windows)
  // }
  await RiveNative.init();

  await Firebase.initializeApp(
    options: Platform.isAndroid
    ? const FirebaseOptions(apiKey: "AIzaSyApIlwnnsmjdI9w2Yd4GX7OF__Vr0ZTuQ0",
     appId: "1:868062695786:android:6ca52b2da6e1d5eb71d513",
      messagingSenderId:  "868062695786",
       projectId: "finalproject-952b8")
       : null,
  );
  try {
    await Firebase.initializeApp();
  } catch (_) {
    // Firebase not available on this platform
  }
  await RiveNative.init();
  runApp(const SpineAIApp());
}

class SpineAIApp extends StatelessWidget {
  const SpineAIApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Spine AI',
      home: const LoadingPage(),
    );
  }
}
