import 'dart:developer';
import 'package:get/get.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/features/join_as_a_seller/seller_registration_section/models/seller_profile_model.dart';
import 'package:seer_app/features/join_as_a_seller/seller_registration_section/repository/seller_registration_repo.dart';

class SellerProfileController extends GetxController {
  // ************************* Variables ********************
  final RxInt totalDelivery = 50.obs;
  final RxInt totalProducts = 10.obs;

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

  // ************************* LifeCycle *************************
  @override
  void onInit() {
    super.onInit();
    getSellerProfile();
  }
}
