import 'dart:developer';

import 'package:get/get.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/features/join_as_a_seller/seller_product_section/models/add_product_model.dart';
import 'package:seer_app/features/join_as_a_seller/seller_product_section/repository/product_repo.dart';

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

  // ************************ Repo ************************
  final ProductRepo _repo = ProductRepo();

  // ************************ Api Call ************************
  Future<void> getProducts() async {
    try {
      final response = await _repo.getProducts();
      ApiResponseHandler.handleResponse(
        response: response,
        shouldShowSnackbar: false,
        successSnackbarHide: true,
        onSuccess: (message, response) {},
      );
    } catch (e) {
      log(e.toString());
    }
  }
}
