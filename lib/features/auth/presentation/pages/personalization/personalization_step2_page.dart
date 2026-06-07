import 'package:flutter/material.dart';
import '../../controller/personalization_controller.dart';
import '../../widgets/personalization_header.dart';
import '../../widgets/condition_tag_widget.dart';
import 'personalization_step3_page.dart';
import 'package:finalproject/shared/widgets/pages/base_page.dart';

class PersonalizationStep2Page extends BasePage {
  final PersonalizationController controller;

  const PersonalizationStep2Page({
    super.key,
    required this.controller,
  });

  @override
  bool get useBackgroundGradient => false;
  @override
  bool get usePageAnimation => false;
  @override
  bool get useSafeArea => false;

  void _onContinue(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PersonalizationStep3Page(
          controller: controller,
        ),
      ),
    );
  }

  @override
  Widget buildBody(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        return PersonalizationStepScaffold(
          currentStep: 2,
          totalSteps: 3,
          title: 'Any existing conditions?',
          subtitle: 'Help us understand your spine health better',

          content: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 14,
                  runSpacing: 14,
                  children: controller.conditions.map((condition) {
                    return ConditionTagWidget(
                      label: condition.label,
                      isSelected: condition.isSelected,
                      isNone: condition.isNone,
                      onTap: () =>
                          controller.toggleCondition(condition.id),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),

          isContinueDisabled: !controller.canProceedStep2,
          onContinue: () => _onContinue(context),
        );
      },
    );
  }
}