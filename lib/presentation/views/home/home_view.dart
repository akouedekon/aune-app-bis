import 'package:aune_app/presentation/common/app_colors.dart';
import 'package:aune_app/presentation/common/app_style.dart';
import 'package:aune_app/presentation/widgets/custom_button.dart';
import 'package:aune_app/presentation/widgets/fade_slide_in.dart';
import 'package:flutter/material.dart';
import 'package:stacked/stacked.dart';

import 'home_viewmodel.dart';

class HomeView extends StackedView<HomeViewModel> {
  const HomeView({Key? key}) : super(key: key);

  @override
  Widget builder(
    BuildContext context,
    HomeViewModel viewModel,
    Widget? child,
  ) {
    return Scaffold(
      backgroundColor: kcCanvas,
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top bar
              FadeSlideIn(
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        gradient: kcPrimaryGradient,
                        borderRadius: BorderRadius.circular(14),
                        boxShadow: [
                          BoxShadow(
                            color: kcPrimaryColor.withOpacity(0.30),
                            blurRadius: 14,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      alignment: Alignment.center,
                      child: const Icon(Icons.school_rounded,
                          color: kcWhite, size: 22),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Bienvenue",
                              style: kcCaptionStyle.copyWith(
                                  letterSpacing: 1.2,
                                  color: kcInk300,
                                  fontWeight: FontWeight.w600)),
                          Text("Tableau de bord",
                              style:
                                  kcTitleBoldStyle.copyWith(fontSize: 20)),
                        ],
                      ),
                    ),
                    _IconChip(
                      icon: Icons.notifications_none_rounded,
                      onTap: () {},
                    ),
                    const SizedBox(width: 8),
                    _IconChip(
                      icon: Icons.search_rounded,
                      onTap: () {},
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),

              // Hero counter card
              FadeSlideIn(
                delay: const Duration(milliseconds: 120),
                child: _HeroCard(
                  counterLabel: viewModel.counterLabel,
                  onIncrement: viewModel.incrementCounter,
                ),
              ),
              const SizedBox(height: 22),

              FadeSlideIn(
                delay: const Duration(milliseconds: 200),
                child: Text("Actions rapides",
                    style: kcSubtitleBoldStyle.copyWith(fontSize: 16)),
              ),
              const SizedBox(height: 12),

              FadeSlideIn(
                delay: const Duration(milliseconds: 260),
                child: Row(
                  children: [
                    Expanded(
                      child: _ActionTile(
                        title: "Dialog",
                        subtitle: "Afficher une info",
                        icon: Icons.bolt_rounded,
                        iconColor: kcPrimaryColor,
                        iconBg: kcPrimarySurface,
                        onTap: viewModel.showDialog,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _ActionTile(
                        title: "Bottom Sheet",
                        subtitle: "Plus d'options",
                        icon: Icons.layers_rounded,
                        iconColor: kcOrangeColor,
                        iconBg: kcOrangeSurface,
                        onTap: viewModel.showBottomSheet,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22),

              FadeSlideIn(
                delay: const Duration(milliseconds: 320),
                child: Text("Continuer votre parcours",
                    style: kcSubtitleBoldStyle.copyWith(fontSize: 16)),
              ),
              const SizedBox(height: 12),

              FadeSlideIn(
                delay: const Duration(milliseconds: 380),
                child: _LessonCard(
                  tag: "DÉBUTANT",
                  title: "Introduction à Flutter",
                  meta: "12 leçons · 1 h 40",
                  progress: 0.35,
                ),
              ),
              const SizedBox(height: 12),
              FadeSlideIn(
                delay: const Duration(milliseconds: 440),
                child: _LessonCard(
                  tag: "AVANCÉ",
                  title: "Architecture Stacked & MVVM",
                  meta: "8 leçons · 2 h 15",
                  progress: 0.10,
                  accent: kcOrangeColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  HomeViewModel viewModelBuilder(BuildContext context) => HomeViewModel();
}

class _IconChip extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _IconChip({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: kcWhite,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: kcInk100),
          ),
          child: Icon(icon, size: 20, color: kcInk700),
        ),
      ),
    );
  }
}

class _HeroCard extends StatelessWidget {
  final String counterLabel;
  final VoidCallback onIncrement;
  const _HeroCard({required this.counterLabel, required this.onIncrement});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(22, 22, 22, 22),
      decoration: BoxDecoration(
        gradient: kcPrimaryGradient,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: kcPrimaryColor.withOpacity(0.30),
            blurRadius: 22,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: kcWhite.withOpacity(0.16),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text("EN VEDETTE",
                    style: kcCaptionWhiteStyle.copyWith(
                      letterSpacing: 1.6,
                      fontWeight: FontWeight.w700,
                      fontSize: 11,
                    )),
              ),
              const Spacer(),
              const Icon(Icons.trending_up_rounded,
                  color: kcWhite, size: 22),
            ],
          ),
          const SizedBox(height: 16),
          Text("Hello, STACKED 👋",
              style: kcTitleBoldWhiteStyle.copyWith(fontSize: 22)),
          const SizedBox(height: 6),
          Text(counterLabel,
              style: kcBodyWhiteStyle.copyWith(
                  color: kcWhite.withOpacity(0.85), fontSize: 14)),
          const SizedBox(height: 18),
          AppMaterialButton(
            identifier: "home-increment",
            text: "Incrémenter",
            backgroundColor: kcWhite,
            foregroundColor: kcPrimaryColor,
            onPressed: onIncrement,
            leading: const Icon(Icons.add_rounded,
                color: kcPrimaryColor, size: 20),
          ),
        ],
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color iconColor;
  final Color iconBg;
  final VoidCallback onTap;

  const _ActionTile({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.iconColor,
    required this.iconBg,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: kcWhite,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: kcInk100),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: iconBg,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: iconColor, size: 20),
              ),
              const SizedBox(height: 12),
              Text(title, style: kcBodyBoldStyle.copyWith(fontSize: 14.5)),
              const SizedBox(height: 2),
              Text(subtitle,
                  style: kcCaptionStyle.copyWith(color: kcInk500)),
            ],
          ),
        ),
      ),
    );
  }
}

class _LessonCard extends StatelessWidget {
  final String tag;
  final String title;
  final String meta;
  final double progress; // 0..1
  final Color accent;

  const _LessonCard({
    required this.tag,
    required this.title,
    required this.meta,
    required this.progress,
    this.accent = kcPrimaryColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: kcWhite,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: kcInk100),
      ),
      child: Row(
        children: [
          Container(
            width: 54,
            height: 54,
            decoration: BoxDecoration(
              color: accent.withOpacity(0.10),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(Icons.play_circle_fill_rounded,
                color: accent, size: 28),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(tag,
                    style: kcLabelStyle.copyWith(
                        color: accent, letterSpacing: 1.4, fontSize: 10.5)),
                const SizedBox(height: 4),
                Text(title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: kcBodyBoldStyle.copyWith(fontSize: 14.5)),
                const SizedBox(height: 4),
                Text(meta,
                    style:
                        kcCaptionStyle.copyWith(color: kcInk500)),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(99),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 5,
                    backgroundColor: kcInk100,
                    valueColor: AlwaysStoppedAnimation(accent),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
