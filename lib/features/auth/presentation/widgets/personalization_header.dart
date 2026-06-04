import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/app_spacing.dart';
import 'package:finalproject/core/theme/text_styles.dart';
import 'package:finalproject/shared/widgets/buttons/app_button.dart';

/// ==========================================================
/// Personalization Header
/// هيدر مشترك بين الـ 3 خطوات (عنوان + شريط التقدم)
/// ==========================================================
class PersonalizationHeader extends StatelessWidget {
  final int currentStep;
  final int totalSteps;
  final String title;
  final String subtitle;

  const PersonalizationHeader({
    super.key,
    required this.currentStep,
    required this.totalSteps,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Personalization',
              style: AppTextStyles.instance.bodyMedium.copyWith(
                color: cs.onSurfaceVariant,
                letterSpacing: 0.3,
              ),
            ),
            Text(
              'Step $currentStep of $totalSteps',
              style: AppTextStyles.instance.bodyMedium.copyWith(
                color: cs.onSurfaceVariant,
                letterSpacing: 0.3,
              ),
            ),
          ],
        ),
        AppSpacing.instance.verticalXS,

        Builder(
          builder: (context) {
            final safeTotal = totalSteps <= 1 ? 1 : totalSteps;
            final safeCurrentStep = currentStep.clamp(1, safeTotal).toInt();

            final rawProgress = (safeCurrentStep - 1) / (safeTotal - 1);
            final progress = rawProgress.clamp(0.0, 1.0);

            return Column(
              children: [
                SizedBox(
                  height: 14,
                  child: Stack(
                    alignment: Alignment.centerLeft,
                    children: [
                      Container(
                        height: 14,
                        decoration: BoxDecoration(
                          color: cs.outlineVariant,
                          borderRadius: BorderRadius.circular(99),
                        ),
                      ),
                      FractionallySizedBox(
                        widthFactor: progress,
                        child: Container(
                          height: 14,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(99),
                            gradient: LinearGradient(
                              colors: [
                                cs.primary,
                                cs.secondary,
                              ],
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: cs.secondary.withValues(alpha: 0.35),
                                blurRadius: 18,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                        ),
                      ),
                      Positioned.fill(
                        child: IgnorePointer(
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  cs.secondary.withValues(alpha: 0.18),
                                  Colors.transparent,
                                ],
                                begin: Alignment.centerLeft,
                                end: Alignment.centerRight,
                              ),
                              borderRadius: BorderRadius.circular(99),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                AppSpacing.instance.verticalXS,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(totalSteps, (index) {
                    final isCompleted = index < (currentStep - 1);
                    final isActive = index == (currentStep - 1);

                    Color dotColor;
                    if (isActive) {
                      dotColor = cs.secondary;
                    } else if (isCompleted) {
                      dotColor = cs.primary;
                    } else {
                      dotColor = cs.outlineVariant;
                    }

                    final size = isActive ? 14.0 : 10.0;

                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      curve: Curves.easeOut,
                      width: size,
                      height: size,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: dotColor,
                        boxShadow: isActive
                            ? [
                                BoxShadow(
                                  color: cs.secondary.withValues(alpha: 0.35),
                                  blurRadius: 12,
                                ),
                              ]
                            : null,
                      ),
                    );
                  }),
                ),

                AppSpacing.instance.verticalLG,
              ],
            );
          },
        ),

        Text(title, style: AppTextStyles.instance.displaySmall),
        AppSpacing.instance.verticalXS,

        Text(subtitle, style: AppTextStyles.instance.titleLarge),
      ],
    );
  }
}

/// ==========================================================
/// Personalization Step Scaffold
/// Scaffold مشترك بين خطوات الـ Personalization
/// ==========================================================
class PersonalizationStepScaffold extends StatelessWidget {
  final int currentStep;
  final int totalSteps;
  final String title;
  final String subtitle;
  final Widget content;
  final bool isContinueDisabled;
  final VoidCallback onContinue;
  final Widget? bottom;

  const PersonalizationStepScaffold({
    super.key,
    required this.currentStep,
    required this.totalSteps,
    required this.title,
    required this.subtitle,
    required this.content,
    required this.isContinueDisabled,
    required this.onContinue,
    this.bottom,
  });

  @override
  Widget build(BuildContext context) {
    final sp = AppSpacing.instance;
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surfaceContainerHighest,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PersonalizationHeader(
                currentStep: currentStep,
                totalSteps: totalSteps,
                title: title,
                subtitle: subtitle,
              ),
              Expanded(child: content),
              if (bottom != null) bottom!,
              sp.verticalMD,
              AppButton(
                text: 'Continue',
                icon: Icons.chevron_right_rounded,
                isDisabled: isContinueDisabled,
                onTap: onContinue,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
