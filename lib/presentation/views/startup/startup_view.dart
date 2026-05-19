import 'package:aune_app/presentation/common/app_colors.dart';
import 'package:aune_app/presentation/common/app_style.dart';
import 'package:aune_app/presentation/widgets/custom_app_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:stacked/stacked.dart';

import 'startup_viewmodel.dart';

class StartupView extends StackedView<StartupViewModel> {
  const StartupView({Key? key}) : super(key: key);

  @override
  Widget builder(
    BuildContext context,
    StartupViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(gradient: kcPrimaryGradient),
        child: Stack(
          children: [
            // Decorative soft circles
            Positioned(
              top: -120,
              right: -80,
              child: _blurredCircle(220, kcWhite.withOpacity(0.10)),
            ),
            Positioned(
              bottom: -100,
              left: -60,
              child: _blurredCircle(200, kcOrangeColor.withOpacity(0.18)),
            ),

            // Brand mark
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const CustomAppName(fontSize: 88, light: true),
                  const SizedBox(height: 12),
                  TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0, end: 1),
                    duration: const Duration(milliseconds: 900),
                    curve: Curves.easeOutCubic,
                    builder: (context, v, _) => Opacity(
                      opacity: v,
                      child: Text(
                        "Vulgarisez vos compétences",
                        style: kcBodyWhiteStyle.copyWith(
                          fontSize: 14,
                          letterSpacing: 2.4,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Loader at the bottom
            Positioned(
              left: 0,
              right: 0,
              bottom: 60,
              child: Column(
                children: [
                  SizedBox(
                    width: 32,
                    height: 32,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.2,
                      color: kcWhite.withOpacity(0.9),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    "Chargement…",
                    style: kcCaptionWhiteStyle.copyWith(
                      color: kcWhite.withOpacity(0.75),
                      letterSpacing: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _blurredCircle(double size, Color color) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color,
        ),
      );

  @override
  StartupViewModel viewModelBuilder(BuildContext context) =>
      StartupViewModel();

  @override
  void onViewModelReady(StartupViewModel viewModel) => SchedulerBinding.instance
      .addPostFrameCallback((timeStamp) => viewModel.runStartupLogic());
}
