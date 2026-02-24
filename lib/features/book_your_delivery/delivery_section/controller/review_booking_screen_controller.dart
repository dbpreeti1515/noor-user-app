import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/features/book_your_delivery/delivery_section/models/order_detail_model.dart';
import 'package:seer_app/features/book_your_delivery/delivery_section/repositories/delivery_repo.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class ReviewBookingScreenController extends GetxController {
  // ************************* Rx Variables *************************
  RxBool isLoading = false.obs;
  // final orderDetail = OrderDetailModel().obs;
  var orderDetail = Rxn<OrderDetailModel>();

  RxInt pickUpStatus = 1.obs;
  RxInt dropOffStatus = 1.obs;

  Color getStatusColor(int value) {
    return value == 1
        ? AppColor.greenText.withAlpha((0.1 * 255).round())
        : AppColor.texthighlight.withAlpha((0.1 * 255).round());
  }

  Color getStatusTextColor(int value) {
    return value == 1 ? AppColor.greenText : AppColor.texthighlight;
  }

  String getPickUpStatusText() {
    return pickUpStatus.value == 1 ? "Pick-Up" : "Loading";
  }

  String getDropOffStatusText() {
    return dropOffStatus.value == 1 ? "Deliver" : "Pending";
  }

  bool shouldShowFeedbackButton() {
    return pickUpStatus.value == 1 && dropOffStatus.value == 1;
  }

  // ************************* Repository *************************
  final DeliveryRepo deliveryRepo = DeliveryRepo();

  Future<void> getOrderDetail(BuildContext context, String id) async {
    try {
      if (context.mounted) {
        context.pushNamed(RouteConstants.reviewBooking);
      }
      isLoading.value = true;
      final response = await deliveryRepo.getOrderDetail(id);
      ApiResponseHandler.handleResponse(
        shouldShowSnackbar: false,
        successSnackbarHide: true,
        response: response,
        onSuccess: (message, response) {
          orderDetail.value = OrderDetailModel.fromJson(response.data);
        },
      );
    } catch (e, stackTrace) {
      log(e.toString());
      log(stackTrace.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
