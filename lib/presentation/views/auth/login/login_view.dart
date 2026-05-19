import 'package:aune_app/presentation/common/app_colors.dart';
import 'package:aune_app/presentation/common/app_style.dart';
import 'package:aune_app/presentation/common/ui_helpers.dart';
import 'package:aune_app/presentation/widgets/custom_app_name.dart';
import 'package:aune_app/presentation/widgets/custom_button.dart';
import 'package:aune_app/presentation/widgets/hint_input_widget.dart';
import 'package:aune_app/presentation/widgets/password_input_widget.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';
import 'package:flutter_svg/flutter_svg.dart';

import 'login_viewmodel.dart';

class LoginView extends StackedView<LoginViewModel> {
  const LoginView({Key? key}) : super(key: key);

  @override
  Widget builder(
    BuildContext context,
    LoginViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.only(left: 25.0, right: 25.0, top: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Center(
                  child: CustomAppName(),
                ),
                verticalSpaceMedium,
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    "Veuillez remplir les champs ci-dessous pour vous connecter",
                    style: kcBodyStyle.copyWith(fontSize: 15),
                    textAlign: TextAlign.center,
                  ),
                ),
                verticalSpaceMedium,
                Text(
                  "Connexion",
                  style: kcTitleStyle.copyWith(
                      fontSize: 28, color: const Color(0xFF1D2226)),
                ),
                Text(
                  "Veuillez vous connecter à votre compte.",
                  style: kcTitleStyle.copyWith(
                      color: const Color(0xFF1D2226), fontSize: 13),
                ),
                verticalSpaceMedium,
                HintInputWidget(
                    label: "Adresse email",
                    textInputAction: TextInputAction.next,
                    suffixIcon: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: SvgPicture.asset(
                        "assets/images/mail.svg",
                        width: 24,
                        height: 24,
                      ),
                    ),
                    keyboardType: TextInputType.emailAddress,
                    identifier: "email"),
                verticalSpaceNormal,
                PasswordInputWidget(
                    label: "Mot de passe",
                    textInputAction: TextInputAction.done,
                    keyboardType: TextInputType.name,
                    identifier: ""),
                verticalSpaceMedium,
                AppMaterialButton(
                  identifier: "",
                  backgroundColor: kcPrimaryColor,
                  child: Text(
                    "Se connecter",
                    style: kcBodyWhiteStyle.copyWith(
                        fontWeight: FontWeight.w400, fontSize: 16),
                  ),
                ),
                verticalSpaceSmall,
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                        onPressed: () {},
                        child: Text(
                          "Mot de passe oublié ?",
                          style: kcBodyStyle.copyWith(
                              color: kcOrangeColor, fontSize: 15),
                        )),
                  ],
                ),
                verticalSpaceMedium,
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "Vous n’avez pas de compte ?",
                      style: kcBodyStyle.copyWith(fontSize: 14),
                    ),
                    horizontalSpaceTiny,
                    GestureDetector(
                      onTap: () {
                        viewModel.showRegisterView();
                      },
                      child: Text(
                        "S'inscrire",
                        style: kcBodyStyle.copyWith(
                            color: kcPrimaryColor, fontSize: 14),
                      ),
                    )
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  LoginViewModel viewModelBuilder(
    BuildContext context,
  ) =>
      LoginViewModel();
}
