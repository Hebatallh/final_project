import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:finalproject/features/auth/presentation/pages/personalization/personalization_step1_page.dart';
import 'package:finalproject/shared/widgets/pages/base_page.dart';
import 'package:finalproject/core/theme/app_raduis.dart';
import 'package:finalproject/core/theme/app_colors.dart';
import 'package:finalproject/core/theme/app_spacing.dart';
import 'intro_page_model.dart';
import 'base_intro_page_widget.dart';

class IntroPage extends BasePageStateful {
  const IntroPage({super.key});

  @override
  bool get useBackgroundGradient => false;
  @override
  bool get usePageAnimation => false;

  @override
  State<IntroPage> createState() => _IntroPageState();
}

class _IntroPageState extends BasePageState<IntroPage> {
  late PageController _pageController;
  int _currentIndex = 0;
  late final IntroPageRepository _repository;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _repository = IntroPageRepository();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentIndex < _repository.getTotalPages() - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 700),
        curve: Curves.easeOutCubic,
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const PersonalizationStep1Page()),
      );
    }
  }

  void _previousPage() {
    if (_currentIndex > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 700),
        curve: Curves.easeOutCubic,
      );
    }
  }

  void _skip() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const PersonalizationStep1Page()),
    );
  }

  @override
  Widget buildBody(BuildContext context) {
    final totalPages = _repository.getTotalPages();
    final pages = _repository.getAllPages();

    return Stack(
      children: [
        PageView.builder(
          controller: _pageController,
          onPageChanged: (index) {
            setState(() => _currentIndex = index);
          },
          itemCount: totalPages,
          itemBuilder: (context, index) {
            final page = pages[index];
            return BaseIntroPageWidget(
              title: page.title,
              description: page.description,
              label: page.label,
              icon: page.icon,
              gradient: page.gradient,
            );
          },
        ),

        Positioned(
          top: 56,
          right: 20,
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: _skip,
              borderRadius: AppRadius.xsRadius,
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
              hoverColor: Colors.transparent,
              focusColor: Colors.transparent,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 8,
                ),
                child: Text(
                  'Skip',
                  style: GoogleFonts.urbanist(
                    color: Colors.grey.shade700,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    letterSpacing: 0.3,
                  ),
                ),
              ),
            ),
          ),
        ).animate().fadeIn(duration: 500.ms),

        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Container(
            padding: const EdgeInsets.only(
              left: 24,
              right: 24,
              top: 30,
              bottom: 32,
            ),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.white.withValues(alpha: 0),
                  Colors.white.withValues(alpha: 0.95),
                  AppColors.surface,
                ],
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    totalPages,
                    (index) {
                      final isActive = index == _currentIndex;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 400),
                        margin: const EdgeInsets.symmetric(horizontal: 5),
                        height: 8,
                        width: isActive ? 28 : 8,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                          color: isActive
                              ? _repository
                                  .getGradientByIndex(_currentIndex)
                                  .colors
                                  .first
                              : Colors.grey.shade300,
                          boxShadow: isActive
                              ? [
                                  BoxShadow(
                                    color: _repository
                                        .getGradientByIndex(_currentIndex)
                                        .colors
                                        .first
                                        .withValues(alpha: 0.35),
                                    blurRadius: 14,
                                    spreadRadius: 1.5,
                                  ),
                                ]
                              : [],
                        ),
                      );
                    },
                  ),
                ).animate().fadeIn(duration: 400.ms),

                AppSpacing.instance.verticalXL,

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _currentIndex > 0
                        ? GestureDetector(
                            onTap: _previousPage,
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.grey.shade100,
                                borderRadius: AppRadius.smdRadius,
                                border: Border.all(
                                  color: Colors.grey.shade300,
                                  width: 1.5,
                                ),
                              ),
                              child: Icon(
                                Icons.arrow_back_ios_new_rounded,
                                size: 18,
                                color: Colors.grey.shade700,
                              ),
                            ),
                          )
                        : const SizedBox(width: 50),

                    Expanded(
                      child: GestureDetector(
                        onTap: _nextPage,
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 180),
                          curve: Curves.easeOut,
                          height: 60,
                          margin: const EdgeInsets.symmetric(horizontal: 12),
                          decoration: BoxDecoration(
                            gradient: _repository.getGradientByIndex(_currentIndex),
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.18),
                              width: 1,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: _repository
                                    .getGradientByIndex(_currentIndex)
                                    .colors
                                    .first
                                    .withValues(alpha: 0.30),
                                blurRadius: 28,
                                spreadRadius: 0,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(18),
                            child: Stack(
                              children: [
                                Positioned.fill(
                                  child: DecoratedBox(
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        begin: Alignment.topCenter,
                                        end: Alignment.bottomCenter,
                                        colors: [
                                          Colors.white.withValues(alpha: 0.22),
                                          Colors.transparent,
                                        ],
                                      ),
                                    ),
                                  ),
                                ),

                                Positioned(
                                  top: -30,
                                  left: -20,
                                  right: -20,
                                  child: Container(
                                    height: 60,
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        colors: [
                                          Colors.white.withValues(alpha: 0.15),
                                          Colors.white.withValues(alpha: 0.04),
                                          Colors.transparent,
                                        ],
                                      ),
                                    ),
                                  ),
                                ),

                                Center(
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        _currentIndex == totalPages - 1
                                            ? 'Get Started'
                                            : 'Continue',
                                        style: GoogleFonts.urbanist(
                                          color: Colors.white,
                                          fontSize: 17,
                                          fontWeight: FontWeight.w700,
                                          letterSpacing: 0.4,
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      const Icon(
                                        Icons.arrow_forward_rounded,
                                        color: Colors.white,
                                        size: 22,
                                      ),
                                    ],
                                  ),
                                ),

                                Positioned.fill(
                                  child: Material(
                                    color: Colors.transparent,
                                    child: InkWell(
                                      borderRadius: BorderRadius.circular(18),
                                      splashColor:
                                          Colors.white.withValues(alpha: 0.10),
                                      highlightColor:
                                          Colors.white.withValues(alpha: 0.05),
                                      onTap: _nextPage,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 50),
                  ],
                )
                    .animate()
                    .fadeIn(duration: 400.ms)
                    .slideY(
                      begin: 0.4,
                      end: 0,
                      duration: const Duration(milliseconds: 700),
                      curve: Curves.easeOutBack,
                    ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
