import 'package:flutter_test/flutter_test.dart';
import 'package:vit_bhopal_mess/models/menu_item.dart';
import 'package:vit_bhopal_mess/provider/canteen_view_model.dart';

void main() {
  List<MenuItem> sampleCatalog() => [
        MenuItem(name: 'Samosa', price: 20, category: 'Snacks'),
        MenuItem(name: 'Cold Coffee', price: 60, category: 'Beverages'),
        MenuItem(name: 'Maggi', price: 40, category: 'Snacks'),
      ];

  group('EateryViewModel', () {
    test('does not mutate source catalog items', () {
      final source = sampleCatalog();
      final vm = EateryViewModel(title: 'Test', catalogItems: source);

      vm.incrementQuantity(vm.filteredItems.first);
      expect(vm.selectedItemsCount, 1);
      expect(source.first.quantity, 0);
    });

    test('computes sorted unique categories', () {
      final vm = EateryViewModel(title: 'Test', catalogItems: sampleCatalog());
      expect(vm.categories, ['All', 'Beverages', 'Snacks']);
    });

    test('filters by search query and category', () {
      final vm = EateryViewModel(title: 'Test', catalogItems: sampleCatalog());

      vm.setCategory('Snacks');
      expect(vm.filteredItems.map((i) => i.name), ['Samosa', 'Maggi']);

      vm.setSearchQuery('mag');
      expect(vm.filteredItems.map((i) => i.name), ['Maggi']);
    });

    test('tracks increment, decrement, totalPrice, and clearAllQuantities', () {
      final vm = EateryViewModel(title: 'Test', catalogItems: sampleCatalog());
      final samosa = vm.filteredItems[0];
      final coffee = vm.filteredItems[1];

      vm.incrementQuantity(samosa);
      vm.incrementQuantity(samosa);
      vm.incrementQuantity(coffee);
      expect(vm.selectedItemsCount, 2);
      expect(vm.totalPrice, 100);

      vm.decrementQuantity(samosa);
      expect(vm.totalPrice, 80);

      vm.clearAllQuantities();
      expect(vm.selectedItemsCount, 0);
      expect(vm.totalPrice, 0);
    });

    test('sorts and preserves quantities on resetSort', () {
      final vm = EateryViewModel(title: 'Test', catalogItems: sampleCatalog());
      final samosa = vm.filteredItems[0];
      vm.incrementQuantity(samosa);
      vm.incrementQuantity(samosa);

      vm.sortByPriceDescending();
      expect(vm.filteredItems.first.name, 'Cold Coffee');

      vm.sortByPriceAscending();
      expect(vm.filteredItems.first.name, 'Samosa');

      vm.resetSort();
      expect(vm.filteredItems.map((i) => i.name), [
        'Samosa',
        'Cold Coffee',
        'Maggi',
      ]);
      expect(vm.filteredItems.first.quantity, 2);
      expect(vm.totalPrice, 40);
    });
  });
}
