# Project Context

This document provides architectural context, directory structures, dependencies, and configuration details for the VIT Bhopal Mess project.

## Overview

- **Application Name**: VIT Bhopal Mess
- **Version**: `1.2.0+16`
- **Application ID**: `com.shenmareparas.vit_mess`
- **Web App URL**: `https://vitbmess.vercel.app/`
- **Target Audience**: Students of VIT Bhopal University
- **Core Purpose**: Real-time meal discovery based on current day and time, along with menus, search, cart calculation, and ordering helpers for on-campus eateries (Hostel Mess, UnderBelly, Mayuri, and Canteen).

## Repository Structure

```
VIT_Bhopal_Mess/
├── .agents/
│   ├── agents.md               # Instructions and standards for AI coding agents
│   └── project-context.md      # Comprehensive architecture and technical context
├── android/                    # Android host project (Gradle 9.5.0, AGP 9.3.1, Kotlin 2.4.20)
│   ├── app/
│   │   ├── build.gradle        # App module build config (Java 17, namespace, appId)
│   │   └── src/                # Manifests and launcher icons
│   ├── gradle/wrapper/         # Gradle wrapper configuration
│   └── settings.gradle         # Plugin management and plugin versions
├── assets/                     # Images, developer avatars, playstore assets
├── ios/                        # iOS host project (Swift Package Manager, iOS 15.0+ deployment target)
│   └── Runner/
│       └── Info.plist          # Configured with LSApplicationQueriesSchemes for external links
├── lib/
│   ├── main.dart               # Entry point, MultiProvider setup (Theme, Mess, Canteen/Mayuri/UnderBelly), cached firstLaunch check, 1x1 viewport guard, AppScrollBehavior
│   ├── models/
│   │   ├── menu_item.dart      # Unified MenuItem entity model with copyWith
│   │   └── map.dart            # Schedule catalogs and eatery food lists
│   ├── provider/
│   │   ├── theme_provider.dart # Dynamic theme state (System Default, Light, Dark) with M3E Typography.material2025, StyleVariant.material3Expressive, LoadingIndicatorTheme, TooltipTheme, and FadeForwards PageTransitionsTheme
│   │   ├── mess_provider.dart  # Mess schedule, mealTimes, todayName, currentMealNow, messNames mapping, and SharedPreferences persistence
│   │   └── canteen_view_model.dart # EateryViewModel + typed CanteenViewModel, MayuriViewModel, UnderBellyViewModel with cached filters/totals and deep-cloned items
│   ├── screens/
│   │   ├── about.dart          # About page, ResizeImage logo, GentleScaleEntrance, staggered details/actions, and confetti celebration
│   │   ├── canteen.dart        # Thin wrapper around EateryCatalogView<CanteenViewModel>
│   │   ├── generic_cart_screen.dart # Unified cart UI with responsive 2-column checkout, RollingCounterText totals, and mounted-safe item removals
│   │   ├── developer.dart      # Contributor profiles and social links with staggered headers and DevCard entrances
│   │   ├── home_screen.dart    # Main screen holding the four primary tabs with adaptive desktop header and matched Ink/borderRadius controls
│   │   ├── mayuri.dart         # Thin wrapper around EateryCatalogView<MayuriViewModel>
│   │   ├── mess.dart           # Mess menu display dispatching to MessDesktopView on wide screens and compact dialog pickers + reset FAB on mobile
│   │   ├── settings.dart       # App settings using MessProvider.messNames, top-to-bottom StaggeredEntrance cascade, animated checkmarks, and tri-state theme picker
│   │   ├── underbelly.dart     # Thin wrapper around EateryCatalogView<UnderBellyViewModel>
│   │   └── welcome.dart        # Onboarding introduction screen using MessProvider.messNames, MaterialShapeBorder hero badges, and GentleScaleEntrance
│   ├── utils/
│   │   ├── app_motion.dart     # Shared M3E motion tokens, cancellable StaggeredEntrance, GentleScaleEntrance, ContentSwitcher, and RollingCounterText
│   │   ├── color_schemes.dart  # Material UI 3 Expressive color palettes with brand deep greens
│   │   └── floating_snackbar.dart # Custom snackbar utilities
│   └── widgets/
│       ├── desktop_cart_panel.dart # Live order summary sidebar with callback-driven actions, ContentSwitcher, and RollingCounterText totals
│       ├── dev_card.dart       # Developer information card widget with ResizeImage avatars and platform-resilient URL launcher
│       ├── eatery_catalog_view.dart # Shared MVVM catalog view for Canteen, Mayuri, and UnderBelly
│       ├── menu_item_card.dart # Responsive food item card with callback-driven AnimatedSize/AnimatedSwitcher quantity pill, RollingCounterText, and stale-hover reset
│       ├── mess_desktop_view.dart # Desktop/tablet M3E Mess view with hero context header, meal selector cards, and hover-aware dish grid
│       └── responsive_layout.dart # Breakpoints and ResponsiveContentWrapper
├── test/                       # Unit tests for MessProvider and EateryViewModel
│   ├── eatery_view_model_test.dart
│   └── mess_provider_test.dart
├── web/                        # Web host assets and metadata configuration
│   ├── favicon.png             # Web browser favicon
│   ├── icon_circle.png         # Circular icon for web metadata and OpenGraph sharing
│   ├── icons/                  # Web application launcher icons
│   ├── index.html              # HTML entry point with OpenGraph, Twitter Cards, and theme-color meta tags
│   └── manifest.json           # Web app manifest for PWA installation
├── pubspec.yaml                # Package dependencies and asset declarations
└── analysis_options.yaml       # Dart analyzer rules and exclusions
```

