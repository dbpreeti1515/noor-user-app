import 'dart:developer';

import 'package:get/get.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/features/book_your_delivery/delivery_section/models/delivery_model.dart';
import 'package:seer_app/features/book_your_delivery/delivery_section/repositories/delivery_repo.dart';

class DeliveryOrdersController extends GetxController {
  final DeliveryRepo deliveryRepo = DeliveryRepo();

  final RxBool isLoading = false.obs;

  Future<void> getDeliveryList() async {
    isLoading.value = true;
    try {
      ApiResponseHandler.handleResponse(
        shouldShowSnackbar: false,
        successSnackbarHide: true,
        response: await deliveryRepo.getDeliveryList(),
        onSuccess: (message, response) {
          // final pagination = response.data['pagination']; // ✅ optional
          DeliveryModel deliveryModel = DeliveryModel.fromJson(response.data);
          log(deliveryModel.toString());
        },
      );
    } catch (e, stackTrace) {
      log(e.toString());
      log(stackTrace.toString());
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onInit() {
    getDeliveryList();
    super.onInit();
  }
}
