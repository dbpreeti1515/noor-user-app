import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/features/book_your_delivery/delivery_section/models/order_detail_model.dart';
import 'package:seer_app/features/book_your_delivery/delivery_section/repositories/delivery_repo.dart';
import 'package:seer_app/utils/Api%20Constants/api_params.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class ReviewBookingScreenController extends GetxController {
  // ************************* Feedback and Cancel ******************
  var rating = 0.0.obs;
  final TextEditingController feedbackController = TextEditingController();
  final TextEditingController cancelController = TextEditingController();

  // ************************* Rx Variables *************************

  RxBool isLoading = false.obs;
  var orderDetail = Rxn<OrderDetailModel>();

  // ************************* Helper Methods *************************

  // void submitFeedback(BuildContext context) {
  //   final text = feedbackController.text;
  //   final star = rating.value;

  //   debugPrint('Rating: $star');
  //   debugPrint('Feedback: $text');
  //   context.pop();
  // }

  void submitFeedback(
    BuildContext context, {
    required String tripId,
    required String userId,
  }) async {
    try {
      isLoading.value = true;
      final response = await deliveryRepo.feedback(
        tripId: tripId,
        userId: userId,
        body: {
          ApiParams.key.rating: rating.value,
          ApiParams.key.comment: feedbackController.text,
        },
      );

      if (context.mounted) {
        ApiResponseHandler.handleResponse(
          shouldShowSnackbar: true,
          successSnackbarHide: false,
          context: context,
          response: response,
          onSuccess: (message, response) {
            Future.delayed(const Duration(milliseconds: 500), () {
              if (context.mounted) {
                context.pop();
              }
            });
            feedbackController.clear();
            rating.value = 0.0;
          },
        );
      }
    } catch (e) {
      log(e.toString());
    } finally {
      isLoading.value = false;
    }
  }

  // ************************* Api Methods *************************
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
          log(response.data.toString());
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

  // ********************** Widget LifeCycle *********************
  @override
  void onClose() {
    feedbackController.dispose();
    super.onClose();
  }
}
