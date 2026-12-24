import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:vit_bhopal_mess/provider/canteen_view_model.dart';
import 'package:vit_bhopal_mess/screens/generic_cart_screen.dart';
import 'package:vit_bhopal_mess/utils/app_motion.dart';
import 'package:vit_bhopal_mess/widgets/desktop_cart_panel.dart';
import 'package:vit_bhopal_mess/widgets/menu_item_card.dart';
import 'package:vit_bhopal_mess/widgets/responsive_layout.dart';

/// Shared MVVM catalog view for on-campus eateries (Canteen, Mayuri, UnderBelly).
class EateryCatalogView<T extends EateryViewModel> extends StatefulWidget {
  final String searchHint;
  final String emptyMessage;
  final bool showCategoryChips;

  const EateryCatalogView({
    super.key,
    required this.searchHint,
    required this.emptyMessage,
    this.showCategoryChips = true,
  });

  @override
  State<EateryCatalogView<T>> createState() => _EateryCatalogViewState<T>();
}

class _EateryCatalogViewState<T extends EateryViewModel>
    extends State<EateryCatalogView<T>> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final FocusNode _searchFocusNode = FocusNode();

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _openFullCart(T viewModel) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => GenericCartScreen(
          title: 'Cart',
          selectedItems: List.of(viewModel.selectedItems),
          phoneNumber: viewModel.phoneNumber,
          onCartUpdated: viewModel.refresh,
        ),
      ),
    ).then((_) {
      if (mounted) viewModel.refresh();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isWide = Breakpoints.isWide(context);
    final isDesktop = Breakpoints.isDesktop(context);

    return Consumer<T>(
      builder: (context, viewModel, _) {
        final filteredItems = viewModel.filteredItems;
        final selectedItems = viewModel.selectedItems;
        final selectedCount = viewModel.selectedItemsCount;
        final totalPrice = viewModel.totalPrice;
        final categories = viewModel.categories;

        final searchBarRow = Row(
          children: [
            Expanded(
              child: TextField(
                controller: _searchController,
                focusNode: _searchFocusNode,
                onChanged: viewModel.setSearchQuery,
                decoration: InputDecoration(
                  hintText: widget.searchHint,
                  prefixIcon: const Icon(Icons.search_rounded),
                  suffixIcon: viewModel.searchQuery.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.close_rounded),
                          tooltip: 'Clear search',
                          onPressed: () {
                            _searchController.clear();
                            viewModel.setSearchQuery('');
                          },
                        )
                      : null,
                ),
              ),
            ),
            const SizedBox(width: 10),
            PopupMenuButton<int>(
              borderRadius: BorderRadius.circular(26),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
                side: BorderSide(
                  color: colorScheme.outlineVariant.withValues(alpha: 0.4),
                ),
              ),
              tooltip: 'Sort items',
              onSelected: (val) {
                if (val == 1) viewModel.sortByPriceAscending();
                if (val == 2) viewModel.sortByPriceDescending();
                if (val == 3) viewModel.resetSort();
              },
              itemBuilder: (BuildContext context) => const [
                PopupMenuItem(
                  value: 1,
                  child: Row(
                    children: [
                      Icon(Icons.arrow_upward_rounded, size: 20),
                      SizedBox(width: 10),
                      Text('Price: Low to High'),
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: 2,
                  child: Row(
                    children: [
                      Icon(Icons.arrow_downward_rounded, size: 20),
                      SizedBox(width: 10),
                      Text('Price: High to Low'),
                    ],
                  ),
                ),
                PopupMenuItem(
                  value: 3,
                  child: Row(
                    children: [
                      Icon(Icons.category_rounded, size: 20),
                      SizedBox(width: 10),
                      Text('Default Order'),
                    ],
                  ),
                ),
              ],
              child: Ink(
                height: 52,
                width: 52,
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(26),
                  border: Border.all(
                    color: colorScheme.outlineVariant.withValues(alpha: 0.4),
                  ),
                ),
                child: Center(
                  child: FaIcon(
                    FontAwesomeIcons.arrowDownShortWide,
                    size: 18,
                    color: colorScheme.primary,
                  ),
                ),
              ),
            ),
          ],
        );

        final searchAndFilterBar = Column(
          children: [
            searchBarRow,
            if (widget.showCategoryChips && categories.length > 1) ...[
              const SizedBox(height: 10),
              SizedBox(
                height: 40,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: categories.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final cat = categories[index];
                    final isSelected = viewModel.selectedCategory == cat;
                    return ChoiceChip(
                      showCheckmark: false,
                      selected: isSelected,
                      onSelected: (_) => viewModel.setCategory(cat),
                      backgroundColor: colorScheme.surfaceContainerHigh,
                      selectedColor: colorScheme.primary,
                      side: BorderSide(
                        color: isSelected
                            ? colorScheme.primary
                            : colorScheme.outlineVariant.withValues(alpha: 0.4),
                      ),
                      shape: const StadiumBorder(),
                      labelStyle: TextStyle(
                        color: isSelected
                            ? colorScheme.onPrimary
                            : colorScheme.onSurface,
                        fontWeight:
                            isSelected ? FontWeight.w700 : FontWeight.w500,
                        fontSize: 13,
                      ),
                      label: Text(cat),
                    );
                  },
                ),
              ),
            ],
          ],
        );

        final emptyView = StaggeredEntrance(
          key: ValueKey<String>('empty_${T.toString()}'),
          beginOffset: const Offset(0, 12),
          child: Padding(
            padding: const EdgeInsets.all(40.0),
            child: Column(
              children: [
                Icon(Icons.search_off_rounded,
                    size: 56, color: colorScheme.onSurfaceVariant),
                const SizedBox(height: 12),
                Text(
                  widget.emptyMessage,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        );

        final Widget itemsView;
        if (filteredItems.isEmpty) {
          itemsView = emptyView;
        } else if (isWide) {
          itemsView = GridView.builder(
            key: ValueKey<String>('grid_${T.toString()}'),
            controller: _scrollController,
            padding: const EdgeInsets.symmetric(vertical: 8),
            gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: isDesktop ? 320 : 360,
              mainAxisExtent: 145,
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
            ),
            itemCount: filteredItems.length,
            itemBuilder: (context, index) {
              final item = filteredItems[index];
              return MenuItemCard(
                key: ObjectKey(item),
                item: item,
                onIncrement: () => viewModel.incrementQuantity(item),
                onDecrement: () => viewModel.decrementQuantity(item),
              );
            },
          );
        } else {
          itemsView = ListView.separated(
            key: ValueKey<String>('list_${T.toString()}'),
            controller: _scrollController,
            padding: const EdgeInsets.symmetric(vertical: 8),
            itemCount: filteredItems.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final item = filteredItems[index];
              return MenuItemCard(
                key: ObjectKey(item),
                item: item,
                onIncrement: () => viewModel.incrementQuantity(item),
                onDecrement: () => viewModel.decrementQuantity(item),
              );
            },
          );
        }

        final catalogContent = Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: searchAndFilterBar,
            ),
            Expanded(
              child: Scrollbar(
                controller: _scrollController,
                thumbVisibility: isDesktop,
                child: ContentSwitcher(child: itemsView),
              ),
            ),
          ],
        );

        return GestureDetector(
          onTap: _searchFocusNode.unfocus,
          child: Scaffold(
            body: ResponsiveContentWrapper(
              maxWidth: 1240,
              child: isDesktop
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(child: catalogContent),
                        const SizedBox(width: 20),
                        DesktopCartPanel(
                          title: viewModel.title,
                          phoneNumber: viewModel.phoneNumber,
                          selectedItems: selectedItems,
                          totalPrice: totalPrice,
                          selectedCount: selectedCount,
                          onClearCart: viewModel.clearAllQuantities,
                          onIncrement: viewModel.incrementQuantity,
                          onDecrement: viewModel.decrementQuantity,
                          onOpenFullCart: () => _openFullCart(viewModel),
                        ),
                      ],
                    )
                  : catalogContent,
            ),
            bottomNavigationBar: (!isDesktop && selectedCount > 0)
                ? Container(
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceContainer,
                      border: Border(
                        top: BorderSide(
                          color:
                              colorScheme.outlineVariant.withValues(alpha: 0.4),
                          width: 1,
                        ),
                      ),
                    ),
                    padding: const EdgeInsets.symmetric(
                        vertical: 12, horizontal: 20),
                    child: SafeArea(
                      top: false,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RollingCounterText(
                                text:
                                    '$selectedCount ${selectedCount == 1 ? "Item" : "Items"} selected',
                                style: TextStyle(
                                  fontSize: 13,
                                  color: colorScheme.onSurfaceVariant,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(height: 2),
                              RollingCounterText(
                                text: '₹${totalPrice.toStringAsFixed(0)}',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w800,
                                  color: colorScheme.primary,
                                ),
                              ),
                            ],
                          ),
                          FilledButton.icon(
                            onPressed: () => _openFullCart(viewModel),
                            icon: const Icon(Icons.shopping_cart_outlined,
                                size: 18),
                            label: const Text('View Cart'),
                            style: FilledButton.styleFrom(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 20, vertical: 12),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                : null,
          ),
        );
      },
    );
  }
}
