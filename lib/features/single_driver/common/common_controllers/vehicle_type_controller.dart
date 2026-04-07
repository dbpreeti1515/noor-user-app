import 'dart:developer';

import 'package:get/get.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/features/single_driver/authentication/repositories/auth_repository.dart';
import 'package:seer_app/features/single_driver/common/common_models/vehicle_model.dart';

class VehicleTypeController extends GetxController {
  // ************************** RxVariables ***************************
  final RxList<VehicleModel> vehicleTypeList = <VehicleModel>[].obs;
  final RxBool isLoading = false.obs;
  // ************************** Auth Repo ***************************
  final AuthRepository _authRepo = AuthRepository();

  // ************************** Api Call *****************************
  Future<void> getVehicleType() async {
    try {
      isLoading.value = true;
      final response = await _authRepo.getVehicleType();
      ApiResponseHandler.handleResponse(
        response: response,
        shouldShowSnackbar: false,
        successSnackbarHide: false,
        onSuccess: (message, response) {
          final List<dynamic> data = response.data;
          final list = data.map((e) => VehicleModel.fromJson(e)).toList();
          vehicleTypeList.assignAll(list);
        },
      );
    } catch (e) {
      log(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  // *************************** WidgetLifecycle ****************************
  @override
  void onInit() {
    getVehicleType();
    super.onInit();
  }
}










