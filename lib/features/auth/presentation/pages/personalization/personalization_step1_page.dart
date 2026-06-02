import 'package:flutter/material.dart';
import 'package:finalproject/features/auth/presentation/controller/personalization_controller.dart';
import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/core/theme/app_spacing.dart';
import 'package:finalproject/shared/widgets/buttons/app_button.dart';
import '../../widgets/personalization_header.dart';
import '../../widgets/goal_card_widget.dart';
import 'personalization_step2_page.dart';

class PersonalizationStep1Page extends StatefulWidget {
  const PersonalizationStep1Page({super.key});

  @override
  State<PersonalizationStep1Page> createState() => _PersonalizationStep1PageState();
}

class _PersonalizationStep1PageState extends State<PersonalizationStep1Page> {
  final _controller = PersonalizationController();

  void _onContinue() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PersonalizationStep2Page(controller: _controller),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final sp = AppSpacing.instance;

    return ListenableBuilder(
      listenable: _controller,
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
                    currentStep: 1,
                    totalSteps: 3,
                    title: 'What are your goals?',
                    subtitle: 'Select all that apply to personalize your experience',
                  ),
                  Expanded(
                    child: GridView.builder(
                      padding: const EdgeInsets.only(top: 4),
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        childAspectRatio: 1.0,
                      ),
                      itemCount: _controller.goals.length,
                      itemBuilder: (context, index) {
                        final goal = _controller.goals[index];
                        return GoalCardWidget(
                          icon: goal.icon,
                          iconColor: goal.iconColor,
                          iconBg: goal.iconBg,
                          name: goal.name,
                          isSelected: goal.isSelected,
                          onTap: () => _controller.toggleGoal(goal.id),
                        );
                      },
                    ),
                  ),
                  sp.verticalMD,
                  AppButton(
                    text: 'Continue',
                    icon: Icons.chevron_right_rounded,
                    isDisabled: !_controller.canProceedStep1,
                    onTap: _onContinue,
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