## Key Technologies and Packages

- **Framework**: Flutter 3.50+ / Dart 3.14+
- **Design System**: `package:material_ui/material_ui.dart` (`1.14.0`, pure Material 3 Expressive with `Typography.material2025`, `StyleVariant.material3Expressive`, `LoadingIndicator`, `MaterialShapes`) — no direct `cupertino_ui` or `cupertino_icons` usage
- **Architecture**: Model-View-ViewModel (MVVM) powered by `provider`
- **State Management**: `provider` (`ThemeProvider`, `MessProvider`, `CanteenViewModel`, `MayuriViewModel`, `UnderBellyViewModel`)
- **Persistent Storage**: `shared_preferences` (Persisting user preferences, selected mess, and theme mode)
- **Theme Modes**: Tri-state theme support: System Default (default), Light Theme, and Dark Theme
- **Animations and UI**: Shared `AppMotion` helpers (`lib/utils/app_motion.dart`), `confetti`, `introduction_screen`
- **Iconography**: Material `Icons` and `font_awesome_flutter`
- **Utilities**: `intl`, `url_launcher`, `share_plus`, `upgrader`

## Architectural Design (MVVM)

The project strictly follows the Model-View-ViewModel (MVVM) architectural pattern:

- **Model Layer (`lib/models/`)**:
  - `MenuItem`: Encapsulates food item properties (`id`, `name`, `price`, `quantity`, `category`). Free of any UI dependencies.
  - `map.dart`: Contains static food catalogs, pricing lists, caterer information, and store contact phone numbers.
  - `parsers/mess_menu_paser.dart`: Parses mess schedules and resolves the meal slot based on the current timestamp.

- **ViewModel / Provider Layer (`lib/provider/`)**:
  - `MessProvider`: Manages the selected mess index (1: CRCL Mess, 2: Mayuri Mess, 3: AB Girls Mess, 4: Safal Mess), day selection, meal slot, and current meal items. Persists mess choice in `SharedPreferences`. Exposes `messNames` mapping and `currentMessName`.
  - `ThemeProvider`: Manages theme configuration (`ThemeType.system`, `ThemeType.light`, `ThemeType.dark`), persists preference, and builds M3 Expressive theme data with custom chip themes.
  - `CanteenViewModel`: Manages eatery catalog state, category filters, item search, quantity increments/decrements, total price calculation, and cart reset.

- **View Layer (`lib/screens/` and `lib/widgets/`)**:
  - Screens consume providers via `Consumer` or `Provider.of` and never hold internal business logic.
  - Reusable widgets decompose layouts into modular components (`DesktopCartPanel`, `MenuItemCard`, `ResponsiveLayout`, `ResponsiveContentWrapper`, `DevCard`).

## Responsive Web & Desktop Architecture

- **Breakpoints**: Defined in `lib/widgets/responsive_layout.dart`:
  - `mobile`: Width < 640px
  - `tablet`: 640px <= Width < 1024px (with `Breakpoints.isWide` at >= 840px)
  - `desktop`: Width >= 1024px
  - `maxContentWidth`: 1200px
- **Layout Max-Width Boundaries**: Desktop screens wrap primary views in `ResponsiveContentWrapper` to prevent unnatural horizontal stretching on 1080p, 1440p, and 4K monitors (e.g., 640px for About/Settings, 1040px for Mess, and 1240px for eateries).
- **Adaptive Header Navigation**:
  - Wide screens display a centered header navigation bar with labeled icons.
  - Includes an inline 1-click caterer mess switcher dropdown button (`MessProvider.messNames`) directly in the app bar.
  - Includes a quick-access theme toggle icon button in the header.
