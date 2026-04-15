import 'dart:io';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/utils/components/loader/full_screen_loader.dart';
import 'package:seer_app/utils/components/snackbar/app_snackbar.dart';
import 'package:seer_app/features/customer_app/explore_market_place/home_dashboard_section/controllers/market_dashboard_controller.dart';
import 'package:seer_app/features/customer_app/explore_market_place/home_dashboard_section/models/categories_model.dart';
import 'package:seer_app/features/customer_app/explore_market_place/market_categories_section/controllers/market_category_controller.dart';
import 'package:seer_app/features/customer_app/explore_market_place/market_categories_section/models/market_subcategory_model.dart';
import 'package:seer_app/features/customer_app/join_as_a_seller/home_dashboard_section/views/controllers/seller_profile_controller.dart';
import 'package:seer_app/features/customer_app/join_as_a_seller/seller_product_section/controllers/seller_product_controller.dart';
import 'package:seer_app/features/customer_app/join_as_a_seller/seller_product_section/models/add_product_model.dart';
import 'package:seer_app/features/customer_app/join_as_a_seller/seller_product_section/models/seller_product_model.dart';
import 'package:seer_app/features/customer_app/join_as_a_seller/seller_product_section/repository/product_repo.dart';
import 'package:seer_app/utils/api_constants/api_params.dart';
import 'package:seer_app/utils/components/dropdown/custom_dropdown.dart';

// Controller managing the product addition and editing screen for sellers
class AddProductScreenController extends GetxController {
  //------------------------------------------properties----------------------------------
  final MarketDashboardController marketDashboardController = Get.put(
    MarketDashboardController(),
  );
  final MarketCategoryController marketCategoryController = Get.put(
    MarketCategoryController(),
  );
  final ProductRepo productRepo = ProductRepo();
  final TextEditingController productNameController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController priceController = TextEditingController();
  final ExpandedDropdownController dropdownController = Get.put(
    ExpandedDropdownController(),
  );
  final ExpandedDropdownController subCategoryDropdownController = Get.put(
    ExpandedDropdownController(),
    tag: 'subcategory',
  );
  final int _subCategoryLimit = 10;

  SellerProductController get sellerProductController {
    if (Get.isRegistered<SellerProductController>()) {
      return Get.find<SellerProductController>();
    } else {
      return Get.put(SellerProductController());
    }
  }

  //------------------------------------------variables & observables---------------------
  final RxBool isAdding = false.obs;
  final RxBool isDeleting = false.obs;
  final RxList<String> categoryOptions = <String>[].obs;
  final RxList<String> subCategoryOptions = <String>[].obs;
  final RxList<SubCategoryData> fullSubCategoryList = <SubCategoryData>[].obs;
  final RxString selectedCategoryId = "".obs;
  final RxString selectedSubCategoryId = "".obs;
  final RxString selectedCategoryName = "".obs;
  final RxString selectedSubCategoryName = "".obs;
  final RxList<dynamic> images = <dynamic>[].obs;
  final RxBool isAvailable = true.obs;
  final RxBool isSubCategoryLoading = false.obs;
  final RxBool isMoreSubCategoryLoading = false.obs;

  int _subCategoryPage = 1;
  bool _hasMoreSubCategories = true;
  SellerProductModel? originalProduct;
  bool _isInitializing = false;

  //------------------------------------------lifecycle methods---------------------------
  @override
  void onInit() {
    super.onInit();
    _resetDropdownControllers();
    _updateCategories(marketDashboardController.categories);
    ever(marketDashboardController.categories, _updateCategories);
    if (marketDashboardController.categories.isEmpty) {
      marketDashboardController.getCategories();
    }
    ever(dropdownController.valueSelected, (categoryName) {
      if (categoryName.isNotEmpty) {
        onCategorySelected(categoryName, clearSubCategory: !_isInitializing);
      }
    });
    if (dropdownController.valueSelected.value.isNotEmpty) {
      onCategorySelected(
        dropdownController.valueSelected.value,
        clearSubCategory: false,
      );
    }
    ever(subCategoryDropdownController.valueSelected, (subCategoryName) {
      if (subCategoryName.isNotEmpty) {
        onSubCategorySelected(subCategoryName);
      }
    });
  }

  @override
  void onClose() {
    _resetDropdownControllers();
    productNameController.dispose();
    descriptionController.dispose();
    priceController.dispose();
    super.onClose();
  }

  //------------------------------------------ui related methods--------------------------
  Future<void> pickImage() async {
    const int maxImages = 5;
    if (images.length >= maxImages) {
      Fluttertoast.showToast(msg: L10n.tr.youCanOnlyUploadUpTo5Images);
      return;
    }

    PermissionStatus status = await Permission.photos.status;

    if (status.isPermanentlyDenied) {
      await openAppSettings();
      return;
    }

    final picker = ImagePicker();
    final List<XFile> pickedFiles = await picker.pickMultiImage();
    if (pickedFiles.isNotEmpty) {
      final int availableSlots = maxImages - images.length;
      if (pickedFiles.length > availableSlots) {
        Fluttertoast.showToast(msg: L10n.tr.youCanOnlyUploadUpTo5Images);
      }
      images.addAll(
        pickedFiles
            .take(availableSlots)
            .map((xfile) => File(xfile.path))
            .toList(),
      );
    }
  }

