import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:vit_bhopal_mess/provider/mess_provider.dart';
import 'package:vit_bhopal_mess/provider/theme_provider.dart';
import 'package:vit_bhopal_mess/utils/app_motion.dart';
import 'package:vit_bhopal_mess/widgets/responsive_layout.dart';

class Settings extends StatelessWidget {
  const Settings({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final messProvider = Provider.of<MessProvider>(context);
    final colorScheme = Theme.of(context).colorScheme;
    final isIOS = !kIsWeb && Platform.isIOS;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        centerTitle: true,
      ),
      body: ResponsiveContentWrapper(
        maxWidth: 760,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            StaggeredEntrance(
              index: 0,
              beginOffset: const Offset(0, -14),
              child: _buildSectionHeader(
                context: context,
                icon: Icons.restaurant_menu_rounded,
                title: 'CATERER PREFERENCE',
              ),
            ),
            const SizedBox(height: 6),
            StaggeredEntrance(
              index: 1,
              beginOffset: const Offset(0, -16),
              child: Card(
                elevation: 0,
                color: colorScheme.surfaceContainerLow,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(isIOS ? 18 : 24),
                  side: BorderSide(
                    color: colorScheme.outlineVariant.withValues(alpha: 0.35),
                  ),
                ),
                clipBehavior: Clip.antiAlias,
                child: RadioGroup<int>(
                  groupValue: messProvider.selectedMess,
                  onChanged: (value) {
                    if (value != null) {
                      if (isIOS) HapticFeedback.selectionClick();
                      messProvider.setSelectedMess(value);
                    }
                  },
                  child: Column(
                    children: [
                      for (var i = 0;
                          i < MessProvider.messNames.entries.length;
                          i++) ...[
                        if (i > 0) _buildDivider(context),
                        _buildMessTile(
                          context: context,
                          title:
                              MessProvider.messNames.entries.elementAt(i).value,
                          value:
                              MessProvider.messNames.entries.elementAt(i).key,
                          groupValue: messProvider.selectedMess,
                          isIOS: isIOS,
                          onChanged: (val) {
                            if (isIOS) HapticFeedback.selectionClick();
                            messProvider.setSelectedMess(val);
                          },
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
            StaggeredEntrance(
              index: 2,
              beginOffset: const Offset(0, -12),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 8, 14, 20),
                child: Text(
                  'Mess menu and timing schedules reflect your selected caterer across all meal tabs automatically.',
                  style: TextStyle(
                    fontSize: 13,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            ),
            StaggeredEntrance(
              index: 3,
              beginOffset: const Offset(0, -14),
              child: _buildSectionHeader(
                context: context,
                icon: Icons.palette_outlined,
                title: 'APPEARANCE',
              ),
            ),
            const SizedBox(height: 6),
            StaggeredEntrance(
              index: 4,
              beginOffset: const Offset(0, -16),
              child: Card(
                elevation: 0,
                color: colorScheme.surfaceContainerLow,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(isIOS ? 18 : 24),
                  side: BorderSide(
                    color: colorScheme.outlineVariant.withValues(alpha: 0.35),
                  ),
                ),
                clipBehavior: Clip.antiAlias,
                child: Column(
                  children: [
                    _buildThemeTile(
                      context: context,
                      title: 'System Default',
                      subtitle: 'Follow device system appearance',
                      themeType: ThemeType.system,
                      groupValue: themeProvider.currentThemeType,
                      icon: Icons.brightness_auto_rounded,
                      isIOS: isIOS,
                      onChanged: (type) {
                        if (isIOS) HapticFeedback.selectionClick();
                        themeProvider.setThemeType(type);
                      },
                    ),
                    _buildDivider(context),
                    _buildThemeTile(
                      context: context,
                      title: 'Light Theme',
                      subtitle: 'Always use light mode',
                      themeType: ThemeType.light,
                      groupValue: themeProvider.currentThemeType,
                      icon: Icons.light_mode_rounded,
                      isIOS: isIOS,
                      onChanged: (type) {
                        if (isIOS) HapticFeedback.selectionClick();
                        themeProvider.setThemeType(type);
                      },
                    ),
                    _buildDivider(context),
                    _buildThemeTile(
                      context: context,
                      title: 'Dark Theme',
                      subtitle: 'Always use dark mode',
                      themeType: ThemeType.dark,
                      groupValue: themeProvider.currentThemeType,
                      icon: Icons.dark_mode_rounded,
                      isIOS: isIOS,
                      onChanged: (type) {
                        if (isIOS) HapticFeedback.selectionClick();
                        themeProvider.setThemeType(type);
                      },
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 28),
            StaggeredEntrance(
              index: 5,
              beginOffset: const Offset(0, -10),
              child: Center(
                child: Text(
                  'VIT Bhopal Mess · v1.2.0',
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader({
    required BuildContext context,
    required IconData icon,
    required String title,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(left: 12, bottom: 4),
      child: Text(
        title,
        style: textTheme.labelMediumEmphasized?.copyWith(
          color: colorScheme.primary,
          letterSpacing: 0.8,
        ),
      ),
    );
  }

  Widget _buildDivider(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Divider(
      height: 1,
      thickness: 0.6,
      indent: 52,
      color: colorScheme.outlineVariant.withValues(alpha: 0.25),
    );
  }

  Widget _buildMessTile({
    required BuildContext context,
    required String title,
    required int value,
    required int groupValue,
    required bool isIOS,
    required ValueChanged<int> onChanged,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    final isSelected = value == groupValue;

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
      onTap: () => onChanged(value),
      leading: AnimatedContainer(
        duration: AppMotion.shortDuration,
        curve: AppMotion.standardCurve,
        padding: const EdgeInsets.all(7),
        decoration: BoxDecoration(
          color: isSelected
              ? colorScheme.primary.withValues(alpha: 0.15)
              : colorScheme.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(
          Icons.apartment_rounded,
          size: 18,
          color:
              isSelected ? colorScheme.primary : colorScheme.onSurfaceVariant,
        ),
      ),
      title: Text(
        title,
        style: (isSelected
                ? Theme.of(context).textTheme.titleSmallEmphasized
                : Theme.of(context).textTheme.bodyLarge)
            ?.copyWith(
          fontSize: 15,
          color: colorScheme.onSurface,
        ),
      ),
      trailing: AnimatedSwitcher(
        duration: AppMotion.shortDuration,
        switchInCurve: AppMotion.emphasizedCurve,
        transitionBuilder: (child, animation) => ScaleTransition(
          scale: animation,
          child: FadeTransition(opacity: animation, child: child),
        ),
        child: isSelected
            ? Icon(
                Icons.check_circle_rounded,
                key: const ValueKey<String>('checked'),
                color: colorScheme.primary,
                size: 20,
              )
            : const SizedBox.shrink(key: ValueKey<String>('unchecked')),
      ),
    );
  }

  Widget _buildThemeTile({
    required BuildContext context,
    required String title,
    required String subtitle,
    required ThemeType themeType,
    required ThemeType groupValue,
    required IconData icon,
    required bool isIOS,
    required ValueChanged<ThemeType> onChanged,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    final isSelected = themeType == groupValue;

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
      onTap: () => onChanged(themeType),
      leading: AnimatedContainer(
        duration: AppMotion.shortDuration,
        curve: AppMotion.standardCurve,
        padding: const EdgeInsets.all(7),
        decoration: BoxDecoration(
          color: isSelected
              ? colorScheme.primary.withValues(alpha: 0.15)
              : colorScheme.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(
          icon,
          size: 18,
          color:
              isSelected ? colorScheme.primary : colorScheme.onSurfaceVariant,
        ),
      ),
      title: Text(
        title,
        style: (isSelected
                ? Theme.of(context).textTheme.titleSmallEmphasized
                : Theme.of(context).textTheme.bodyLarge)
            ?.copyWith(
          fontSize: 15,
          color: colorScheme.onSurface,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          fontSize: 12,
          color: colorScheme.onSurfaceVariant,
        ),
      ),
      trailing: AnimatedSwitcher(
        duration: AppMotion.shortDuration,
        switchInCurve: AppMotion.emphasizedCurve,
        transitionBuilder: (child, animation) => ScaleTransition(
          scale: animation,
          child: FadeTransition(opacity: animation, child: child),
        ),
        child: isSelected
            ? Icon(
                Icons.check_circle_rounded,
                key: const ValueKey<String>('checked'),
                color: colorScheme.primary,
                size: 20,
              )
            : const SizedBox.shrink(key: ValueKey<String>('unchecked')),
      ),
    );
  }
}
