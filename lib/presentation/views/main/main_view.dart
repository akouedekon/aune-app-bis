import 'package:aune_app/presentation/common/app_style.dart';
import 'package:aune_app/presentation/common/ui_helpers.dart';
import 'package:aune_app/presentation/widgets/custom_button.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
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
      backgroundColor: Theme.of(context).colorScheme.background,
      body: Stack(
        children: [
          Image.asset(
            "assets/images/intro_background.png",
            width: 100.w,
            height: 100.h,
            fit: BoxFit.cover,
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "Livi",
                    style: GoogleFonts.overlock(
                        color: Colors.white,
                        fontSize: 53,
                        fontWeight: FontWeight.w700),
                  ),
                  Container(
                    width: 270,
                    padding: const EdgeInsets.symmetric(vertical: 7),
                    decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(5)),
                    child: Center(
                      child: Text(
                        "VULGARISEZ VOS COMPETENCES",
                        style: kcBodyBoldWhiteStyle.copyWith(fontSize: 17),
                      ),
                    ),
                  ),
                  verticalSpaceMedium,
                  AppMaterialButton(
                    identifier: "",
                    text: "Se connecter",
                    onPressed: () {
                      viewModel.showLoginView();
                    },
                    backgroundColor: Colors.black.withOpacity(0.94),
                  ),
                  verticalSpaceSmall,
                  AppMaterialButton(
                    identifier: "",
                    onPressed: () {
                      viewModel.showRegisterView();
                    },
                    backgroundColor: Colors.white.withOpacity(0.85),
                    child: Text(
                      "S'inscrire",
                      style: kcBodyBoldStyle.copyWith(fontSize: 15),
                    ),
                  ),
                  verticalSpaceLarge
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  @override
  MainViewModel viewModelBuilder(
    BuildContext context,
  ) =>
      MainViewModel();
}
