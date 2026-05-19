import 'package:flutter/material.dart';

/// Fade + slide-up entrance, with optional delay to stagger.
class FadeSlideIn extends StatelessWidget {
  final Widget child;
  final Duration delay;
  final Duration duration;
  final double offsetY;

  const FadeSlideIn({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 550),
    this.offsetY = 16,
  });

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      curve: Curves.easeOutCubic,
      duration: duration + delay,
      builder: (context, raw, child) {
        final double total =
            (duration.inMilliseconds + delay.inMilliseconds).toDouble();
        final double progressed = raw * total;
        final double afterDelay =
            ((progressed - delay.inMilliseconds) / duration.inMilliseconds)
                .clamp(0.0, 1.0);
        return Opacity(
          opacity: afterDelay,
          child: Transform.translate(
            offset: Offset(0, (1 - afterDelay) * offsetY),
            child: child,
          ),
        );
      },
      child: child,
    );
  }
}
