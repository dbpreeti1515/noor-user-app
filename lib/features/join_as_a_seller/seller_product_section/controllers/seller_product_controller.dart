import 'package:get/get.dart';

class SellerProductController extends GetxController {
  var productList = <Map<String, String>>[].obs;

  void addProduct(Map<String, String> product) {
    productList.add(product);
  }
}
