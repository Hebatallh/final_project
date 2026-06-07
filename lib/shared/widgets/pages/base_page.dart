import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'package:finalproject/core/theme/text_styles.dart';
import 'package:finalproject/core/theme/app_gradients.dart';

abstract class BasePage extends StatelessWidget {
  const BasePage({super.key});

  String get screenTitle => '';
  bool get hasAppBar => false;
  bool get useBackgroundGradient => true;
  bool get useSafeArea => true;
  bool get usePageAnimation => true;
  String get appTitle => 'SpineAI';

  // =========================
  // BACKGROUND
  // =========================

  Widget _buildBackground(Widget child) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        gradient: AppGradients.authBackground,
      ),
      child: child,
    );
  }

  // =========================
  // ANIMATION
  // =========================

  Widget _buildPageAnimation(Widget child) {
    if (!usePageAnimation) return child;

    return child
        .animate()
        .fadeIn(duration: 500.ms)
        .slideY(
          begin: 0.05,
          end: 0,
          duration: 700.ms,
          curve: Curves.easeOutCubic,
        );
  }

  // =========================
  // BUILD
  // =========================

  @override
  Widget build(BuildContext context) {
    final content = useSafeArea
        ? SafeArea(child: buildBody(context))
        : buildBody(context);

    final animatedContent = _buildPageAnimation(content);

    return Scaffold(
      backgroundColor: useBackgroundGradient
          ? Colors.transparent
          : Theme.of(context).scaffoldBackgroundColor,
      appBar: hasAppBar
          ? AppBar(
              centerTitle: true,
              backgroundColor: Colors.transparent,
              elevation: 0,
              scrolledUnderElevation: 0,
              iconTheme: IconThemeData(
                color: Theme.of(context).colorScheme.onSurface,
              ),
              title: Text(
                screenTitle.isNotEmpty ? screenTitle : appTitle,
                style: AppTextStyles.instance.displaySmall.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
            )
          : null,
      body: useBackgroundGradient
          ? _buildBackground(animatedContent)
          : animatedContent,
    );
  }

  Widget buildBody(BuildContext context);
}

abstract class BasePageStateful extends StatefulWidget {
  const BasePageStateful({super.key});

  String get screenTitle => '';
  bool get hasAppBar => false;
  bool get useBackgroundGradient => true;
  bool get useSafeArea => true;
  bool get usePageAnimation => true;
  String get appTitle => 'SpineAI';

  @override
  State<BasePageStateful> createState();
}

abstract class BasePageState<T extends BasePageStateful> extends State<T> {
  Widget buildBody(BuildContext context);

  Widget _buildBackground(Widget child) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        gradient: AppGradients.authBackground,
      ),
      child: child,
    );
  }

  Widget _buildPageAnimation(Widget child) {
    if (!widget.usePageAnimation) return child;
    return child
        .animate()
        .fadeIn(duration: 500.ms)
        .slideY(
          begin: 0.05,
          end: 0,
          duration: 700.ms,
          curve: Curves.easeOutCubic,
        );
  }

  @override
  Widget build(BuildContext context) {
    final content = widget.useSafeArea
        ? SafeArea(child: buildBody(context))
        : buildBody(context);

    final animatedContent = _buildPageAnimation(content);

    return Scaffold(
      backgroundColor: widget.useBackgroundGradient
          ? Colors.transparent
          : Theme.of(context).scaffoldBackgroundColor,
      appBar: widget.hasAppBar
          ? AppBar(
              centerTitle: true,
              backgroundColor: Colors.transparent,
              elevation: 0,
              scrolledUnderElevation: 0,
              iconTheme: IconThemeData(
                color: Theme.of(context).colorScheme.onSurface,
              ),
              title: Text(
                widget.screenTitle.isNotEmpty ? widget.screenTitle : widget.appTitle,
                style: AppTextStyles.instance.displaySmall.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
            )
          : null,
      body: widget.useBackgroundGradient
          ? _buildBackground(animatedContent)
          : animatedContent,
    );
  }
}