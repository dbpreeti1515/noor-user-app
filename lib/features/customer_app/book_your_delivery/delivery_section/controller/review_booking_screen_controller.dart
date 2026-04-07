import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/features/customer_app/book_your_delivery/delivery_section/models/order_detail_model.dart';
import 'package:seer_app/features/customer_app/book_your_delivery/delivery_section/repositories/delivery_repo.dart';
import 'package:seer_app/utils/api_constants/api_params.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

// Controller managing the order review, feedback submission, and detailed view
class CustomerReviewBookingScreenController extends GetxController {
  //------------------------------------------properties----------------------------------
  final DeliveryRepo deliveryRepo = DeliveryRepo();

  //------------------------------------------variables & observables---------------------
  final RxDouble rating = 0.0.obs;
  final RxBool isLoading = false.obs;
  final Rx<OrderDetailModel?> orderDetail = Rxn<OrderDetailModel>();

  // Form Field Controllers
  final TextEditingController feedbackController = TextEditingController();
  final TextEditingController cancelController = TextEditingController();

  //------------------------------------------lifecycle methods---------------------------
  @override
  void onClose() {
    feedbackController.dispose();
    cancelController.dispose();
    super.onClose();
  }

  //------------------------------------------api call functions--------------------------
  Future<void> submitFeedback(
    BuildContext context, {
    required String tripId,
    required String userId,
  }) async {
    try {
      isLoading.value = true;
      final response = await deliveryRepo.feedback(
        tripId: tripId,
        // userId: userId,
        body: {
          ApiParams.key.rating: rating.value,
          ApiParams.key.comment: feedbackController.text,
        },
      );
      debugPrint("Feedback Submitted Successfully ${response.data}");

      if (context.mounted) {
        ApiResponseHandler.handleResponse(
          shouldShowSnackbar: true,
          successSnackbarHide: false,
          context: context,
          response: response,
          onSuccess: (message, response) {
            debugPrint("Feedback Submitted Successfully");
            debugPrint("Feedback Submitted Successfully ${response.data}");
            Future.delayed(const Duration(milliseconds: 500), () {
              if (context.mounted) context.pop();
            });
            feedbackController.clear();
            rating.value = 0.0;
          },
        );
      }
    } catch (e) {
      debugPrint("API Error: submitFeedback | $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> getOrderDetail(BuildContext context, String id) async {
    try {
      if (context.mounted)
        context.pushNamed(RouteConstants.customerReviewBooking);
      isLoading.value = true;
      final response = await deliveryRepo.getOrderDetail(id);
      ApiResponseHandler.handleResponse(
        shouldShowSnackbar: false,
        successSnackbarHide: true,
        response: response,
        onSuccess: (message, response) {
          debugPrint("Order Detail Data: ${response.data}");
          orderDetail.value = OrderDetailModel.fromJson(response.data);
        },
      );
    } catch (e, stackTrace) {
      debugPrint("API Error: getOrderDetail | $e");
      debugPrint("Stacktrace: $stackTrace");
    } finally {
      isLoading.value = false;
    }
  }
}
