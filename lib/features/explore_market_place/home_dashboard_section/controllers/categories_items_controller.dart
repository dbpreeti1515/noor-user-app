import 'package:get/state_manager.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

class CategoriesItemsController extends GetxController {
  final categories =
      [
        {"label": "Oil Rage", "icon": AppSvg.oilRange},
        {"label": "Engine & Transmit", "icon": AppSvg.engine},
        {"label": "New Solvent Aqueous", "icon": AppSvg.aqueous},
        {"label": "New Solvent Organic", "icon": AppSvg.organic},
        {"label": "Recycle Fuel Oil", "icon": AppSvg.oil},
        {"label": "New Oil", "icon": AppSvg.newOil},
        {"label": "New Antifreez", "icon": AppSvg.newAntifreez},
        {"label": "DRUNS", "icon": AppSvg.druns},
        {"label": "Spill Kits", "icon": AppSvg.spillKits},
        {"label": "Totes", "icon": AppSvg.totes},
        {"label": "Base Oil", "icon": AppSvg.baseOil},
      ].obs;
}
