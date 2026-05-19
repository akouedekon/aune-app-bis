import 'package:aune_app/presentation/common/app_colors.dart';
import 'package:aune_app/presentation/common/app_style.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomAppName extends StatelessWidget {
  const CustomAppName({super.key});

  @override
  Widget build(BuildContext context) {
    return RichText(
        text: TextSpan(
            text: "Au",
            style: GoogleFonts.overlock(
                color: kcPrimaryColor,
                fontSize: 60,
                fontWeight: FontWeight.w700),
            children: [
          TextSpan(
              text: "ne",
              style: GoogleFonts.overlock(
                  color: kcOrangeColor,
                  fontSize: 60,
                  fontWeight: FontWeight.w700))
        ]));
  }
}
