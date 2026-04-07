import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/features/company_driver/data/repositories/bookings_repository.dart';
import 'package:seer_app/utils/routes/route_constant.dart';
import '../models/booking_detail_model.dart';

class BookingDetailController extends GetxController {
  // *************************** Rx Variables ***************************
  final RxBool isLoading = false.obs;
  var bookingDetailData = Rxn<BookingDetailData>();
  final commentController = TextEditingController();

  @override
  void onClose() {
    commentController.dispose();
    super.onClose();
  }

  // *************************** Dependencies Injection ***************************
  final BookingsRepository bookingsRepo = BookingsRepository();

  // *************************** Api Call ***************************
  Future<void> getBookingDetail(String id, BuildContext context) async {
    try {
      if (context.mounted) {
        context.pushNamed(AppRoutes.bookingDetailScreen);
      }
      isLoading.value = true;
      ApiResponseHandler.handleResponse(
        shouldShowSnackbar: false,
        successSnackbarHide: true,
        context: context,
        response: await bookingsRepo.getBookingDetail(id),
        onSuccess: (message, response) {
          bookingDetailData.value = BookingDetailData.fromJson(response.data);
        },
      );
    } catch (e) {
      log(e.toString());
    } finally {
      isLoading.value = false;
    }
  }
}
