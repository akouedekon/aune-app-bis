# PRD — Aune (Livi) — Refonte UI / UX

## Contexte
Application Flutter (architecture Stacked) « Aune / Livi » — plateforme « Vulgarisez vos compétences ». L'utilisateur a connecté son repo GitHub et a demandé une modernisation de l'interface, du design et de l'UX, en conservant l'identité actuelle (bleu #005CB8 + orange #FF9228, nom « Aune »).

## Choix utilisateur (verbatim)
- Étendue : garder l'identité, moderniser uniquement la UI
- Direction : moderne & épuré
- Couleurs : conserver bleu + orange
- Écrans : refondre l'existant (pas de nouvel écran)
- Animations & micro-interactions : moyen

## Architecture
- Flutter 3, Dart 3.0+
- Stacked + stacked_services (MVVM)
- google_fonts, flutter_svg, responsive_sizer
- Aucune intégration backend ajoutée dans cette itération

## Réalisé (janv. 2026)
### Design system
- `app_colors.dart` : palette enrichie (Ink 50→900, surfaces, gradients, ombres `kcSoftShadow`/`kcRaisedShadow`, alias legacy préservés).
- `app_style.dart` : type scale moderne basée sur **Plus Jakarta Sans** (Display / Title / Subtitle / Body / Caption / Label). Brand mark reste en Overlock.
- `main.dart` : `ThemeData` Material 3, `ColorScheme.fromSeed(kcPrimaryColor)`, status bar transparente, scaffold `kcCanvas`.

### Composants
- `custom_button.dart` : `AppMaterialButton` repensé — pill, animation press (scale 0.98), variants primary / gradient / outlined / ghost, support `leading`/`trailing`, `elevated` shadow.
- `hint_input_widget.dart` + `password_input_widget.dart` : label au-dessus, bordure 14 px, focus animé (bordure bleue + glow), icône toggle œil moderne pour le mot de passe.
- `custom_app_name.dart` : marque animée (fade + slide), variantes light / dark.
- `custom_progress.dart` : nettoyé et const-compatible.
- `fade_slide_in.dart` (nouveau helper) : entrée fondu + slide-up avec délais staggered.

### Écrans
- **Splash (StartupView)** : fond gradient `kcPrimaryGradient`, cercles décoratifs, logo Aune animé (88 pt), tagline letter-spaced, loader bas.
- **Intro (MainView)** : image de fond + overlay 3-stops, marque haut-gauche, badge « PLATEFORME D'APPRENTISSAGE », titre `Vulgarisez vos compétences.`, 2 CTAs (gradient + ghost) animés.
- **Login / Register** : entête courbé `kcPrimarySurface` avec cercles décoratifs, bouton retour circulaire, marque centrée, card formulaire (radius 22, shadow soft) avec inputs modernes, CTA gradient avec flèche, footer switch login/register.
- **Home** : top bar avec logo gradient + chip notifications/search, hero card gradient (`Hello, STACKED`), grille « Actions rapides » (Dialog / Bottom Sheet), section « Continuer votre parcours » avec cards leçon (tag, progress bar, méta).
- **NoticeSheet / InfoAlertDialog** : design cohérent (grip handle, radius 22-28, icônes ronds, CTA `AppMaterialButton`).

## Backlog / Next Actions
- P1 — Câbler logique d'authentification (API, validations, états loading/erreur sur les boutons).
- P1 — Ajouter onboarding multi-step (3 slides) avant l'intro.
- P2 — Dashboard cours dynamique (fetch des leçons réelles, état vide).
- P2 — Profil utilisateur + paramètres + dark mode.
- P2 — Hero/route transitions personnalisées entre écrans.
- P3 — Tests widget (`flutter test`) pour les composants et formulaires.

## Test / Validation
- Flutter n'est pas installé dans l'environnement d'aperçu Emergent — la compilation et les screenshots doivent être exécutés en local (`flutter pub get && flutter run`).
- Toutes les APIs publiques des widgets (params nommés, types, const) ont été conservées ou élargies de façon rétro-compatible (alias couleurs legacy préservés).
