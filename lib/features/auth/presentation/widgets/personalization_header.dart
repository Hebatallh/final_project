import 'package:flutter/material.dart';
import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/core/theme/app_spacing.dart';
import 'package:finalproject/core/theme/text_styles.dart';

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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ─── Label + Step Number ─────────────────────────
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Personalization',
              style: AppTextStyles.instance.bodySmall.copyWith(
                color: AppColors.mediumGray,
                letterSpacing: 0.3,
              ),
            ),
            Text(
              'Step $currentStep of $totalSteps',
              style: AppTextStyles.instance.bodySmall.copyWith(
                color: AppColors.mediumGray,
                letterSpacing: 0.3,
              ),
            ),
          ],
        ),
        AppSpacing.instance.verticalXS,

        // ─── Progress Bar (Enhanced) ──────────────────────
        // Make step progress more accurate:
        // Step 1 => 0%, Step totalSteps => 100%
        Builder(
          builder: (context) {
            final safeTotal = totalSteps <= 1 ? 1 : totalSteps;
            final safeCurrentStep = currentStep.clamp(1, safeTotal).toInt();

            final rawProgress = (safeCurrentStep - 1) / (safeTotal - 1);
            final progress = rawProgress.clamp(0.0, 1.0);

            return Column(
              children: [
                // Track + Fill with shadow/glow
                SizedBox(
                  height: 10,
                  child: Stack(
                    alignment: Alignment.centerLeft,
                    children: [
                      // Track
                      Container(
                        height: 10,
                        decoration: BoxDecoration(
                          color: AppColors.border,
                          borderRadius: BorderRadius.circular(99),
                        ),
                      ),
                      // Fill
                      FractionallySizedBox(
                        widthFactor: progress,
                        child: Container(
                          height: 10,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(99),
                            gradient: const LinearGradient(
                              colors: [
                                AppColors.primaryBlue,
                                AppColors.spineGlow,
                              ],
                              begin: Alignment.centerLeft,
                              end: Alignment.centerRight,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.spineGlow.withOpacity(0.35),
                                blurRadius: 18,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                        ),
                      ),
                      // Soft overlay glow
                      Positioned.fill(
                        child: IgnorePointer(
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  AppColors.spineGlow.withOpacity(0.18),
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

                // Dots for clearer personalization steps
                AppSpacing.instance.verticalXS,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(totalSteps, (index) {
                    final isCompleted = index < (currentStep - 1);
                    final isActive = index == (currentStep - 1);

                    Color dotColor;
                    if (isActive) {
                      dotColor = AppColors.spineGlow;
                    } else if (isCompleted) {
                      dotColor = AppColors.primaryBlue;
                    } else {
                      dotColor = AppColors.border;
                    }

                    final size = isActive ? 10.0 : 8.0;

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
                                  color: AppColors.spineGlow.withOpacity(0.35),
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

        // ─── Title ───────────────────────────────────────
        Text(title, style: AppTextStyles.instance.headlineMedium),
        AppSpacing.instance.verticalXS,

        // ─── Subtitle ────────────────────────────────────
        Text(subtitle, style: AppTextStyles.instance.bodyMedium),
      ],
    );
  }
}
