import 'package:aune_app/presentation/common/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Modern, clean type scale using Plus Jakarta Sans.
/// The brand mark "Aune / Livi" keeps Overlock (see CustomAppName).

TextStyle _base({
  double fontSize = 14,
  FontWeight fontWeight = FontWeight.w400,
  Color color = kcInk700,
  double height = 1.35,
  double letterSpacing = 0,
}) {
  return GoogleFonts.plusJakartaSans(
    fontSize: fontSize,
    fontWeight: fontWeight,
    color: color,
    height: height,
    letterSpacing: letterSpacing,
  );
}

/// Display
final TextStyle kcDisplayStyle =
    _base(fontSize: 32, fontWeight: FontWeight.w800, color: kcInk900, height: 1.15, letterSpacing: -0.5);
final TextStyle kcDisplayWhiteStyle = kcDisplayStyle.copyWith(color: kcWhite);
final TextStyle kcDisplayBoldStyle = kcDisplayStyle;
final TextStyle kcDisplayBoldWhiteStyle = kcDisplayStyle.copyWith(color: kcWhite);

/// Title
final TextStyle kcTitleStyle =
    _base(fontSize: 22, fontWeight: FontWeight.w700, color: kcInk900, height: 1.2, letterSpacing: -0.3);
final TextStyle kcTitleWhiteStyle = kcTitleStyle.copyWith(color: kcWhite);
final TextStyle kcTitleBoldStyle = kcTitleStyle.copyWith(fontWeight: FontWeight.w800);
final TextStyle kcTitleBoldWhiteStyle = kcTitleBoldStyle.copyWith(color: kcWhite);

/// Subtitle
final TextStyle kcSubtitleStyle =
    _base(fontSize: 17, fontWeight: FontWeight.w600, color: kcInk900);
final TextStyle kcSubtitleWhiteStyle = kcSubtitleStyle.copyWith(color: kcWhite);
final TextStyle kcSubtitleBoldStyle = kcSubtitleStyle.copyWith(fontWeight: FontWeight.w700);
final TextStyle kcSubtitleBoldWhiteStyle = kcSubtitleBoldStyle.copyWith(color: kcWhite);

/// Body
final TextStyle kcBodyStyle =
    _base(fontSize: 15, fontWeight: FontWeight.w400, color: kcInk500, height: 1.5);
final TextStyle kcBodyWhiteStyle = kcBodyStyle.copyWith(color: kcWhite);
final TextStyle kcBodyBoldStyle = kcBodyStyle.copyWith(fontWeight: FontWeight.w600, color: kcInk700);
final TextStyle kcBodyBoldWhiteStyle = kcBodyBoldStyle.copyWith(color: kcWhite);

/// Caption / meta
final TextStyle kcCaptionStyle =
    _base(fontSize: 12.5, fontWeight: FontWeight.w400, color: kcInk500, letterSpacing: 0.2);
final TextStyle kcCaptionWhiteStyle = kcCaptionStyle.copyWith(color: kcWhite);
final TextStyle kcCaptionBoldStyle = kcCaptionStyle.copyWith(fontWeight: FontWeight.w600, color: kcInk700);
final TextStyle kcCaptionBoldWhiteStyle = kcCaptionBoldStyle.copyWith(color: kcWhite);

/// Label (small overline-style for tags / chips)
final TextStyle kcLabelStyle = _base(
  fontSize: 11.5,
  fontWeight: FontWeight.w700,
  color: kcPrimaryColor,
  letterSpacing: 1.2,
);
