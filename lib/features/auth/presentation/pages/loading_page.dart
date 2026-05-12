import 'dart:async';

import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/features/auth/presentation/pages/login_page.dart';
import 'package:finalproject/shared/widgets/buttons/base_page.dart';
import 'package:flutter/material.dart';

class LoadingPage extends StatefulWidget {
  const LoadingPage({super.key});

  @override
  State<LoadingPage> createState() => _LoadingPageState();
}

class _LoadingPageState extends State<LoadingPage> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(seconds: 2), _openLogin);
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _openLogin() {
    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) => const _LoadingView();
}

class _LoadingView extends BasePage {
  const _LoadingView();

  @override
  String get screenTitle => 'SpineAI';

  @override
  bool get hasAppBar => false;

  @override
  bool get useAnimationBackground => true;

  @override
  Widget buildBody(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Positioned(
          top: MediaQuery.of(context).size.height * 0.35,
          child: Column(
            children: [
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF00E5FF).withValues(alpha: 0.5),
                      blurRadius: 50,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: CircleAvatar(
                  radius: 50,
                  backgroundColor: Colors.white.withValues(alpha: 0.1),
                  child: ClipOval(
                    child: Image.asset(
                      'assets/images/sticker.png',
                      fit: BoxFit.cover,
                      width: 100,
                      height: 100,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                screenTitle,
                style: const TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryBlue,
                  letterSpacing: 2,
                ),
              ),
              const Text(
                'Smart Spine Health',
                style: TextStyle(
                  fontSize: 16,
                  color: AppColors.darkText,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        Positioned(
          bottom: 80,
          left: 40,
          right: 40,
          child: Column(
            children: [
              const Text(
                'Loading data...',
                style: TextStyle(color: Colors.white70, fontSize: 12),
              ),
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  height: 6,
                  color: Colors.white.withValues(alpha: 0.1),
                  child: const LinearProgressIndicator(
                    backgroundColor: Colors.transparent,
                    color: Color(0xFF00E5FF),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
