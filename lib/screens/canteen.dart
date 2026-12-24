import 'package:material_ui/material_ui.dart';
import 'package:vit_bhopal_mess/provider/canteen_view_model.dart';
import 'package:vit_bhopal_mess/widgets/eatery_catalog_view.dart';

class Canteen extends StatelessWidget {
  const Canteen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EateryCatalogView<CanteenViewModel>(
      searchHint: 'Search Canteen items...',
      emptyMessage: 'No food items match your search',
      showCategoryChips: false,
    );
  }
}
