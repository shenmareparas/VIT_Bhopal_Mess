import 'package:flutter_test/flutter_test.dart';
import 'package:vit_bhopal_mess/provider/mess_provider.dart';

void main() {
  group('MessProvider.calculateMealTime', () {
    test('returns Breakfast before 9:00 AM', () {
      expect(
        MessProvider.calculateMealTime(DateTime(2026, 1, 1, 0, 0)),
        'Breakfast',
      );
      expect(
        MessProvider.calculateMealTime(DateTime(2026, 1, 1, 8, 59)),
        'Breakfast',
      );
    });

    test('returns Lunch from 9:00 AM through 2:30 PM', () {
      expect(
        MessProvider.calculateMealTime(DateTime(2026, 1, 1, 9, 0)),
        'Lunch',
      );
      expect(
        MessProvider.calculateMealTime(DateTime(2026, 1, 1, 14, 30)),
        'Lunch',
      );
    });

    test('returns Snacks after 2:30 PM through 6:30 PM', () {
      expect(
        MessProvider.calculateMealTime(DateTime(2026, 1, 1, 14, 31)),
        'Snacks',
      );
      expect(
        MessProvider.calculateMealTime(DateTime(2026, 1, 1, 18, 30)),
        'Snacks',
      );
    });

    test('returns Dinner after 6:30 PM', () {
      expect(
        MessProvider.calculateMealTime(DateTime(2026, 1, 1, 18, 31)),
        'Dinner',
      );
      expect(
        MessProvider.calculateMealTime(DateTime(2026, 1, 1, 23, 59)),
        'Dinner',
      );
    });
  });

  group('MessProvider state', () {
    test('updates day and meal time cleanly', () {
      final provider = MessProvider();
      provider.setDate('Monday');
      provider.setMealTime('Dinner');

      expect(provider.formattedDate, 'Monday');
      expect(provider.mealTime, 'Dinner');
      expect(provider.currentMessName, MessProvider.messNames[1]);
    });
  });
}
