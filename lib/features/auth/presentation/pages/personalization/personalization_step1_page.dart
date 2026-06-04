import 'package:flutter/material.dart';
import 'package:finalproject/features/auth/presentation/controller/personalization_controller.dart';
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
    return ListenableBuilder(
      listenable: _controller,
      builder: (context, _) {
        return PersonalizationStepScaffold(
          currentStep: 1,
          totalSteps: 3,
          title: 'What are your goals?',
          subtitle: 'Select all that apply to personalize your experience',
          content: GridView.builder(
            padding: const EdgeInsets.only(top: 4),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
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
          isContinueDisabled: !_controller.canProceedStep1,
          onContinue: _onContinue,
        );
      },
    );
  }
}
