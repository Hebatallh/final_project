import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class ThemeRippleSwitcher extends StatefulWidget {
  const ThemeRippleSwitcher({super.key, required this.child});
  final Widget child;

  static ThemeRippleSwitcherState of(BuildContext context) =>
      context.findAncestorStateOfType<ThemeRippleSwitcherState>()!;

  @override
  State<ThemeRippleSwitcher> createState() => ThemeRippleSwitcherState();
}

class ThemeRippleSwitcherState extends State<ThemeRippleSwitcher>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  ui.Image? _snapshot;
  Offset _rippleOrigin = Offset.zero;
  bool _animating = false;

  final _repaintKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  Future<void> animateThemeChange(
    Offset origin,
    VoidCallback onSwitch,
  ) async {
    if (_animating) return;
    _animating = true;
    _rippleOrigin = origin;

    final boundary = _repaintKey.currentContext?.findRenderObject()
        as RenderRepaintBoundary?;
    if (boundary == null) {
      onSwitch();
      _animating = false;
      return;
    }
    _snapshot = await boundary.toImage(pixelRatio: 2.0);

    setState(() {});
    _ctrl.value = 0;

    onSwitch();

    await _ctrl.forward();

    setState(() {
      _snapshot = null;
      _animating = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final maxRadius = _maxRadius(size, _rippleOrigin);

    return Directionality(
      textDirection: TextDirection.ltr,
      child: Stack(
        children: [
          RepaintBoundary(
            key: _repaintKey,
            child: widget.child,
          ),
          if (_snapshot != null)
            AnimatedBuilder(
              animation: _ctrl,
              builder: (_, _) {
                final progress = Curves.easeInOutCubic.transform(_ctrl.value);
                final radius = maxRadius * progress;
                return ClipPath(
                  clipper: _CircleClipper(
                    center: _rippleOrigin,
                    radius: radius,
                    invert: true,
                  ),
                  child: RawImage(image: _snapshot),
                );
              },
            ),
        ],
      ),
    );
  }

  double _maxRadius(Size size, Offset origin) {
    final corners = [
      Offset(0, 0),
      Offset(size.width, 0),
      Offset(0, size.height),
      Offset(size.width, size.height),
    ];
    return corners
        .map((c) => (c - origin).distance)
        .reduce((a, b) => a > b ? a : b);
  }
}

class _CircleClipper extends CustomClipper<Path> {
  const _CircleClipper({
    required this.center,
    required this.radius,
    required this.invert,
  });

  final Offset center;
  final double radius;
  final bool invert;

  @override
  Path getClip(Size size) {
    final circle = Path()
      ..addOval(Rect.fromCircle(center: center, radius: radius));
    if (!invert) return circle;

    final full = Path()
      ..addRect(Rect.fromLTWH(0, 0, size.width, size.height));
    return Path.combine(PathOperation.difference, full, circle);
  }

  @override
  bool shouldReclip(_CircleClipper o) =>
      o.radius != radius || o.center != center;
}
