import 'package:aune_app/presentation/common/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Brand mark — "Au" (primary blue) + "ne" (accent orange).
/// Animates in with a subtle fade + slide when [animate] is true.
class CustomAppName extends StatelessWidget {
  final double fontSize;
  final bool light;
  final bool animate;

  const CustomAppName({
    super.key,
    this.fontSize = 56,
    this.light = false,
    this.animate = true,
  });

  @override
  Widget build(BuildContext context) {
    final Color blue = light ? kcWhite : kcPrimaryColor;
    final Color orange = light ? const Color(0xFFFFC589) : kcOrangeColor;

    final Widget mark = RichText(
      text: TextSpan(
        text: "Au",
        style: GoogleFonts.overlock(
          color: blue,
          fontSize: fontSize,
          fontWeight: FontWeight.w700,
          height: 1,
        ),
        children: [
          TextSpan(
            text: "ne",
            style: GoogleFonts.overlock(
              color: orange,
              fontSize: fontSize,
              fontWeight: FontWeight.w700,
              height: 1,
            ),
          ),
        ],
      ),
    );

    if (!animate) return mark;

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, (1 - value) * 10),
            child: child,
          ),
        );
      },
      child: mark,
    );
  }
}
