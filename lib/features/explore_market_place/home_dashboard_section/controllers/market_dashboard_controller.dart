import 'package:get/state_manager.dart';

class MarketDashboardController extends GetxController {
  var productList =
      <Map<String, String>>[
        {
          'imageUrl':
              'https://www.pngfind.com/pngs/m/58-585296_silver-spark-plugs-car-spark-plug-hd-png.png',
          'productQuantity': '25 Lbs Bag',
          'productName': 'Universal Absorbent Granules',
          'price': '30.00﷼',
        },
        {
          'imageUrl':
              'https://www.vhv.rs/dpng/d/587-5874051_motor-oil-png-high-quality-image-car-oil.png',
          'productQuantity': '25 Lbs Bag',
          'productName': 'Engine Oil Premium',
          'price': '20.00﷼',
        },
        {
          'imageUrl':
              'https://www.pngfind.com/pngs/m/58-585296_silver-spark-plugs-car-spark-plug-hd-png.png',
          'productQuantity': '5 Kg Box',
          'productName': 'Brake Cleaner Spray',
          'price': '50.00﷼',
        },
      ].obs;
}
