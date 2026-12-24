import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:vit_bhopal_mess/provider/mess_provider.dart';
import 'package:vit_bhopal_mess/utils/app_motion.dart';

/// Desktop and tablet Material 3 Expressive view for the Mess menu tab.
class MessDesktopView extends StatelessWidget {
  const MessDesktopView({super.key});

  static const Map<String, IconData> _mealIcons = {
    'Breakfast': Icons.wb_twilight_rounded,
    'Lunch': Icons.lunch_dining_rounded,
    'Snacks': Icons.bakery_dining_rounded,
    'Dinner': Icons.dinner_dining_rounded,
  };

  @override
  Widget build(BuildContext context) {
    final messProvider = Provider.of<MessProvider>(context);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;
    final todayName = messProvider.todayName;
    final currentMealNow = messProvider.currentMealNow;
    final isViewingToday = messProvider.formattedDate == todayName;
    final isViewingLiveMeal =
        isViewingToday && messProvider.mealTime == currentMealNow;
    final items = messProvider.currentMealItems;
    final activeMealIcon =
        _mealIcons[messProvider.mealTime] ?? Icons.restaurant_rounded;
    final activeMealTime = MessProvider.mealTimes[messProvider.mealTime] ?? '';

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Context Hero Header Card
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerLow,
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(
                    color: colorScheme.outlineVariant.withValues(alpha: 0.35),
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: ShapeDecoration(
                        color: colorScheme.primaryContainer,
                        shape: MaterialShapeBorder(
                          shape: MaterialShapes.cookie9Sided,
                        ),
                      ),
                      child: Center(
                        child: ContentSwitcher(
                          duration: AppMotion.shortDuration,
                          child: Icon(
                            activeMealIcon,
                            key: ValueKey<String>(messProvider.mealTime),
                            size: 26,
                            color: colorScheme.onPrimaryContainer,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 18),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Wrap(
                            crossAxisAlignment: WrapCrossAlignment.center,
                            spacing: 10,
                            runSpacing: 6,
                            children: [
                              ContentSwitcher(
                                duration: AppMotion.shortDuration,
                                child: Text(
                                  '${messProvider.formattedDate} · ${messProvider.mealTime}',
                                  key: ValueKey<String>(
                                    '${messProvider.formattedDate}_${messProvider.mealTime}',
                                  ),
                                  style: textTheme.headlineSmallEmphasized
                                      ?.copyWith(
                                    color: colorScheme.onSurface,
                                    letterSpacing: -0.3,
                                  ),
                                ),
                              ),
                              if (isViewingLiveMeal)
                                _StatusBadge(
                                  label: 'SERVING NOW',
                                  backgroundColor: colorScheme.primaryContainer,
                                  foregroundColor:
                                      colorScheme.onPrimaryContainer,
                                  showDot: true,
                                )
                              else if (isViewingToday)
                                _StatusBadge(
                                  label: 'TODAY',
                                  backgroundColor:
                                      colorScheme.surfaceContainerHighest,
                                  foregroundColor: colorScheme.onSurfaceVariant,
                                ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Wrap(
                            crossAxisAlignment: WrapCrossAlignment.center,
                            spacing: 14,
                            runSpacing: 4,
                            children: [
                              if (activeMealTime.isNotEmpty)
                                _MetaInfo(
                                  icon: Icons.schedule_rounded,
                                  label: activeMealTime,
                                ),
                              _MetaInfo(
                                icon: Icons.restaurant_menu_rounded,
                                label: messProvider.currentMessName,
                              ),
                              _MetaInfo(
                                icon: Icons.fastfood_outlined,
                                label:
                                    '${items.length} ${items.length == 1 ? 'item' : 'items'}',
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    FilledButton.tonalIcon(
                      onPressed: isViewingLiveMeal
                          ? null
                          : () => messProvider.resetToCurrentDateTime(),
                      icon:
                          const FaIcon(FontAwesomeIcons.rotateRight, size: 14),
                      label: Text(isViewingLiveMeal ? 'Current Meal' : 'Now'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Day Selector Strip
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: MessProvider.days.map((day) {
                    final isSelected = day == messProvider.formattedDate;
                    final isToday = day == todayName;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: MouseRegion(
                        cursor: SystemMouseCursors.click,
                        child: ChoiceChip(
                          showCheckmark: false,
                          selected: isSelected,
                          onSelected: (_) => messProvider.setDate(day),
                          backgroundColor: colorScheme.surfaceContainerLow,
                          selectedColor: colorScheme.primary,
                          side: BorderSide(
                            color: isSelected
                                ? colorScheme.primary
                                : colorScheme.outlineVariant
                                    .withValues(alpha: 0.4),
                          ),
                          shape: const StadiumBorder(),
                          labelStyle: textTheme.labelLargeEmphasized?.copyWith(
                            color: isSelected
                                ? colorScheme.onPrimary
                                : colorScheme.onSurface,
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 10,
                          ),
                          label: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(day),
                              if (isToday) ...[
                                const SizedBox(width: 6),
                                Container(
                                  width: 6,
                                  height: 6,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: isSelected
                                        ? colorScheme.onPrimary
                                        : colorScheme.primary,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 14),

              // Meal Selector Grid Row
              Row(
                children: List.generate(MessProvider.mealTypes.length, (index) {
                  final mealType = MessProvider.mealTypes[index];
                  final isSelected = mealType == messProvider.mealTime;
                  final icon = _mealIcons[mealType] ?? Icons.restaurant_rounded;
                  final timeLabel = MessProvider.mealTimes[mealType] ?? '';
                  final isLive = isViewingToday && mealType == currentMealNow;

                  return Expanded(
                    child: Padding(
                      padding: EdgeInsets.only(
                        right:
                            index == MessProvider.mealTypes.length - 1 ? 0 : 12,
                      ),
                      child: _MealSelectorCard(
                        title: mealType,
                        subtitle: timeLabel,
                        icon: icon,
                        isSelected: isSelected,
                        isLive: isLive,
                        onTap: () => messProvider.setMealTime(mealType),
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 20),

              // Menu Section Label
              Padding(
                padding: const EdgeInsets.only(left: 4, bottom: 10),
                child: Text(
                  'MENU ITEMS',
                  style: textTheme.labelMediumEmphasized?.copyWith(
                    color: colorScheme.primary,
                    letterSpacing: 0.9,
                  ),
                ),
              ),
            ],
          ),
        ),
        if (items.isEmpty)
          SliverFillRemaining(
            hasScrollBody: false,
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.no_meals_rounded,
                      size: 52,
                      color:
                          colorScheme.onSurfaceVariant.withValues(alpha: 0.5),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'No items listed for this meal',
                      style: textTheme.titleMediumEmphasized?.copyWith(
                        color: colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Try selecting another day or meal slot above.',
                      style: textTheme.bodyMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.only(bottom: 24),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 340,
                mainAxisExtent: 74,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final mealKey =
                      '${messProvider.selectedMess}_${messProvider.formattedDate}_${messProvider.mealTime}_$index';
                  return StaggeredEntrance(
                    key: ValueKey<String>(mealKey),
                    index: index,
                    beginOffset: const Offset(0, 12),
                    duration: AppMotion.standardDuration,
                    child: _MessDishTile(
                      index: index + 1,
                      name: items[index],
                    ),
                  );
                },
                childCount: items.length,
              ),
            ),
          ),
      ],
    );
  }
}

class _StatusBadge extends StatelessWidget {
  final String label;
  final Color backgroundColor;
  final Color foregroundColor;
  final bool showDot;

  const _StatusBadge({
    required this.label,
    required this.backgroundColor,
    required this.foregroundColor,
    this.showDot = false,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: ShapeDecoration(
        color: backgroundColor,
        shape: const StadiumBorder(),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (showDot) ...[
            Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(
                color: foregroundColor,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 6),
          ],
          Text(
            label,
            style: textTheme.labelSmallEmphasized?.copyWith(
              color: foregroundColor,
              letterSpacing: 0.6,
            ),
          ),
        ],
      ),
    );
  }
}

class _MetaInfo extends StatelessWidget {
  final IconData icon;
  final String label;

  const _MetaInfo({
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          size: 15,
          color: colorScheme.onSurfaceVariant,
        ),
        const SizedBox(width: 5),
        Text(
          label,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

class _MealSelectorCard extends StatefulWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final bool isSelected;
  final bool isLive;
  final VoidCallback onTap;

  const _MealSelectorCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.isSelected,
    required this.isLive,
    required this.onTap,
  });

  @override
  State<_MealSelectorCard> createState() => _MealSelectorCardState();
}

class _MealSelectorCardState extends State<_MealSelectorCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;
    final isSelected = widget.isSelected;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: widget.onTap,
          borderRadius: BorderRadius.circular(20),
          child: Ink(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: isSelected
                  ? colorScheme.primaryContainer
                  : (_isHovered
                      ? colorScheme.surfaceContainerHigh
                      : colorScheme.surfaceContainerLow),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isSelected
                    ? colorScheme.primary.withValues(alpha: 0.6)
                    : (_isHovered
                        ? colorScheme.primary.withValues(alpha: 0.3)
                        : colorScheme.outlineVariant.withValues(alpha: 0.35)),
                width: isSelected ? 1.5 : 1,
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? colorScheme.primary
                        : colorScheme.surfaceContainerHigh,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    widget.icon,
                    size: 19,
                    color: isSelected
                        ? colorScheme.onPrimary
                        : colorScheme.primary,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              widget.title,
                              overflow: TextOverflow.ellipsis,
                              style: textTheme.titleSmallEmphasized?.copyWith(
                                color: isSelected
                                    ? colorScheme.onPrimaryContainer
                                    : colorScheme.onSurface,
                              ),
                            ),
                          ),
                          if (widget.isLive) ...[
                            const SizedBox(width: 6),
                            Container(
                              width: 6,
                              height: 6,
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? colorScheme.onPrimaryContainer
                                    : colorScheme.primary,
                                shape: BoxShape.circle,
                              ),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        widget.subtitle,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.labelSmall?.copyWith(
                          color: isSelected
                              ? colorScheme.onPrimaryContainer
                                  .withValues(alpha: 0.8)
                              : colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _MessDishTile extends StatefulWidget {
  final int index;
  final String name;

  const _MessDishTile({
    required this.index,
    required this.name,
  });

  @override
  State<_MessDishTile> createState() => _MessDishTileState();
}

class _MessDishTileState extends State<_MessDishTile> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: AppMotion.shortDuration,
        curve: AppMotion.standardCurve,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: _isHovered
              ? colorScheme.surfaceContainerHigh
              : colorScheme.surfaceContainerLow,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: _isHovered
                ? colorScheme.primary.withValues(alpha: 0.4)
                : colorScheme.outlineVariant.withValues(alpha: 0.35),
          ),
          boxShadow: _isHovered
              ? [
                  BoxShadow(
                    color: colorScheme.shadow.withValues(alpha: 0.06),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ]
              : null,
        ),
        child: Row(
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                color: _isHovered
                    ? colorScheme.primaryContainer
                    : colorScheme.surfaceContainerHigh,
                borderRadius: BorderRadius.circular(11),
              ),
              child: Center(
                child: Text(
                  widget.index.toString().padLeft(2, '0'),
                  style: textTheme.labelMediumEmphasized?.copyWith(
                    color: _isHovered
                        ? colorScheme.onPrimaryContainer
                        : colorScheme.primary,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                widget.name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: textTheme.titleMediumEmphasized?.copyWith(
                  color: colorScheme.onSurface,
                  fontSize: 15,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
