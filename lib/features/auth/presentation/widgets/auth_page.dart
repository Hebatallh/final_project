import 'package:finalproject/shared/widgets/buttons/base_page.dart';
import 'package:flutter/material.dart';

abstract class AuthPage extends BasePage {
  const AuthPage({super.key});

  @override
  String get screenTitle => 'SpineAI';

  @override
  bool get hasAppBar => false;

  @override
  bool get useAnimationBackground => true;

  Widget buildAuthBody(BuildContext context);

  @override
  Widget buildBody(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
      child: buildAuthBody(context),
    );
  }
}
