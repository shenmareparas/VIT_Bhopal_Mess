# AI Agents Guidelines

This document provides instructions, workflows, and standards for AI coding agents operating within the VIT Bhopal Mess repository.

## Project Summary

VIT Bhopal Mess is a Flutter application designed for VIT Bhopal University students to check real-time mess meal timings, menus, and item prices across on-campus eateries (Mess, UnderBelly, Mayuri, and Canteen).

## Environment and Tooling Standards

- **Dart and Flutter SDKs**:
  - Flutter SDK: `3.50.x` or later (installed at `~/Developer/flutter`)
  - Dart SDK: `3.14.x` or later
  - Use `package:material_ui/material_ui.dart` exclusively for UI components and icons (do not use legacy `package:flutter/material.dart`, `package:cupertino_ui/cupertino_ui.dart`, or `cupertino_icons`).
  - Swift Package Manager (SPM): Enabled (`flutter config --enable-swift-package-manager`). CocoaPods has been deintegrated.
  - WebAssembly (Wasm): Fully supported and verified (`flutter build web --wasm`).
- **Package Management and Tooling**:
  - Flutter/Dart: Use `flutter pub get`, `flutter pub upgrade`, `dart format .`, and `flutter analyze`.
  - JavaScript / TypeScript: Always use Bun (`bun`, `bunx`). Do not use Node.js, npm, or npx.
  - Python: Always use uv (`uv`, `uvx`). Do not use pip or standard venv.
- **Android Toolchain**:
  - Gradle: `9.5.0`
  - Android Gradle Plugin (AGP): `9.3.1` with Built-in Kotlin (`android.builtInKotlin=true`, no `kotlin-android` plugin in `android/app/build.gradle`)
  - Kotlin: `2.4.20`
  - JVM Target and Source/Target Compatibility: Java 17 (`kotlin.compilerOptions.jvmTarget`)

## Code Standards

- **Architecture**:
  - Strictly adhere to Model-View-ViewModel (MVVM) patterns.
  - Models: Data classes and models in `lib/models/` (e.g., `MenuItem`, `map.dart`). No UI imports allowed in model files.
  - ViewModels / State: State holders, business logic, and providers in `lib/provider/` (e.g., `MessProvider`, `EateryViewModel` with typed subclasses `CanteenViewModel`, `MayuriViewModel`, `UnderBellyViewModel`, and `ThemeProvider`).
  - Views: Modular screens in `lib/screens/` and reusable widgets in `lib/widgets/` (including `EateryCatalogView<T>` and `MessDesktopView`). Views must consume ViewModels/Providers via callbacks and never mutate model lists directly.
- **Design System & Theme**:
  - Material 3 Expressive: Powered by `material_ui` (`1.14.0`). Uses `Typography.material2025(colorScheme: colorScheme)` with `TextTheme.*Emphasized` styles, `StyleVariant.material3Expressive` across all button and FAB themes (`ElevatedButton`, `FilledButton`, `OutlinedButton`, `TextButton`, `IconButton`, `FloatingActionButton`), `LoadingIndicatorThemeData`, `TooltipThemeData(showOnFocus: true, ignorePointer: false)`, and `MaterialShapes` / `MaterialShapeBorder` for expressive hero badges.
  - Navigation Transitions: Configured via `PageTransitionsTheme` with `FadeForwardsPageTransitionsBuilder` across all platforms.
  - Theme Selection: Three options (System Default, Light Theme, Dark Theme) with System Default as default.
  - Platform Polish: Tactile haptic feedback (`HapticFeedback.selectionClick()`) on iOS and `Info.plist` query scheme compatibility, while keeping UI components and icons strictly Material 3 Expressive.
