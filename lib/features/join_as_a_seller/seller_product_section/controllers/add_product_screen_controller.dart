import 'dart:developer';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/utils/components/snackbar/app_snackbar.dart';
import 'package:seer_app/features/explore_market_place/home_dashboard_section/controllers/market_dashboard_controller.dart';
import 'package:seer_app/features/explore_market_place/home_dashboard_section/models/categories_model.dart';
import 'package:seer_app/features/explore_market_place/market_categories_section/controllers/market_category_controller.dart';
import 'package:seer_app/features/explore_market_place/market_categories_section/models/market_subcategory_model.dart';
import 'package:seer_app/features/join_as_a_seller/seller_product_section/controllers/seller_product_controller.dart';
import 'package:seer_app/features/join_as_a_seller/seller_product_section/models/add_product_model.dart';
import 'package:seer_app/features/join_as_a_seller/seller_product_section/models/seller_product_model.dart';
import 'package:seer_app/features/join_as_a_seller/seller_product_section/repository/product_repo.dart';
import 'package:seer_app/utils/Api%20Constants/api_params.dart';
import 'package:seer_app/utils/components/dropdown/custom_dropdown.dart';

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
  final RxBool isDeleting = false.obs;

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

  // Store original product for change detection
  SellerProductModel? originalProduct;
  bool _isInitializing = false;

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
    originalProduct = null;
  }

  void initializeWithProduct(SellerProductModel product) {
    _isInitializing = true;
    originalProduct = product;
    productNameController.text = product.name ?? '';
    descriptionController.text = product.description ?? '';
    priceController.text = product.price?.toString() ?? '';
    dropdownController.valueSelected.value = product.category?.name ?? '';
    selectedCategoryId.value = product.category?.id ?? '';
    selectedCategoryName.value = product.category?.name ?? '';

    // Initialize subcategory
    selectedSubCategoryId.value = product.subCategoryId ?? '';
    // Name will be set after fetchSubCategories matches the ID
    selectedSubCategoryName.value = '';
    subCategoryDropdownController.valueSelected.value = '';

    isAvailable.value = product.inStock ?? true;

    // Handle images if they are URLs
    if (product.images != null) {
      images.assignAll(product.images!);
    }
    _isInitializing = false;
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

    final Map<String, dynamic> body = {};

    // Field Change Detection logic
    if (productNameController.text != (originalProduct?.name ?? '')) {
      body[ApiParams.key.name] = productNameController.text;
    }
    if (descriptionController.text != (originalProduct?.description ?? '')) {
      body[ApiParams.key.description] = descriptionController.text;
    }
    if (selectedCategoryId.value != (originalProduct?.category?.id ?? '')) {
      body[ApiParams.key.category] = selectedCategoryId.value;
    }
    if (selectedSubCategoryId.value != (originalProduct?.subCategoryId ?? '')) {
      body[ApiParams.key.subCategory] = selectedSubCategoryId.value;
    }
    if (priceController.text != (originalProduct?.price?.toString() ?? '')) {
      body[ApiParams.key.price] = priceController.text;
    }
    if (isAvailable.value != (originalProduct?.inStock ?? true)) {
      body[ApiParams.key.inStock] = isAvailable.value;
    }

    // Separate existing image URLs from newly picked files
    List<String> remainingUrls = images.whereType<String>().toList();
    List<String> originalUrls = originalProduct?.images ?? [];
    List<File> fileImages = images.whereType<File>().toList();

    // Only send oldImages if something changed in the image list
    bool imagesChanged =
        originalUrls.length != remainingUrls.length ||
        !originalUrls.every((url) => remainingUrls.contains(url));

    log("update product body (filtered): ☠☠☠☠☠☠☠☠☠☠☠☠☠☠👻☠☠ $body");
    log("oldImages to keep: $remainingUrls");
    log("new file images: ${fileImages.length}");

    // If no changes at all, return
    if (body.isEmpty && !imagesChanged && fileImages.isEmpty) {
      isAdding.value = false;
      update();
      context.pop();
      return;
    }

    try {
      final response = await productRepo.updateProduct(
        productId: productId,
        body: body,
        newImages: fileImages.isNotEmpty ? fileImages : null,
        oldImages: remainingUrls,
        sendOldImages: imagesChanged,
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
      log("Error updating product: $e");
    } finally {
      isAdding.value = false;
      update();
    }
  }

  Future<void> deleteProduct(
    BuildContext context,
    SellerProductModel product,
  ) async {
    isDeleting.value = true;
    update();
    try {
      final response = await productRepo.deleteProduct(
        productId: product.id ?? "NA",
      );
      log("delete product response:😃😃😃😃😃🤣 $response");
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
      isDeleting.value = false;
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
        onCategorySelected(categoryName, clearSubCategory: !_isInitializing);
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
  Future<void> onCategorySelected(
    String categoryName, {
    bool clearSubCategory = true,
  }) async {
    selectedCategoryName.value = categoryName;

    // Find category ID
    final category = marketDashboardController.categories.firstWhere(
      (element) => element.name == categoryName,
      orElse: () => CategoriesModel(),
    );
    selectedCategoryId.value = category.sId ?? "";

    if (clearSubCategory) {
      // Clear subcategory selection
      selectedSubCategoryId.value = "";
      selectedSubCategoryName.value = "";
      subCategoryDropdownController.valueSelected.value = "";
      subCategoryOptions.clear();
    }

    if (selectedCategoryId.value.isNotEmpty) {
      _subCategoryPage = 1;
      _hasMoreSubCategories = true;
      if (clearSubCategory) subCategoryOptions.clear();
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

            // Match subcategory ID to name if we're initializing
            if (selectedSubCategoryId.value.isNotEmpty &&
                selectedSubCategoryName.value.isEmpty) {
              final matched = newSubCats.firstWhere(
                (element) => element.sId == selectedSubCategoryId.value,
                orElse: () => SubCategoryData(),
              );
              if (matched.name != null) {
                selectedSubCategoryName.value = matched.name!;
                subCategoryDropdownController.valueSelected.value =
                    matched.name!;
              }
            }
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
      log("Error fetching subcategories: $e");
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
    log("body ☠☠☠☠☠☠☠☠☠☠☠☠☠☠👻☠☠: $body");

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
      log("Error adding product: $e");
    } finally {
      isAdding.value = false;
      update();
    }
  }
}
