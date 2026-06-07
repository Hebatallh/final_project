import 'package:flutter/material.dart';
import '../../controller/personalization_controller.dart';
import '../../widgets/personalization_header.dart';
import '../../widgets/frequency_item_widget.dart';
import '../../widgets/summary_card_widget.dart';
import 'package:finalproject/shared/widgets/navigation/main_shell.dart';
import 'package:finalproject/shared/widgets/pages/base_page.dart';

class PersonalizationStep3Page extends BasePage {
  final PersonalizationController controller;

  const PersonalizationStep3Page({super.key, required this.controller});

  @override
  bool get useBackgroundGradient => false;
  @override
  bool get usePageAnimation => false;
  @override
  bool get useSafeArea => false;

  void _onFinish(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Personalization complete! 🎉')),
    );
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const MainShell(),
      ),
    );
  }

  @override
  Widget buildBody(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        return PersonalizationStepScaffold(
          currentStep: 3,
          totalSteps: 3,
          title: 'How often to check in?',
          subtitle: "We'll remind you to track your progress",
          content: SingleChildScrollView(
           child: Column(
            children: controller.frequencies.map((f) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 16),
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
          bottom: SummaryCardWidget(summaryText: controller.summaryText),
          isContinueDisabled: !controller.canProceedStep3,
          onContinue: () => _onFinish(context),
        );
      },
    );
  }
}
