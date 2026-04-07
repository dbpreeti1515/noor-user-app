import 'dart:developer';
import 'package:get/get.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/features/customer_app/join_as_a_seller/seller_registration_section/models/seller_profile_model.dart';
import 'package:seer_app/features/customer_app/join_as_a_seller/seller_registration_section/repository/seller_registration_repo.dart';

class SellerProfileController extends GetxController {
  // ************************* Variables ********************
  final RxInt totalChats = 0.obs;
  final RxInt totalProducts = 0.obs;

  // ************************* Repo *************************
  final SellerRegistrationRepo _repo = SellerRegistrationRepo();

  // ************************* Variables *************************
  var sellerModel = Rxn<SellerModel>();
  final isLoading = false.obs;

  // ************************* Functions *************************
  Future<void> getSellerProfile() async {
    try {
      isLoading.value = true;
      ApiResponseHandler.handleResponse(
        shouldShowSnackbar: false,
        successSnackbarHide: true,
        response: await _repo.getSellerProfile(),
        onSuccess: (message, response) {
          final model = SellerModel.fromJson(response.data);
          sellerModel.value = model;
        },
      );
    } catch (e) {
      log(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> getSellerDashboard() async {
    try {
      isLoading.value = true;
      ApiResponseHandler.handleResponse(
        shouldShowSnackbar: false,
        successSnackbarHide: true,
        response: await _repo.getSellerDashboard(),
        onSuccess: (message, response) {
          totalChats.value = response.data['totalConversations'] ?? 0;
          totalProducts.value = response.data['totalProducts'] ?? 0;
        },
      );
    } catch (e) {
      log(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  // ************************* LifeCycle *************************
  @override
  void onInit() {
    super.onInit();
    getSellerProfile();
    getSellerDashboard();
  }
}







