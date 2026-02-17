import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/data/snackbar/app_snackbar.dart';
import 'package:seer_app/features/explore_market_place/home_dashboard_section/controllers/market_dashboard_controller.dart';
import 'package:seer_app/features/explore_market_place/home_dashboard_section/models/categories_model.dart';
import 'package:seer_app/features/explore_market_place/market_categories_section/controllers/market_category_controller.dart';
import 'package:seer_app/features/explore_market_place/home_dashboard_section/models/get_product_list_model.dart';
import 'package:seer_app/features/explore_market_place/market_categories_section/models/market_subcategory_model.dart';
import 'package:seer_app/features/join_as_a_seller/seller_product_section/controllers/seller_product_controller.dart';
import 'package:seer_app/features/join_as_a_seller/seller_product_section/models/add_product_model.dart';
import 'package:seer_app/features/join_as_a_seller/seller_product_section/repository/product_repo.dart';
import 'package:seer_app/utils/Api%20Constants/api_params.dart';
import 'package:seer_app/utils/components/textfields/custom_dropdown.dart';

class AddProductScreenController extends GetxController {
  // ---------------------- Dependencies ----------------------
  final MarketDashboardController marketDashboardController = Get.put(
    MarketDashboardController(),
  );
  final marketCategoryController = Get.put(MarketCategoryController());
  SellerProductController get sellerProductController {
    if (Get.isRegistered<SellerProductController>()) {
      return Get.find<SellerProductController>();
    } else {
      return Get.put(SellerProductController());
    }
  }

  final productRepo = ProductRepo();
  final RxBool isAdding = false.obs;

  //------------------------------controller----------------
  final productNameController = TextEditingController();
  final descriptionController = TextEditingController();
  final priceController = TextEditingController();
  final dropdownController = Get.put(ExpandedDropdownController());
  final subCategoryDropdownController = Get.put(
    ExpandedDropdownController(),
    tag: 'subcategory',
  );

  // -------------------Variables-------------------
  final RxList<String> categoryOptions = <String>[].obs;
  final RxList<String> subCategoryOptions = <String>[].obs;
  final RxList<SubCategoryData> fullSubCategoryList = <SubCategoryData>[].obs;

  RxString selectedCategoryId = "".obs;
  RxString selectedSubCategoryId = "".obs;
  RxString selectedCategoryName = "".obs;
  RxString selectedSubCategoryName = "".obs;

  // for selected an images
  final images = <dynamic>[].obs;
  final RxBool isAvailable = true.obs;
  final RxBool isSubCategoryLoading = false.obs;
  final RxBool isMoreSubCategoryLoading = false.obs;

