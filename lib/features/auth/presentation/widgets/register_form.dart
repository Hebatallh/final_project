import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:material_symbols_icons/material_symbols_icons.dart';

import 'package:finalproject/core/theme/app_spacing.dart';
import 'package:finalproject/core/theme/app_animations.dart';
import 'package:finalproject/shared/widgets/inputs/molecules/app_text_field.dart';

import '../controller/register_controller.dart';

class SignUpForm extends StatelessWidget {
  final RegisterController controller;

  const SignUpForm({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Username
        AppAnimations.slideInX(
          delay: 200.ms,
          begin: -0.3,
          child: AppTextField(
            hintText: 'Enter your username',
            prefixIcon: Symbols.person,
            controller: controller.usernameController,
          ),
        ),

        SizedBox(height: AppSpacing.mdValue),

        // Email
        AppAnimations.slideInX(
          delay: 250.ms,
          begin: 0.3,
          child: AppTextField(
            hintText: 'Enter your email',
            prefixIcon: Symbols.mail,
            controller: controller.emailController,
            keyboardType: TextInputType.emailAddress,
          ),
        ),

        SizedBox(height: AppSpacing.mdValue),

        // Password
        AppAnimations.slideInX(
          delay: 300.ms,
          begin: -0.3,
          child: AnimatedBuilder(
            animation: controller,
            builder: (context, _) {
              return AppTextField(
                hintText: 'Create a password',
                prefixIcon: Symbols.lock,
                controller:
                    controller.passwordController,
                obscureText:
                    controller.passwordObscured,
                suffixIcon: IconButton(
                  icon: Icon(
                    controller.passwordObscured
                        ? Symbols.visibility
                        : Symbols.visibility_off,
                    size: 22,
                  ),
                  onPressed:
                      controller.togglePassword,
                ),
              );
            },
          ),
        ),

        SizedBox(height: AppSpacing.mdValue),

        // Confirm Password
        AppAnimations.slideInX(
          delay: 350.ms,
          begin: 0.3,
          child: AnimatedBuilder(
            animation: controller,
            builder: (context, _) {
              return AppTextField(
                hintText: 'Confirm your password',
                prefixIcon: Symbols.lock,
                controller: controller.confirmPasswordController,
                obscureText:
                    controller.confirmPasswordObscured,
                suffixIcon: IconButton(
                  icon: Icon(
                    controller.confirmPasswordObscured
                        ? Symbols.visibility
                        : Symbols.visibility_off,
                    size: 22,
                  ),
                  onPressed: controller
                      .toggleConfirmPassword,
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}