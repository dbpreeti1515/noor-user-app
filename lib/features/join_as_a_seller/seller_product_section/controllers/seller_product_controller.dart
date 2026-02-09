import 'package:get/get.dart';
import 'package:seer_app/features/join_as_a_seller/seller_product_section/models/add_product_model.dart';

class SellerProductController extends GetxController {
  final productList = <AddProductModel>[].obs;

  void addProduct(AddProductModel product) {
    productList.add(product);
  }

  void updateProduct(AddProductModel oldProduct, AddProductModel newProduct) {
    final index = productList.indexOf(oldProduct);
    if (index != -1) {
      productList[index] = newProduct;
    }
  }

  void removeProduct(AddProductModel product) {
    productList.remove(product);
  }
}