- **Desktop Live Side-Cart (`DesktopCartPanel`)**:
  - Rendered alongside menu catalogs on desktop viewports (>= 1024px).
  - Displays real-time selected items, quantity increments/decrements, removal, price calculation, and direct WhatsApp or phone order dispatch.
- **Desktop Mess View (`MessDesktopView`)**:
  - Context hero header card showing the active meal badge (`MaterialShapeBorder` with `MaterialShapes.cookie9Sided`), day/meal title, `SERVING NOW` / `TODAY` status pill, meal timing, caterer name, item count, and inline `Now` button.
  - Stadium-shaped day selector chips and 4 equal-width meal selector cards with distinct icons and timings.
  - Responsive hover-aware dish grid with zero-padded index badges and empty state.
- **Multi-Column Catalog Grids**:
  - Dynamically switches from a single-column list on mobile to 2, 3, or 4 columns on tablet and desktop monitors.
- **Desktop Ergonomics**:
  - `MenuItemCard` provides elevation and border animations on mouse hover.
  - Interactive elements specify pointer cursors (`SystemMouseCursors.click`).
  - `AppScrollBehavior` in `lib/main.dart` enables drag scrolling for mouse, trackpad, touch, and stylus devices.
- **Navigation Gesture Safety**:
  - Swipe gestures on `TabBarView` are disabled on Web and desktop platforms (`kIsWeb || isDesktopPlatform || Breakpoints.isDesktop(context)`) to prevent conflicting horizontal page transitions.
- **Web Platform Safety**:
  - Runtime `Platform` checks from `dart:io` are guarded by `!kIsWeb` to prevent crashes on Flutter Web. Mobile-specific APIs (`SystemChrome.setPreferredOrientations`, `UpgradeAlert`) run only on native platforms.

## Motion System

- **Centralized Tokens (`lib/utils/app_motion.dart`)**: Material 3 durations (`180ms`, `260ms`, `320ms`), curves (`Easing.standard`, `Easing.emphasizedDecelerate`, `Easing.emphasizedAccelerate`), and capped stagger delays (`35ms` step, max index `8`).
- **Reusable Primitives**:
  - `StaggeredEntrance`: Subtle fade + directional slide for lists, cards, and headers.
  - `GentleScaleEntrance`: Scale + fade for hero shapes and logos.
  - `ContentSwitcher`: Fade + slide `AnimatedSwitcher` for meal/day changes, empty states, and populated catalogs.
  - `RollingCounterText`: Vertical rolling numeric ticker for cart quantities, item counts, and totals.
- **Navigation Transitions**: Configured in `ThemeData.pageTransitionsTheme` using `FadeForwardsPageTransitionsBuilder` across all platforms.
- **Accessibility**: All motion helpers check `MediaQuery.disableAnimationsOf(context)` and render instant transitions when reduced motion is enabled.

## Android Configuration Details

- **Compile SDK**: `flutter.compileSdkVersion` (Resolves to Android SDK 36)
- **Target SDK**: `flutter.targetSdkVersion` (Resolves to Android SDK 36)
- **Minimum SDK**: `flutter.minSdkVersion` (Resolves to Android SDK 24)
- **Gradle Version**: `9.5.0`
- **Android Gradle Plugin (AGP)**: `9.3.1` (Built-in Kotlin enabled via `android.builtInKotlin=true`)
- **Kotlin Version**: `2.4.20`
- **Java Compatibility**: `JavaVersion.VERSION_17` (Source and Target)
- **JVM Target**: `17` (configured via `kotlin.compilerOptions.jvmTarget`)
- **Gradle JVM Args**: `-Xmx4096M -XX:MaxMetaspaceSize=1024m`

## iOS and Web Configuration Details

- **iOS Dependency Manager**: Swift Package Manager (SPM). CocoaPods is deintegrated.
- **Minimum iOS Deployment Target**: 15.0
- **URL Scheme Querying**: Configured `LSApplicationQueriesSchemes` for `https`, `http`, `tel`, `mailto`, and `whatsapp` in `Info.plist`.
- **Platform Experience**: iOS inset grouped cards, `CupertinoSwitch`, and tactile haptic feedback.
- **Xcode / iOS Support**: Tested and verified up to iOS 27.2 simulators.
- **WebAssembly (Wasm)**: Fully supported and verified via `flutter build web --wasm` with WasmGC.
- **Web Metadata & Sharing**: Configured OpenGraph (`og:type`, `og:url`, `og:title`, `og:description`, absolute `og:image`), Twitter Cards (`twitter:card`, `twitter:url`, `twitter:title`, `twitter:description`, absolute `twitter:image`), and `theme-color` meta tags in `web/index.html`, with a lightweight CSS ring loader and non-blocking `runApp()` handoff.
