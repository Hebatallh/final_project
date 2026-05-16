import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:rive/rive.dart';
import 'package:finalproject/core/theme/app_spacing.dart';

class AnimatedBackground extends StatefulWidget {
  const AnimatedBackground({
    super.key,
    this.riveAsset = 'assets/RiveAssets/shapes.riv',
    this.backgroundImage = 'assets/Backgrounds/Spline.png',
    this.blurSigmaX = 40,
    this.blurSigmaY = 40,
    this.backgroundBottomOffset,
    this.backgroundLeftOffset,
    this.backgroundWidthFactor = 1.8,
    this.showBackgroundImage = true,
    this.showRive = true,
    this.showBlur = true,
  });

  final String riveAsset;
  final String backgroundImage;
  final double blurSigmaX;
  final double blurSigmaY;
  final double? backgroundBottomOffset;
  final double? backgroundLeftOffset;
  final double backgroundWidthFactor;
  final bool showBackgroundImage;
  final bool showRive;
  final bool showBlur;

  @override
  State<AnimatedBackground> createState() => _AnimatedBackgroundState();
}

class _AnimatedBackgroundState extends State<AnimatedBackground> {
  FileLoader? _fileLoader;

  @override
  void initState() {
    super.initState();
    _initFileLoader();
  }

  void _initFileLoader() {
    _fileLoader?.dispose();
    if (widget.showRive) {
      _fileLoader = FileLoader.fromAsset(
        widget.riveAsset,
        riveFactory: Factory.rive,
      );
    }
  }

  @override
  void didUpdateWidget(AnimatedBackground oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.riveAsset != widget.riveAsset ||
        oldWidget.showRive != widget.showRive) {
      _initFileLoader();
    }
  }

  @override
  void dispose() {
    _fileLoader?.dispose();
    super.dispose();
  }

  void _onRiveLoaded(RiveLoaded loaded) {
    final artboard = loaded.controller.artboard;
    final sm = loaded.controller.stateMachine;
    debugPrint('[Rive] Loaded: ${widget.riveAsset} '
        '| artboard: ${artboard?.name ?? "none"}'
        '${sm != null ? ' | stateMachine: ${sm.name}' : ''}');
  }

  void _onRiveFailed(RiveFailed failed) {
    debugPrint('[Rive] Failed to load: ${widget.riveAsset} — ${failed.error}');
  }

  Widget _riveBuilder(BuildContext context, RiveWidgetState state) {
    return switch (state) {
      RiveLoading() => const SizedBox(),
      RiveFailed() => const SizedBox(),
      RiveLoaded() => RiveWidget(
          controller: state.controller,
          fit: Fit.cover,
        ),
    };
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          final bottomOffset = widget.backgroundBottomOffset ??
              AppSpacing.instance.xxl * 4;
          final leftOffset = widget.backgroundLeftOffset ?? 80.0;

          return Stack(
            children: [
              if (widget.showBackgroundImage)
                RepaintBoundary(
                  child: Positioned(
                    bottom: bottomOffset,
                    left: leftOffset,
                    width: width * widget.backgroundWidthFactor,
                    child: Image.asset(
                      widget.backgroundImage,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              if (widget.showRive && _fileLoader != null)
                RepaintBoundary(
                  child: Positioned.fill(
                    child: RiveWidgetBuilder(
                      fileLoader: _fileLoader!,
                      artboardSelector: ArtboardDefault(),
                      stateMachineSelector: StateMachineDefault(),
                      onLoaded: _onRiveLoaded,
                      onFailed: _onRiveFailed,
                      builder: _riveBuilder,
                    ),
                  ),
                ),
              if (widget.showBlur)
                Positioned.fill(
                  child: BackdropFilter(
                    filter: ImageFilter.blur(
                      sigmaX: widget.blurSigmaX,
                      sigmaY: widget.blurSigmaY,
                    ),
                    child: const SizedBox.expand(),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
