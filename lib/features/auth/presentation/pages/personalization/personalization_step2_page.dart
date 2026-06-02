import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/core/theme/app_spacing.dart';
import 'package:finalproject/shared/widgets/buttons/app_button.dart';
import '../../controller/personalization_controller.dart';
import '../../widgets/personalization_header.dart';
import '../../widgets/condition_tag_widget.dart';
import 'personalization_step3_page.dart';

class PersonalizationStep2Page extends StatelessWidget {
  final PersonalizationController controller;

  const PersonalizationStep2Page({super.key, required this.controller});

  void _onContinue(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PersonalizationStep3Page(controller: controller),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final sp = AppSpacing.instance;

    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        return Scaffold(
          backgroundColor: AppColors.inputFill,
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const PersonalizationHeader(
                    currentStep: 2,
                    totalSteps: 3,
                    title: 'Any existing conditions?',
                    subtitle: 'Help us understand your spine health better',
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: controller.conditions.map((condition) {
                          return ConditionTagWidget(
                            label: condition.label,
                            isSelected: condition.isSelected,
                            isNone: condition.isNone,
                            onTap: () => controller.toggleCondition(condition.id),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                  sp.verticalMD,
                  AppButton(
                    text: 'Continue',
                    icon: Icons.chevron_right_rounded,
                    isDisabled: !controller.canProceedStep2,
                    onTap: () => _onContinue(context),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
