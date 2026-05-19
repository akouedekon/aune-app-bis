import 'package:flutter/material.dart';

/// Brand
const Color kcPrimaryColor = Color(0xFF005CB8);
const Color kcPrimaryColorDark = Color(0xFF003F80);
const Color kcPrimaryColorLight = Color(0xFF2E86E0);
const Color kcPrimarySurface = Color(0xFFEAF3FF); // very light blue tint
const Color kcOrangeColor = Color(0xFFFF9228);
const Color kcOrangeColorDark = Color(0xFFE5761A);
const Color kcOrangeSurface = Color(0xFFFFF1E0);

/// Neutrals
const Color kcInk900 = Color(0xFF0F1A2A); // headings
const Color kcInk700 = Color(0xFF1D2226); // body strong
const Color kcInk500 = Color(0xFF4B5563); // body
const Color kcInk300 = Color(0xFF9CA3AF); // muted
const Color kcInk200 = Color(0xFFD1D5DB); // borders
const Color kcInk100 = Color(0xFFE5E7EB); // dividers
const Color kcInk50 = Color(0xFFF3F4F6); // surfaces
const Color kcCanvas = Color(0xFFF9FAFC); // page background
const Color kcWhite = Colors.white;

/// Legacy aliases (kept to avoid breaking existing refs)
const Color kcDarkGreyColor = kcInk900;
const Color kcMediumGrey = Color(0xFF474A54);
const Color kcLightGrey = Color(0xFFAAA6B9);
const Color kcVeryLightGrey = Color(0xFFE3E3E3);
const Color kcBackgroundColor = kcCanvas;
const Color kcGrayBoldColor = Color(0xFF6F6B80);
const Color kcVioletColor = Color(0xFF130160);

/// Semantic
const Color kcSuccess = Color(0xFF12B76A);
const Color kcDanger = Color(0xFFE5484D);

/// Gradients
const LinearGradient kcPrimaryGradient = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [Color(0xFF0070DB), kcPrimaryColor, Color(0xFF003F80)],
);

const LinearGradient kcAccentGradient = LinearGradient(
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
  colors: [Color(0xFFFFB061), kcOrangeColor],
);

/// Shadows
final BoxShadow kcSoftShadow = BoxShadow(
  color: kcInk900.withOpacity(0.06),
  blurRadius: 24,
  offset: const Offset(0, 8),
);

final BoxShadow kcRaisedShadow = BoxShadow(
  color: kcPrimaryColor.withOpacity(0.25),
  blurRadius: 22,
  offset: const Offset(0, 10),
);
