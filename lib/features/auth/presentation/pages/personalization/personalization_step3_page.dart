import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/core/theme/app_spacing.dart';
import 'package:finalproject/shared/widgets/buttons/app_button.dart';
import '../../controller/personalization_controller.dart';
import '../../widgets/personalization_header.dart';
import '../../widgets/frequency_item_widget.dart';
import '../../widgets/summary_card_widget.dart';
import 'package:finalproject/features/auth/presentation/pages/recommendations_screen.dart';

class PersonalizationStep3Page extends StatelessWidget {
  final PersonalizationController controller;

  const PersonalizationStep3Page({super.key, required this.controller});

 void _onFinish(BuildContext context) {
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(content: Text('Personalization complete! 🎉')),
  );

  Navigator.pushReplacement(
    context,
    MaterialPageRoute(
      builder: (_) => const RecommendationsScreen(),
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
                    currentStep: 3,
                    totalSteps: 3,
                    title: 'How often to check in?',
                    subtitle: "We'll remind you to track your progress",
                  ),
                  Expanded(
                    child: Column(
                      children: controller.frequencies.map((f) {
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: FrequencyItemWidget(
                            title: f.title,
                            description: f.description,
                            isSelected: f.isSelected,
                            onTap: () => controller.selectFrequency(f.id),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                  SummaryCardWidget(summaryText: controller.summaryText),
                  sp.verticalMD,
                  AppButton(
                    text: 'Continue',
                    icon: Icons.chevron_right_rounded,
                    isDisabled: !controller.canProceedStep3,
                    onTap: () => _onFinish(context),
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
