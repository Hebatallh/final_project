import 'package:flutter/material.dart';
import 'package:finalproject/features/auth/presentation/pages/loading_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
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
