import 'package:aune_app/presentation/common/app_colors.dart';
import 'package:aune_app/presentation/common/app_style.dart';
import 'package:aune_app/presentation/widgets/custom_app_name.dart';
import 'package:aune_app/presentation/widgets/custom_button.dart';
import 'package:aune_app/presentation/widgets/fade_slide_in.dart';
import 'package:aune_app/presentation/widgets/hint_input_widget.dart';
import 'package:aune_app/presentation/widgets/password_input_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:stacked/stacked.dart';

import 'register_viewmodel.dart';

class RegisterView extends StackedView<RegisterViewModel> {
  const RegisterView({Key? key}) : super(key: key);

  @override
  Widget builder(
    BuildContext context,
    RegisterViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
      backgroundColor: kcCanvas,
      body: Stack(
        children: [
          _TopCurve(),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 24),
              physics: const BouncingScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 6, 20, 0),
                    child: Row(
                      children: [
                        _CircleIconButton(
                          icon: Icons.arrow_back_ios_new_rounded,
                          onTap: () => Navigator.of(context).maybePop(),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Center(
                    child: FadeSlideIn(
                      child: const CustomAppName(fontSize: 64),
                    ),
                  ),
                  const SizedBox(height: 28),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 22),
                    child: FadeSlideIn(
                      delay: const Duration(milliseconds: 120),
                      child: Container(
                        padding: const EdgeInsets.fromLTRB(22, 26, 22, 22),
                        decoration: BoxDecoration(
                          color: kcWhite,
                          borderRadius: BorderRadius.circular(22),
                          boxShadow: [kcSoftShadow],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Créez votre compte ✨",
                              style: kcTitleBoldStyle.copyWith(fontSize: 24),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              "Rejoignez la communauté et commencez à vulgariser vos compétences.",
                              style: kcBodyStyle.copyWith(fontSize: 14),
                            ),
                            const SizedBox(height: 22),

                            HintInputWidget(
                              label: "Nom complet",
                              hint: "Votre identité",
                              textInputAction: TextInputAction.next,
                              suffixIcon: Padding(
                                padding: const EdgeInsets.all(12.0),
                                child: SvgPicture.asset(
                                  "assets/images/user.svg",
                                  width: 20,
                                  height: 20,
                                ),
                              ),
                              keyboardType: TextInputType.name,
                              identifier: "register-identity",
                            ),
                            const SizedBox(height: 16),
                            HintInputWidget(
                              label: "Adresse email",
                              hint: "exemple@aune.app",
                              textInputAction: TextInputAction.next,
                              suffixIcon: Padding(
                                padding: const EdgeInsets.all(12.0),
                                child: SvgPicture.asset(
                                  "assets/images/mail.svg",
                                  width: 20,
                                  height: 20,
                                ),
                              ),
                              keyboardType: TextInputType.emailAddress,
                              identifier: "register-email",
                            ),
                            const SizedBox(height: 16),
                            const PasswordInputWidget(
                              label: "Mot de passe",
                              hint: "Au moins 8 caractères",
                              textInputAction: TextInputAction.done,
                              keyboardType: TextInputType.text,
                              identifier: "register-password",
                            ),
                            const SizedBox(height: 18),
                            AppMaterialButton(
                              identifier: "register-submit",
                              text: "Créer mon compte",
                              gradient: kcPrimaryGradient,
                              elevated: true,
                              onPressed: () {},
                              trailing: const Icon(
                                Icons.arrow_forward_rounded,
                                color: kcWhite,
                                size: 20,
                              ),
                            ),
                            const SizedBox(height: 14),
                            Text.rich(
                              TextSpan(
                                text: "En continuant, vous acceptez nos ",
                                style: kcCaptionStyle.copyWith(fontSize: 12.5),
                                children: [
                                  TextSpan(
                                    text: "Conditions",
                                    style: kcCaptionBoldStyle.copyWith(
                                      color: kcPrimaryColor,
                                      fontSize: 12.5,
                                    ),
                                  ),
                                  const TextSpan(text: " et notre "),
                                  TextSpan(
                                    text: "Politique de confidentialité",
                                    style: kcCaptionBoldStyle.copyWith(
                                      color: kcPrimaryColor,
                                      fontSize: 12.5,
                                    ),
                                  ),
                                  const TextSpan(text: "."),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  FadeSlideIn(
                    delay: const Duration(milliseconds: 240),
                    child: Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Vous avez déjà un compte ?",
                            style: kcBodyStyle.copyWith(fontSize: 14),
                          ),
                          const SizedBox(width: 6),
                          GestureDetector(
                            onTap: viewModel.showLoginView,
                            behavior: HitTestBehavior.opaque,
                            child: Text(
                              "Se connecter",
                              style: kcBodyBoldStyle.copyWith(
                                color: kcPrimaryColor,
                                fontSize: 14,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  RegisterViewModel viewModelBuilder(BuildContext context) =>
      RegisterViewModel();
}

class _TopCurve extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: Container(
        height: 220,
        decoration: const BoxDecoration(
          color: kcPrimarySurface,
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(48),
            bottomRight: Radius.circular(48),
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              top: -30,
              right: -30,
              child: Container(
                width: 140,
                height: 140,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: kcPrimaryColor.withOpacity(0.06),
                ),
              ),
            ),
            Positioned(
              top: 60,
              left: -20,
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: kcOrangeColor.withOpacity(0.10),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CircleIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _CircleIconButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: kcWhite,
      shape: const CircleBorder(),
      elevation: 0,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: kcInk100),
          ),
          child: Icon(icon, size: 16, color: kcInk700),
        ),
      ),
    );
  }
}
