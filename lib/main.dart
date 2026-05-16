import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:rive/rive.dart';
import 'package:finalproject/features/auth/presentation/pages/loading_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp()(
    options:platform.isAndroid

  } catch (_) {
    // Firebase not available on this platform (e.g., Web, Windows)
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