  void removeImage(int index) {
    images.removeAt(index);
  }

  void clearControllers() {
    productNameController.clear();
    descriptionController.clear();
    priceController.clear();
    _resetDropdownControllers();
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

  void _resetDropdownControllers() {
    dropdownController.closeDropdown();
    dropdownController.valueSelected.value = '';
    dropdownController.buttonStates.clear();
    subCategoryDropdownController.closeDropdown();
    subCategoryDropdownController.valueSelected.value = '';
    subCategoryDropdownController.buttonStates.clear();
  }

  void initializeWithProduct(SellerProductModel product) {
    _isInitializing = true;
    originalProduct = product;
    productNameController.text = product.name ?? '';
    descriptionController.text = product.description ?? '';
    priceController.text = product.price?.toString() ?? '';

    // Set category info
    selectedCategoryId.value = product.category?.id ?? '';
    selectedCategoryName.value = product.category?.name ?? '';
    dropdownController.valueSelected.value = product.category?.name ?? '';

    // Set subcategory info
    selectedSubCategoryId.value = product.subCategory?.id ?? '';
    selectedSubCategoryName.value = product.subCategory?.name ?? '';
    subCategoryDropdownController.valueSelected.value =
        product.subCategory?.name ?? '';

    isAvailable.value = product.inStock ?? true;
    if (product.images != null) {
      images.assignAll(product.images!);
    }

    // Explicitly trigger subcategory fetch for the existing category
    if (selectedCategoryId.value.isNotEmpty) {
      fetchSubCategories(isInitial: true);
    }

    _isInitializing = false;
  }

  bool hasChanges() {
    if (originalProduct == null) return true;

    final originalSubCatId = originalProduct?.subCategory?.id ?? '';

    final currentSubCatId =
        selectedSubCategoryId.value.isNotEmpty
            ? selectedSubCategoryId.value
            : originalSubCatId;

    return productNameController.text != (originalProduct?.name ?? '') ||
        descriptionController.text != (originalProduct?.description ?? '') ||
        priceController.text != (originalProduct?.price?.toString() ?? '') ||
        currentSubCatId != originalSubCatId ||
        isAvailable.value != (originalProduct?.inStock ?? true) ||
        !_areImagesSame();
  }

  bool _areImagesSame() {
    final originalUrls = originalProduct?.images ?? [];
    final currentUrls = images.whereType<String>().toList();

    return originalUrls.length == currentUrls.length &&
        originalUrls.every((url) => currentUrls.contains(url));
  }

  //------------------------------------------business logic functions--------------------
  void _updateCategories(List<CategoriesModel> categories) {
    categoryOptions.assignAll(
      categories
          .map((e) => e.name ?? "")
          .where((name) => name.isNotEmpty)
          .toList(),
    );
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

  Future<void> onCategorySelected(
    String categoryName, {
    bool clearSubCategory = true,
  }) async {
    // If category name is same and we are already initializing, avoid redundant work
    if (_isInitializing && categoryName == selectedCategoryName.value) {
      return;
    }

    selectedCategoryName.value = categoryName;
    final category = marketDashboardController.categories.firstWhere(
      (element) => element.name == categoryName,
      orElse: () => CategoriesModel(),
    );

    // Only update ID if we found it to avoid overwriting during initialization race conditions
    if (category.sId != null && category.sId!.isNotEmpty) {
      selectedCategoryId.value = category.sId!;
    }

    if (clearSubCategory) {
      selectedSubCategoryId.value = "";
      selectedSubCategoryName.value = "";
      subCategoryDropdownController.valueSelected.value = "";
      subCategoryOptions.clear();
      fullSubCategoryList.clear();
    }
    // Trigger subcategory fetch if we have an ID or a selected name (user requirement)
    if (selectedCategoryId.value.isNotEmpty || categoryName.isNotEmpty) {
      _subCategoryPage = 1;
      _hasMoreSubCategories = true;
      if (clearSubCategory) {
        subCategoryOptions.clear();
      }
      await fetchSubCategories(isInitial: true);
    }
  }

  void onSubCategorySelected(String subCategoryName) {
    selectedSubCategoryName.value = subCategoryName;
    final subCategory = fullSubCategoryList.firstWhere(
      (element) => element.name == subCategoryName,
      orElse: () => SubCategoryData(),
    );
    selectedSubCategoryId.value = subCategory.sId ?? "";
  }

  Future<void> _refreshSellerDashboard() async {
    if (Get.isRegistered<SellerProfileController>()) {
      await Get.find<SellerProfileController>().getSellerDashboard();
    }
  }

  //------------------------------------------api call functions--------------------------
  Future<void> addProduct(BuildContext context) async {
    dropdownController.closeDropdown();
    subCategoryDropdownController.closeDropdown();
    if (images.isEmpty) {
      AppSnackBar.showToast(message: "Please select at least one image");
      return;
    }
    FullScreenLoader.show();
    update();
    final Map<String, dynamic> body = {
      ApiParams.key.name: productNameController.text,
      ApiParams.key.description: descriptionController.text,
      ApiParams.key.category: selectedCategoryId.value,
      ApiParams.key.subCategory: selectedSubCategoryId.value,
      ApiParams.key.price: priceController.text,
    };
    try {
      final response = await productRepo.addProduct(body: body, images: images);
      ApiResponseHandler.handleResponse(
        response: response,
        onSuccess: (message, data) {
          if (Get.isRegistered<SellerProductController>()) {
            Get.find<SellerProductController>().onRefresh();
          }
          _refreshSellerDashboard();
          context.pop();
        },
      );
    } catch (e) {
      AppSnackBar.showToast(message: "Error adding product: $e");
      debugPrint("API Error: addProduct | $e");
    } finally {
      FullScreenLoader.stopLoading();
      update();
    }
  }

  Future<void> updateProduct(BuildContext context, String productId) async {
    dropdownController.closeDropdown();
    subCategoryDropdownController.closeDropdown();
    FullScreenLoader.show();
    update();
    final Map<String, dynamic> body = {};
    if (productNameController.text != (originalProduct?.name ?? '')) {
      body[ApiParams.key.name] =
          productNameController.text.capitalizeFirst.toString();
    }
    if (descriptionController.text != (originalProduct?.description ?? '')) {
      body[ApiParams.key.description] = descriptionController.text;
    }
    final currentSubCategoryId =
        selectedSubCategoryId.value.isNotEmpty
            ? selectedSubCategoryId.value
            : (originalProduct?.subCategory?.id ?? '');

    if (currentSubCategoryId.isNotEmpty &&
        currentSubCategoryId != (originalProduct?.subCategory?.id ?? '')) {
      body[ApiParams.key.subCategory] = currentSubCategoryId;
    }
    if (selectedSubCategoryId.value !=
        (originalProduct?.subCategory?.id ?? '')) {
      body[ApiParams.key.subCategory] = selectedSubCategoryId.value;
    }
    if (priceController.text != (originalProduct?.price?.toString() ?? '')) {
      body[ApiParams.key.price] = priceController.text;
    }
    if (isAvailable.value != (originalProduct?.inStock ?? true)) {
      body[ApiParams.key.inStock] = isAvailable.value;
    }
    List<String> remainingUrls = images.whereType<String>().toList();
    List<String> originalUrls = originalProduct?.images ?? [];
    List<File> fileImages = images.whereType<File>().toList();
    bool imagesChanged =
        originalUrls.length != remainingUrls.length ||
        !originalUrls.every((url) => remainingUrls.contains(url));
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
          _refreshSellerDashboard();
          context.pop(true);
        },
      );
    } catch (e) {
      AppSnackBar.showToast(message: "Error updating product: $e");
      debugPrint("API Error: updateProduct | $e");
    } finally {
      FullScreenLoader.stopLoading();
      update();
    }
  }

  Future<void> deleteProduct(
    BuildContext context,
    SellerProductModel product,
  ) async {
    FullScreenLoader.stopLoading();
    update();
    try {
      final response = await productRepo.deleteProduct(
        productId: product.id ?? "NA",
      );
      ApiResponseHandler.handleResponse(
        response: response,
        onSuccess: (message, data) {
          if (Get.isRegistered<SellerProductController>()) {
            Get.find<SellerProductController>().removeProduct(product);
            Get.find<SellerProductController>().onRefresh();
          }
          _refreshSellerDashboard();
          context.pop();
          context.pop();
        },
      );
    } catch (e) {
      AppSnackBar.showToast(message: "Error deleting product: $e");
    } finally {
      isDeleting.value = false;
      FullScreenLoader.stopLoading();
    }
  }

  Future<void> fetchSubCategories({bool isInitial = true}) async {
    if (isInitial) {
      isSubCategoryLoading.value = true;
    } else {
      if (!_hasMoreSubCategories || isMoreSubCategoryLoading.value) {
        return;
      }
      isMoreSubCategoryLoading.value = true;
    }
    update();
    try {
      final response = await marketCategoryController.repo.getSubCategories(
        id:
            selectedCategoryId.value.isNotEmpty
                ? selectedCategoryId.value
                : dropdownController.valueSelected.value,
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
      debugPrint("API Error: fetchSubCategories | $e");
    } finally {
      isSubCategoryLoading.value = false;
      isMoreSubCategoryLoading.value = false;
      update();
    }
  }
}
