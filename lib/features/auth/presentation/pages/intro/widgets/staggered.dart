import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class StaggeredItem extends StatelessWidget {
  final Widget child;
  final int index;

  const StaggeredItem({
    super.key,
    required this.child,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return Animate(
      delay: Duration(milliseconds: 120 * index),
      effects: const [
        FadeEffect(duration: Duration(milliseconds: 500)),
        SlideEffect(begin: Offset(0, 0.15), curve: Curves.easeOut),
        ScaleEffect(begin: Offset(0.98, 0.98)),
      ],
      child: child,
    );
  }
}