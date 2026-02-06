import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:seer_app/features/explore_market_place/home_dashboard_section/controllers/market_dashboard_controller.dart';
import 'package:seer_app/features/explore_market_place/home_dashboard_section/models/categories_model.dart';
import 'package:seer_app/features/join_as_a_seller/seller_product_section/models/add_product_model.dart';
import 'package:seer_app/utils/components/textfields/custom_dropdown.dart';

class AddProductScreenController extends GetxController {
  final MarketDashboardController marketDashboardController = Get.put(
    MarketDashboardController(),
  );
  //------------------------------controller----------------
  final productNameController = TextEditingController();
  final descriptionController = TextEditingController();
  final priceController = TextEditingController();
  final dropdownController = Get.put(ExpandedDropdownController());

  // -------------------Variables-------------------
  final RxList<String> categoryOptions = <String>[].obs;

  // for selected an images
  final images = <File>[].obs;

  // -------------------Methods-------------------
  Future<void> pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      images.add(File(pickedFile.path));
    }
  }

  void removeImage(int index) {
    images.removeAt(index);
  }

  void clearControllers() {
    productNameController.clear();
    descriptionController.clear();
    priceController.clear();
    dropdownController.valueSelected.value = '';
    images.clear();
  }

  AddProductModel createProductModel() {
    return AddProductModel(
      productName: productNameController.text,
      description: descriptionController.text,
      price: priceController.text,
      category: dropdownController.valueSelected.value,
      images: List.from(images),
      isAvailable: true,
    );
  }

  // ------------------- Repositories -------------------

  // -------------------- App LifeCycle --------------------
  @override
  void onInit() {
    super.onInit();
    _updateCategories(marketDashboardController.categories);
    ever(marketDashboardController.categories, _updateCategories);
    if (marketDashboardController.categories.isEmpty) {
      marketDashboardController.getCategories();
    }
  }

  void _updateCategories(List<CategoriesModel> categories) {
    categoryOptions.assignAll(
      categories
          .map((e) => e.name ?? "")
          .where((name) => name.isNotEmpty)
          .toList(),
    );
  }
}