- **Motion System**:
  - Use the shared helpers in `lib/utils/app_motion.dart` (`AppMotion`, `StaggeredEntrance`, `GentleScaleEntrance`, `ContentSwitcher`, `RollingCounterText`) for all entrances, state switches, and numeric ticks.
  - Keep animations subtle and fast using Material 3 durations/curves (`Easing.standard`, `Easing.emphasizedDecelerate`, `Easing.emphasizedAccelerate`) with capped stagger delays.
  - All motion helpers must respect `MediaQuery.disableAnimationsOf(context)` for reduced-motion accessibility.
  - Do not introduce `animate_do` or `flutter_animate` imports; prefer `lib/utils/app_motion.dart` and native Flutter/Material transitions.
- **Responsive Web and Desktop Standards**:
  - Breakpoints: Standard Material 3 tiers defined in `lib/widgets/responsive_layout.dart`:
    - Mobile: Width < 640px
    - Tablet: 640px <= Width < 1024px (with `Breakpoints.isWide` threshold at >= 840px)
    - Desktop: Width >= 1024px
    - Max Content Width: 1200px (with screen-specific bounds such as 640px for About/Settings, 1040px for Mess, and 1240px for eatery catalogs)
  - Max-Width Constraints: Always wrap desktop views with `ResponsiveContentWrapper` or appropriate `ConstrainedBox` to prevent unnatural stretching on wide and ultra-wide monitors.
  - Adaptive Navigation: Responsive header bar with centered tabs, quick caterer switcher dropdown (`MessProvider.messNames`), and theme toggle on wide viewports; compact TabBar on mobile.
  - Desktop Live Side-Cart: On desktop screens (>= 1024px), display `DesktopCartPanel` side-by-side with eatery menus for live order summary, price calculation, and direct WhatsApp or phone ordering without screen transitions.
  - Reusable Food Cards: Use `MenuItemCard` (keyed with `ObjectKey(item)` in lists/grids) for food items with hover elevation transitions, pointer cursor affordances, callback-driven quantity counters, and stale-hover reset in `didUpdateWidget`.
  - Desktop Mess View: Render `MessDesktopView` (`lib/widgets/mess_desktop_view.dart`) on wide viewports with a context hero header (`SERVING NOW` / `TODAY` badge and inline `Now` button), stadium day selector chips, 4 equal-width meal selector cards with distinct icons and timings, and a responsive hover-aware dish grid. Keep compact dialog pickers and the `Now` FAB on mobile.
  - Desktop Ergonomics: Ensure interactive elements provide hover states and pointer cursors (`SystemMouseCursors.click`). For `PopupMenuButton` or `InkWell` with a custom rounded `child`, always pass a matching `borderRadius` and use `Ink` (instead of `Container`) so hover/press/hold ripples match the button shape. Enable mouse, trackpad, touch, and stylus drag scrolling with `AppScrollBehavior`.
  - Navigation Swipe Physics: Disable TabBar swipe physics on web and desktop platforms (`kIsWeb || isDesktopPlatform || Breakpoints.isDesktop(context)`) to prevent accidental page transitions during mouse or trackpad interactions.
  - Platform Safety: Strictly guard all `dart:io` `Platform` calls with `!kIsWeb` to prevent runtime crashes on Flutter Web. Guard mobile-specific APIs (such as `SystemChrome.setPreferredOrientations` and `UpgradeAlert`) from running on Web.
- **Code Completeness**:
  - Write complete, production-ready code. Do not introduce placeholder comments or unhandled `TODO` stubs.
- **Icon Usage**:
  - Use `FaIcon(FontAwesomeIcons.<iconName>)` for Font Awesome icons (due to `font_awesome_flutter` 11+ requirements). Standard `Icon` should only be used with `Icons.<iconName>` or `CupertinoIcons.<iconName>`.
- **Formatting and Quality Gate**:
  - Always execute `dart format .` after updating Dart code.
  - Always execute `flutter analyze` and `flutter test` and confirm 0 errors, 0 warnings, and all tests passing before concluding any task.
- **Git Restrictions**:
  - Never execute `git commit`, `git push`, or destructive commands (`git reset --hard`, `git clean -f`) without explicit user instruction.
- **Documentation**:
  - Do not include emojis in any markdown (`.md`) files.
