import 'package:aune_app/presentation/common/app_colors.dart';
import 'package:aune_app/presentation/common/app_style.dart';
import 'package:aune_app/presentation/widgets/custom_app_name.dart';
import 'package:aune_app/presentation/widgets/custom_button.dart';
import 'package:aune_app/presentation/widgets/fade_slide_in.dart';
import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'package:stacked/stacked.dart';

import 'main_viewmodel.dart';

class MainView extends StackedView<MainViewModel> {
  const MainView({Key? key}) : super(key: key);

  @override
  Widget builder(
    BuildContext context,
    MainViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
      backgroundColor: kcInk900,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Background photo
          Image.asset(
            "assets/images/intro_background.png",
            width: 100.w,
            height: 100.h,
            fit: BoxFit.cover,
          ),

          // Gradient overlay for legibility
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: const [0.0, 0.45, 1.0],
                colors: [
                  kcInk900.withOpacity(0.10),
                  kcInk900.withOpacity(0.55),
                  kcInk900.withOpacity(0.96),
                ],
              ),
            ),
          ),

          // Top: brand mark
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.only(top: 28, left: 24),
              child: Align(
                alignment: Alignment.topLeft,
                child: FadeSlideIn(
                  child: const CustomAppName(fontSize: 38, light: true),
                ),
              ),
            ),
          ),

          // Bottom: tagline + CTAs
          Align(
            alignment: Alignment.bottomCenter,
            child: SafeArea(
              child: Padding(
                padding:
                    const EdgeInsets.fromLTRB(24, 0, 24, 36),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    FadeSlideIn(
                      delay: const Duration(milliseconds: 120),
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 14),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 8),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: kcWhite.withOpacity(0.10),
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(
                            color: kcWhite.withOpacity(0.20),
                          ),
                        ),
                        child: Text(
                          "PLATEFORME D'APPRENTISSAGE",
                          style: kcCaptionWhiteStyle.copyWith(
                            letterSpacing: 2.2,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                    FadeSlideIn(
                      delay: const Duration(milliseconds: 220),
                      child: Text(
                        "Vulgarisez\nvos compétences.",
                        textAlign: TextAlign.left,
                        style: kcDisplayWhiteStyle.copyWith(
                          fontSize: 38,
                          height: 1.1,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.5,
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    FadeSlideIn(
                      delay: const Duration(milliseconds: 320),
                      child: Text(
                        "Apprenez, partagez et progressez avec une communauté motivée par l'envie de transmettre.",
                        style: kcBodyStyle.copyWith(
                          color: kcWhite.withOpacity(0.78),
                          fontSize: 14.5,
                          height: 1.55,
                        ),
                      ),
                    ),
                    const SizedBox(height: 28),
                    FadeSlideIn(
                      delay: const Duration(milliseconds: 420),
                      child: AppMaterialButton(
                        identifier: "main-login-btn",
                        text: "Se connecter",
                        gradient: kcPrimaryGradient,
                        elevated: true,
                        onPressed: viewModel.showLoginView,
                        trailing: const Icon(
                          Icons.arrow_forward_rounded,
                          color: kcWhite,
                          size: 20,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    FadeSlideIn(
                      delay: const Duration(milliseconds: 500),
                      child: AppMaterialButton(
                        identifier: "main-register-btn",
                        text: "Créer un compte",
                        backgroundColor: kcWhite.withOpacity(0.10),
                        foregroundColor: kcWhite,
                        side: BorderSide(color: kcWhite.withOpacity(0.30)),
                        onPressed: viewModel.showRegisterView,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  MainViewModel viewModelBuilder(BuildContext context) => MainViewModel();
}
