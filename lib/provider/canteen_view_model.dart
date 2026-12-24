import 'package:material_ui/material_ui.dart';
import 'package:vit_bhopal_mess/models/menu_item.dart';

/// Reusable ViewModel managing search, category filter, sorting, and cart state
/// for an on-campus eatery catalog without mutating the source model list.
class EateryViewModel with ChangeNotifier {
  final String title;
  final String? phoneNumber;
  final List<MenuItem> _initialTemplateItems;
  late List<MenuItem> _workingItems;

  String _searchQuery = '';
  String _selectedCategory = 'All';

  late List<String> _categories;
  List<MenuItem> _filteredItems = const [];
  List<MenuItem> _selectedItems = const [];
  double _totalPrice = 0.0;

  EateryViewModel({
    required this.title,
    required List<MenuItem> catalogItems,
    this.phoneNumber,
  }) : _initialTemplateItems =
            catalogItems.map((item) => item.copyWith(quantity: 0)).toList() {
    _workingItems = _initialTemplateItems
        .map((item) => item.copyWith(quantity: 0))
        .toList();
    _recomputeCategories();
    _recomputeDerived();
  }

  String get searchQuery => _searchQuery;
  String get selectedCategory => _selectedCategory;
  List<String> get categories => _categories;
  List<MenuItem> get filteredItems => _filteredItems;
  List<MenuItem> get selectedItems => _selectedItems;
  int get selectedItemsCount => _selectedItems.length;
  double get totalPrice => _totalPrice;

  void _recomputeCategories() {
    final cats = _initialTemplateItems
        .map((item) => item.category)
        .where((cat) => cat != null && cat.isNotEmpty)
        .cast<String>()
        .toSet()
        .toList()
      ..sort();
    _categories = List<String>.unmodifiable(['All', ...cats]);
  }

  void _recomputeDerived() {
    final query = _searchQuery.toLowerCase();
    _filteredItems = _workingItems.where((item) {
      final matchesSearch =
          query.isEmpty || item.name.toLowerCase().contains(query);
      final matchesCategory =
          _selectedCategory == 'All' || item.category == _selectedCategory;
      return matchesSearch && matchesCategory;
    }).toList(growable: false);

    final selected = <MenuItem>[];
    var total = 0.0;
    for (final item in _workingItems) {
      if (item.quantity > 0) {
        selected.add(item);
        total += item.price * item.quantity;
      }
    }
    _selectedItems = selected;
    _totalPrice = total;
  }

  void setSearchQuery(String query) {
    if (_searchQuery == query) return;
    _searchQuery = query;
    _recomputeDerived();
    notifyListeners();
  }

  void setCategory(String category) {
    if (_selectedCategory == category) return;
    _selectedCategory = category;
    _recomputeDerived();
    notifyListeners();
  }

  void incrementQuantity(MenuItem item) {
    item.quantity++;
    _recomputeDerived();
    notifyListeners();
  }

  void decrementQuantity(MenuItem item) {
    if (item.quantity <= 0) return;
    item.quantity--;
    _recomputeDerived();
    notifyListeners();
  }

  void sortByPriceAscending() {
    _workingItems.sort((a, b) => a.price.compareTo(b.price));
    _recomputeDerived();
    notifyListeners();
  }

  void sortByPriceDescending() {
    _workingItems.sort((a, b) => b.price.compareTo(a.price));
    _recomputeDerived();
    notifyListeners();
  }

  void resetSort() {
    final quantityMap = <String, int>{
      for (final item in _workingItems) item.name: item.quantity,
    };
    _workingItems = _initialTemplateItems
        .map((item) => item.copyWith(quantity: quantityMap[item.name] ?? 0))
        .toList();
    _recomputeDerived();
    notifyListeners();
  }

  void clearAllQuantities() {
    for (final item in _workingItems) {
      item.quantity = 0;
    }
    _recomputeDerived();
    notifyListeners();
  }

  /// Syncs cached derived values after an external cart screen modifies items.
  void refresh() {
    _recomputeDerived();
    notifyListeners();
  }
}

/// Typed provider marker for Canteen eatery state.
class CanteenViewModel extends EateryViewModel {
  CanteenViewModel({required super.catalogItems})
      : super(title: 'Canteen Order');
}

/// Typed provider marker for Mayuri eatery state.
class MayuriViewModel extends EateryViewModel {
  MayuriViewModel({required super.catalogItems})
      : super(title: "Mayuri's Order");
}

/// Typed provider marker for UnderBelly eatery state.
class UnderBellyViewModel extends EateryViewModel {
  UnderBellyViewModel({required super.catalogItems})
      : super(title: 'UnderBelly Order', phoneNumber: '8969073110');
}