  int _subCategoryPage = 1;
  bool _hasMoreSubCategories = true;
  final int _subCategoryLimit = 10;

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
    subCategoryDropdownController.valueSelected.value = '';
    subCategoryOptions.clear();
    selectedCategoryId.value = '';
    selectedSubCategoryId.value = '';
    selectedCategoryName.value = '';
    selectedSubCategoryName.value = '';
    subCategoryOptions.clear();
    fullSubCategoryList.clear();
    _subCategoryPage = 1;
    _hasMoreSubCategories = true;
    images.clear();
    isAvailable.value = true;
  }

  void initializeWithProduct(GetProductListModel product) {
    productNameController.text = product.name ?? '';
    descriptionController.text = product.description ?? '';
    priceController.text = product.price?.toString() ?? '';
    dropdownController.valueSelected.value = product.category?.name ?? '';
    selectedCategoryId.value = product.category?.sId ?? '';
    selectedCategoryName.value = product.category?.name ?? '';

    subCategoryDropdownController.valueSelected.value =
        product.subCategory?.name ?? '';
    selectedSubCategoryId.value = product.subCategory?.sId ?? '';
    selectedSubCategoryName.value = product.subCategory?.name ?? '';

    isAvailable.value = product.inStock ?? true;

    // Handle images if they are URLs
    if (product.images != null) {
      images.assignAll(product.images!);
    }
  }

  AddProductModel createProductModel() {
    return AddProductModel(
      productName: productNameController.text,
      description: descriptionController.text,
      price: priceController.text,
      category: selectedCategoryName.value,
      categoryId: selectedCategoryId.value,
      subCategoryId: selectedSubCategoryId.value,
      subCategory: selectedSubCategoryName.value,
      images: [],
      isAvailable: isAvailable.value,
    );
  }

  Future<void> updateProduct(BuildContext context, String productId) async {
    isAdding.value = true;
    update();

    final Map<String, dynamic> body = {
      ApiParams.key.name: productNameController.text,
      ApiParams.key.description: descriptionController.text,
      ApiParams.key.category: selectedCategoryId.value,
      ApiParams.key.subCategory: selectedSubCategoryId.value,
      ApiParams.key.price: priceController.text,
      ApiParams.key.inStock: isAvailable.value,
    };
    print("update product body: ☠☠☠☠☠☠☠☠☠☠☠☠☠☠👻☠☠ $body");

    // Convert new images to files
    List<File> fileImages = [];
    for (var img in images) {
      if (img is File) {
        fileImages.add(img);
      }
    }
    print(
      "IMAGEEEEEEEEEEEEEEEEEEEEEEEE: ☠☠☠☠☠☠☠☠☠☠☠☠☠☠👻☠☠ ${fileImages.length}",
    );

    try {
      final response = await productRepo.updateProduct(
        productId: productId,
        body: body,
        images: fileImages,
      );
      ApiResponseHandler.handleResponse(
        response: response,
        onSuccess: (message, data) {
          if (Get.isRegistered<SellerProductController>()) {
            Get.find<SellerProductController>().onRefresh();
          }
          context.pop(true);
        },
      );
    } catch (e) {
      AppSnackBar.showToast(message: "Error updating product: $e");
      debugPrint("Error updating product: $e");
    } finally {
      isAdding.value = false;
      update();
    }
  }

  Future<void> deleteProduct(
    BuildContext context,
    GetProductListModel product,
  ) async {
    isAdding.value = true;
    update();
    try {
      final response = await productRepo.deleteProduct(
        productId: product.sId ?? "",
      );
      ApiResponseHandler.handleResponse(
        response: response,
        onSuccess: (message, data) {
          if (Get.isRegistered<SellerProductController>()) {
            Get.find<SellerProductController>().removeProduct(product);
            Get.find<SellerProductController>().onRefresh();
          }
          context.pop();
          context.pop();
        },
      );
    } catch (e) {
      AppSnackBar.showToast(message: "Error deleting product: $e");
    } finally {
      isAdding.value = false;
      update();
    }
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

    // Listen to category selection changes
    ever(dropdownController.valueSelected, (categoryName) {
      if (categoryName.isNotEmpty) {
        onCategorySelected(categoryName);
      }
    });

    // Listen to subcategory selection changes
    ever(subCategoryDropdownController.valueSelected, (subCategoryName) {
      if (subCategoryName.isNotEmpty) {
        onSubCategorySelected(subCategoryName);
      }
    });
  }

  void _updateCategories(List<CategoriesModel> categories) {
    categoryOptions.assignAll(
      categories
          .map((e) => e.name ?? "")
          .where((name) => name.isNotEmpty)
          .toList(),
    );
  }

  /// Handles category selection and triggers subcategory fetching.
  Future<void> onCategorySelected(String categoryName) async {
    selectedCategoryName.value = categoryName;

    // Find category ID
    final category = marketDashboardController.categories.firstWhere(
      (element) => element.name == categoryName,
      orElse: () => CategoriesModel(),
    );
    selectedCategoryId.value = category.sId ?? "";

    // Clear subcategory selection
    selectedSubCategoryId.value = "";
    selectedSubCategoryName.value = "";
    subCategoryDropdownController.valueSelected.value = "";
    subCategoryOptions.clear();

    if (selectedCategoryId.value.isNotEmpty) {
      _subCategoryPage = 1;
      _hasMoreSubCategories = true;
      subCategoryOptions.clear();
      await fetchSubCategories(isInitial: true);
    }
  }

  /// Fetches subcategories with pagination.
  Future<void> fetchSubCategories({bool isInitial = true}) async {
    if (isInitial) {
      isSubCategoryLoading.value = true;
    } else {
      if (!_hasMoreSubCategories || isMoreSubCategoryLoading.value) return;
      isMoreSubCategoryLoading.value = true;
    }
    update();

    try {
      final response = await marketCategoryController.repo.getSubCategories(
        id: selectedCategoryId.value,
        page: _subCategoryPage,
        limit: _subCategoryLimit,
      );

      ApiResponseHandler.handleResponse(
        response: response,
        shouldShowSnackbar: false,
        onSuccess: (message, data) {
          final subCatModel = MarketSubCategoryModel.fromJson(
            response.toJson(),
          );
          final List<SubCategoryData> newSubCats =
              subCatModel.data ?? <SubCategoryData>[];

          final List<String> newNames =
              newSubCats
                  .map((e) => e.name ?? "")
                  .where((name) => name.isNotEmpty)
                  .toList();

          if (isInitial) {
            subCategoryOptions.assignAll(newNames);
            fullSubCategoryList.assignAll(newSubCats);
          } else {
            subCategoryOptions.addAll(newNames);
            fullSubCategoryList.addAll(newSubCats);
          }

          if (subCatModel.pagination != null) {
            final currentPage =
                subCatModel.pagination?.currentPage ?? _subCategoryPage;
            final totalPages = subCatModel.pagination?.totalPages ?? 1;
            _hasMoreSubCategories = currentPage < totalPages;
            if (_hasMoreSubCategories) {
              _subCategoryPage = currentPage + 1;
            }
          } else {
            if (newSubCats.length < _subCategoryLimit) {
              _hasMoreSubCategories = false;
            } else {
              _subCategoryPage++;
            }
          }
        },
      );
    } catch (e) {
      debugPrint("Error fetching subcategories: $e");
    } finally {
      isSubCategoryLoading.value = false;
      isMoreSubCategoryLoading.value = false;
      update();
    }
  }

  /// Handles subcategory selection and stores the details.
  void onSubCategorySelected(String subCategoryName) {
    selectedSubCategoryName.value = subCategoryName;

    final subCategory = fullSubCategoryList.firstWhere(
      (element) => element.name == subCategoryName,
      orElse: () => SubCategoryData(),
    );
    selectedSubCategoryId.value = subCategory.sId ?? "";
  }

  Future<void> addProduct(BuildContext context) async {
    if (images.isEmpty) {
      AppSnackBar.showToast(message: "Please select at least one image");
      return;
    }

    isAdding.value = true;
    update();

    final Map<String, dynamic> body = {
      ApiParams.key.name: productNameController.text,
      ApiParams.key.description: descriptionController.text,
      ApiParams.key.category: selectedCategoryId.value,
      ApiParams.key.subCategory: selectedSubCategoryId.value,
      ApiParams.key.price: priceController.text,
    };
    print("body ☠☠☠☠☠☠☠☠☠☠☠☠☠☠👻☠☠: $body");

    try {
      final response = await productRepo.addProduct(body: body, images: images);
      ApiResponseHandler.handleResponse(
        response: response,
        onSuccess: (message, data) {
          if (Get.isRegistered<SellerProductController>()) {
            Get.find<SellerProductController>().onRefresh();
          }
          context.pop();
        },
      );
    } catch (e) {
      AppSnackBar.showToast(message: "Error adding product: $e");
      debugPrint("Error adding product: $e");
    } finally {
      isAdding.value = false;
      update();
    }
  }
}
