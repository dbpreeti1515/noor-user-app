import 'dart:developer';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_model.dart';
import 'package:seer_app/data/datasources/ApiManager/network_api_service.dart';
import 'package:seer_app/features/company_driver/data/repositories/bookings_repository.dart';
import 'package:seer_app/utils/components/snackbar/app_snackbar.dart';
import 'package:seer_app/features/company_driver/booking_section/controllers/booking_detail_controller.dart';
import 'package:seer_app/features/company_driver/booking_section/models/booking_detail_model.dart';
import 'package:seer_app/utils/api_constants/api_params.dart';
import 'package:seer_app/utils/components/loader/full_screen_loader.dart';
import 'package:seer_app/utils/constants/enum.dart';
import 'package:seer_app/utils/routes/route_constant.dart';
import 'package:seer_app/utils/utils.dart';

class DropPoint {
  final String address;
  final String name;
  final String orderType;
  final String phone;
  final String appxWeight;
  final String lwh;
  final String description;
  final int originalIndex;

  DropPoint({
    required this.address,
    required this.name,
    required this.orderType,
    required this.phone,
    required this.appxWeight,
    required this.lwh,
    required this.description,
    required this.originalIndex,
  });
}

class BookingBottomSheetController extends GetxController {
  final BookingsRepository bookingsRepo = BookingsRepository();

  Rx<BookingStage> stage = BookingStage.arrivedAtPickup.obs;
  Rx<BookingDetailData?> bookingDetail = Rx<BookingDetailData?>(null);
  RxBool isLoading = false.obs;

  RxBool hasError = false.obs;
  RxString otpText = "".obs;
  late TextEditingController otpController;

  // Safe reset: always dispose old controller before creating a new one.
  void _resetOtpController() {
    try {
      otpController.dispose();
    } catch (_) {}
    otpController = TextEditingController();
    otpText.value = "";
  }

  // Document/image lists
  final pickUpImages = <File>[].obs;
  final dropOffImages = <File>[].obs;

  // Drop address tracking
  final RxList<DropPoint> remainingDropPoints = <DropPoint>[].obs;

  RxInt selectedDropIndex = (-1).obs;
  RxBool isDropSelected = false.obs;
  DropPoint? currentDropPoint;

  @override
  void onInit() {
    otpController = TextEditingController();
    super.onInit();
    try {
      final bookingsController = Get.find<BookingDetailController>();
      ever(bookingsController.bookingDetailData, (BookingDetailData? data) {
        if (data != null) {
          setBookingDetail(data);
        }
      });
      if (bookingsController.bookingDetailData.value != null) {
        setBookingDetail(bookingsController.bookingDetailData.value!);
      }
    } catch (e) {
      debugPrint("BookingBottomSheetController: BookingsController not found");
    }
  }

  @override
  void onClose() {
    try {
      otpController.dispose();
    } catch (_) {}
    super.onClose();
  }

  Future<void> refreshBookingDetail() async {
    final tripId = bookingDetail.value?.id;
    if (tripId == null) return;
    try {
      final response = await bookingsRepo.getBookingDetail(tripId);
      if (response.status == Status.success) {
        final data = BookingDetailData.fromJson(response.data);
        try {
          Get.find<BookingDetailController>().bookingDetailData.value = data;
        } catch (_) {
          setBookingDetail(data);
        }
      }
    } catch (e) {
      debugPrint("Error refreshing booking detail: $e");
    }
  }

  // pick images methods

  Future<void> pickImage(List<File> targetList, ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);
    if (pickedFile != null) targetList.add(File(pickedFile.path));
  }

  void removeImage(List<File> targetList, int index) =>
      targetList.removeAt(index);

  /// Sets the booking detail and populates drop points
  void setBookingDetail(BookingDetailData data) {
    bookingDetail.value = data;

    // Remember current selection to restore it
    int? previouslySelectedOriginal = currentDropPoint?.originalIndex;

    remainingDropPoints.clear();
    if (data.deliveryLocation != null) {
      for (int i = 0; i < data.deliveryLocation!.length; i++) {
        var loc = data.deliveryLocation![i];
        TripEnums dropStatus = TripEnumUtils.getTripEnum(
          loc.status?.toLowerCase(),
        );
        if (dropStatus != TripEnums.completed) {
          remainingDropPoints.add(
            DropPoint(
              address: loc.location ?? '',
              name: loc.name ?? '',
              orderType: loc.orderType ?? '',
              phone: loc.phoneNumber ?? '',
              appxWeight: "${loc.approximateWeight ?? 0} Kg",
              lwh:
                  "${loc.dimensions?.length ?? 0} x ${loc.dimensions?.width ?? 0} x ${loc.dimensions?.height ?? 0}",
              description: loc.productDescription ?? '',
              originalIndex: i,
            ),
          );
        }
      }
    }

    // Restore selection safely if it still exists
    if (previouslySelectedOriginal != null) {
      int restoredIdx = remainingDropPoints.indexWhere(
        (dp) => dp.originalIndex == previouslySelectedOriginal,
      );
      if (restoredIdx != -1) {
        selectedDropIndex.value = restoredIdx;
        currentDropPoint = remainingDropPoints[restoredIdx];
      } else {
        selectedDropIndex.value = -1;
        currentDropPoint = null;
        isDropSelected.value = false;
      }
    }

    _determineInitialStage(data);
  }

  void _determineInitialStage(BookingDetailData data) {
    String? pickupStatusStr = data.pickupLocation?.status?.toLowerCase();
    TripEnums pickupStatus = TripEnumUtils.getTripEnum(pickupStatusStr);

    if (pickupStatus == TripEnums.pending) {
      stage.value = BookingStage.arrivedAtPickup;
      return;
    } else if (pickupStatus == TripEnums.arrived) {
      final proofPhotos = data.pickupLocation?.proofPhotos ?? [];
      if (proofPhotos.isEmpty) {
        // Documents not yet uploaded â€” show upload screen
        if (stage.value != BookingStage.verifyPickUpOtp) {
          stage.value = BookingStage.pickupDocsAttached;
        }
      } else {
        // Documents already uploaded â€” go straight to OTP
        stage.value = BookingStage.verifyPickUpOtp;
      }
      return;
    }

    if (pickupStatus == TripEnums.completed) {
      if (data.deliveryLocation == null || data.deliveryLocation!.isEmpty) {
        stage.value = BookingStage.tripCompleted;
        return;
      }

      int arrivedIdx = data.deliveryLocation!.indexWhere(
        (loc) =>
            TripEnumUtils.getTripEnum(loc.status?.toLowerCase()) ==
            TripEnums.arrived,
      );

      if (arrivedIdx != -1) {
        int dropPointIndex = remainingDropPoints.indexWhere(
          (dp) => dp.originalIndex == arrivedIdx,
        );
        if (dropPointIndex != -1) {
          selectDrop(dropPointIndex);
        }

        final proofPhotos = data.deliveryLocation![arrivedIdx].proofPhotos;
        if (proofPhotos.isEmpty) {
          // Documents not yet uploaded â€” show upload screen
          if (stage.value != BookingStage.verifyDropOtp) {
            stage.value = BookingStage.dropDocsAttached;
          }
        } else {
          // Documents already uploaded â€” go straight to OTP
          stage.value = BookingStage.verifyDropOtp;
        }
        return;
      }

      bool allCompleted = data.deliveryLocation!.every(
        (loc) =>
            TripEnumUtils.getTripEnum(loc.status?.toLowerCase()) ==
            TripEnums.completed,
      );

      if (allCompleted) {
        stage.value = BookingStage.tripCompleted;
        return;
      }

      int pendingCount =
          data.deliveryLocation!
              .where(
                (loc) =>
                    TripEnumUtils.getTripEnum(loc.status?.toLowerCase()) ==
                    TripEnums.pending,
              )
              .length;

      if (pendingCount >= 1) {
        // Check if we are already in arrivedAtDrop with a valid pending selection
        if (stage.value == BookingStage.arrivedAtDrop &&
            currentDropPoint != null) {
          int selectedOriginal = currentDropPoint!.originalIndex;
          if (selectedOriginal < data.deliveryLocation!.length) {
            var status = TripEnumUtils.getTripEnum(
              data.deliveryLocation![selectedOriginal].status?.toLowerCase(),
            );
            if (status == TripEnums.pending) {
              // User already selected and is in the delivery flow â€” keep it.
              return;
            }
          }
        }

        // Always let user select manually, even if only 1 remains.
        isDropSelected.value = false;
        selectedDropIndex.value = -1;
        stage.value = BookingStage.selectDropDetail;
        return;
      }
    }
  }

  /// Selects a drop point for current delivery flow
  void selectDrop(int index) {
    if (index < 0 || index >= remainingDropPoints.length) return;

    selectedDropIndex.value = index;
    currentDropPoint = remainingDropPoints[index];
    isDropSelected.value = true;
  }

  /// Advances to the next stage in the booking flow
  Future<void> nextStage(BuildContext context) async {
    switch (stage.value) {
      case BookingStage.arrivedAtPickup:
        await _handleArriveAtPickup(context);
        break;

      case BookingStage.pickupDocsAttached:
        if (await _handleUploadProof('pickup', context)) {
          _resetOtpController();
          stage.value = BookingStage.verifyPickUpOtp;
          await refreshBookingDetail();
        }
        break;

      case BookingStage.verifyPickUpOtp:
        await _handleVerifyPickupOtp(context);
        break;

      case BookingStage.selectDropDetail:
        if (isDropSelected.value && selectedDropIndex.value != -1) {
          stage.value = BookingStage.arrivedAtDrop;
        }
        break;

      case BookingStage.arrivedAtDrop:
        await _handleArriveAtDelivery(context);
        break;

      case BookingStage.dropDocsAttached:
        if (await _handleUploadProof('delivery', context)) {
          _resetOtpController();
          stage.value = BookingStage.verifyDropOtp;
          await refreshBookingDetail();
        }
        break;

      case BookingStage.verifyDropOtp:
        await _handleVerifyDeliveryOtp(context);
        break;

      case BookingStage.tripCompleted:
        break;
    }
  }

  Future<void> startTrip(String tripId, BuildContext context) async {
    try {
      FullScreenLoader.show();
      ApiResponseHandler.handleResponse(
        shouldShowSnackbar: true,
        successSnackbarHide: true,
        response: await bookingsRepo.startTrip(tripId: tripId),
        onSuccess: (message, response) {
          context.pushNamed(AppRoutes.bookingMapDetail);
        },
        onError: (message, response) {
          AppSnackBar.showSnackbar(context: context, title: message);
        },
      );
    } catch (e) {
      log(e.toString());
    } finally {
      FullScreenLoader.stopLoading();
    }
  }

  /// API Call for Arrived at Pickup
  Future<void> _handleArriveAtPickup(BuildContext context) async {
    final tripId = bookingDetail.value?.id;
    if (tripId == null) {
      AppSnackBar.showSnackbar(
        context: context,
        title: L10n.tr.dr_error,
        message: L10n.tr.dr_tripIdNotFound,
        type: SnackbarType.error,
      );
      return;
    }

    isLoading.value = true;
    try {
      final response = await bookingsRepo.arriveAtPickup(tripId);
      if (context.mounted && response.status == Status.success) {
        AppSnackBar.showSnackbar(
          context: context,
          title: L10n.tr.dr_success,
          message: response.message,
          type: SnackbarType.success,
        );
        await refreshBookingDetail();
      } else {
        AppSnackBar.showSnackbar(
          context: context,
          title: L10n.tr.dr_error,
          message: response.message,
          type: SnackbarType.error,
        );
      }
    } catch (e) {
      AppSnackBar.showSnackbar(
        context: context,
        title: L10n.tr.dr_error,
        message: e.toString(),
        type: SnackbarType.error,
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// API Call for Upload Proof
  Future<bool> _handleUploadProof(
    String stageName,
    BuildContext context,
  ) async {
    final tripId = bookingDetail.value?.id;
    if (tripId == null) {
      AppSnackBar.showSnackbar(
        context: context,
        title: L10n.tr.dr_error,
        message: L10n.tr.dr_tripIdNotFound,
        type: SnackbarType.error,
      );
      return false;
    }

    final images = stageName == "pickup" ? pickUpImages : dropOffImages;
    if (images.isEmpty) {
      AppSnackBar.showSnackbar(
        context: context,
        title: L10n.tr.dr_error,
        message: L10n.tr.dr_pleaseUploadAtLeastOneImage,
        type: SnackbarType.error,
      );
      return false;
    }

    isLoading.value = true;
    try {
      final response = await bookingsRepo.uploadProof(
        tripId: tripId,
        stage: stageName,
        documents: images,
        deliveryIndex: currentDropPoint?.originalIndex,
      );
      if (context.mounted && response.status == Status.success) {
        AppSnackBar.showSnackbar(
          context: context,
          title: L10n.tr.dr_success,
          message: response.message,
          type: SnackbarType.success,
        );
        return true;
      } else {
        AppSnackBar.showSnackbar(
          context: context,
          title: L10n.tr.dr_error,
          message: response.message,
          type: SnackbarType.error,
        );
        return false;
      }
    } catch (e) {
      AppSnackBar.showSnackbar(
        context: context,
        title: L10n.tr.dr_error,
        message: e.toString(),
        type: SnackbarType.error,
      );
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  /// API Call for Verify Pickup OTP
  Future<bool> _handleVerifyPickupOtp(BuildContext context) async {
    final tripId = bookingDetail.value?.id;
    final otp = otpController.text.trim();

    if (tripId == null) {
      AppSnackBar.showSnackbar(
        context: context,
        title: L10n.tr.dr_error,
        message: L10n.tr.dr_tripIdNotFound,
        type: SnackbarType.error,
      );
      return false;
    }

    if (otp.length < 4) {
      AppSnackBar.showSnackbar(
        context: context,
        title: L10n.tr.dr_error,
        message: L10n.tr.dr_pleaseEnterAValid4DigitOtp,
        type: SnackbarType.error,
      );
      return false;
    }

    hasError.value = false;
    isLoading.value = true;
    try {
      final response = await bookingsRepo.verifyPickupOtp(
        tripId: tripId,
        body: {ApiParams.key.otp: otp},
      );
      if (context.mounted && response.status == Status.success) {
        AppSnackBar.showSnackbar(
          context: context,
          title: L10n.tr.dr_success,
          message: response.message,
          type: SnackbarType.success,
        );

        hasError.value = false;
        pickUpImages.clear();
        await refreshBookingDetail();
        return true;
      } else {
        hasError.value = true;
        AppSnackBar.showSnackbar(
          context: context,
          title: L10n.tr.dr_error,
          message: response.message,
          type: SnackbarType.error,
        );
        return false;
      }
    } catch (e) {
      AppSnackBar.showSnackbar(
        context: context,
        title: L10n.tr.dr_error,
        message: e.toString(),
        type: SnackbarType.error,
      );
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  /// Returns true if the user can navigate back to a previous stage
  bool canGoBack() {
    return stage.value != BookingStage.arrivedAtPickup;
  }

  /// Navigates to the previous stage in the booking flow
  void previousStage() {
    hasError.value = false;
    switch (stage.value) {
      case BookingStage.pickupDocsAttached:
        stage.value = BookingStage.arrivedAtPickup;
        pickUpImages.clear();
        break;

      case BookingStage.verifyPickUpOtp:
        stage.value = BookingStage.pickupDocsAttached;

        break;

      case BookingStage.selectDropDetail:
        _resetOtpController();
        stage.value = BookingStage.verifyPickUpOtp;
        break;

      case BookingStage.arrivedAtDrop:
        stage.value = BookingStage.selectDropDetail;
        break;

      case BookingStage.dropDocsAttached:
        stage.value = BookingStage.arrivedAtDrop;
        dropOffImages.clear();
        break;

      case BookingStage.verifyDropOtp:
        stage.value = BookingStage.dropDocsAttached;

        break;

      case BookingStage.tripCompleted:
        // Usually can't go back from completed, but if needed:
        // stage.value = BookingStage.verifyDropOtp;
        break;

      case BookingStage.arrivedAtPickup:
        // Cannot go back further internally
        break;
    }
  }

  /// API Call for Arrived at Delivery
  Future<bool> _handleArriveAtDelivery(BuildContext context) async {
    final tripId = bookingDetail.value?.id;
    final deliveryIndex = currentDropPoint?.originalIndex;

    if (tripId == null || deliveryIndex == null) {
      AppSnackBar.showSnackbar(
        context: context,
        title: L10n.tr.dr_error,
        message: L10n.tr.dr_tripOrDeliveryDetailsMissing,
        type: SnackbarType.error,
      );
      return false;
    }

    isLoading.value = true;
    try {
      final response = await bookingsRepo.arriveAtDelivery(
        tripId: tripId,
        deliveryIndex: deliveryIndex,
      );
      if (context.mounted && response.status == Status.success) {
        AppSnackBar.showSnackbar(
          context: context,
          title: L10n.tr.dr_success,
          message: response.message,
          type: SnackbarType.success,
        );
        await refreshBookingDetail();
        return true;
      } else {
        AppSnackBar.showSnackbar(
          context: context,
          title: L10n.tr.dr_error,
          message: response.message,
          type: SnackbarType.error,
        );
        return false;
      }
    } catch (e) {
      AppSnackBar.showSnackbar(
        context: context,
        title: L10n.tr.dr_error,
        message: e.toString(),
        type: SnackbarType.error,
      );
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  /// API Call for Verify Delivery OTP
  Future<bool> _handleVerifyDeliveryOtp(BuildContext context) async {
    final tripId = bookingDetail.value?.id;
    final deliveryIndex = currentDropPoint?.originalIndex;
    final otp = otpController.text.trim();

    if (tripId == null || deliveryIndex == null) {
      AppSnackBar.showSnackbar(
        context: context,
        title: L10n.tr.dr_error,
        message: L10n.tr.dr_tripOrDeliveryDetailsMissing,
        type: SnackbarType.error,
      );
      return false;
    }

    if (otp.length < 4) {
      AppSnackBar.showSnackbar(
        context: context,
        title: L10n.tr.dr_error,
        message: L10n.tr.dr_pleaseEnterValidOtp,
        type: SnackbarType.error,
      );
      return false;
    }

    hasError.value = false;
    isLoading.value = true;
    try {
      final response = await bookingsRepo.verifyDeliveryOtp(
        tripId: tripId,
        body: {
          ApiParams.key.otp: otp,
          ApiParams.key.deliveryIndex: deliveryIndex,
        },
      );
      if (context.mounted && response.status == Status.success) {
        AppSnackBar.showSnackbar(
          context: context,
          title: L10n.tr.dr_success,
          message: response.message,
          type: SnackbarType.success,
        );

        hasError.value = false;
        dropOffImages.clear();
        isDropSelected.value = false;
        selectedDropIndex.value = -1;
        currentDropPoint = null;
        await refreshBookingDetail();
        return true;
      } else {
        hasError.value = true;
        AppSnackBar.showSnackbar(
          context: context,
          title: L10n.tr.dr_error,
          message: response.message,
          type: SnackbarType.error,
        );
        return false;
      }
    } catch (e) {
      AppSnackBar.showSnackbar(
        context: context,
        title: L10n.tr.dr_error,
        message: e.toString(),
        type: SnackbarType.error,
      );
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  /// API Call for Resend OTP
  Future<void> handleResendOtp(BuildContext context) async {
    final tripId = bookingDetail.value?.id;
    if (tripId == null) return;

    final isPickup = stage.value == BookingStage.verifyPickUpOtp;
    final MapSD body = {ApiParams.key.stage: isPickup ? "pickup" : "delivery"};

    if (!isPickup) {
      body[ApiParams.key.deliveryIndex] = currentDropPoint?.originalIndex;
    }

    isLoading.value = true;
    try {
      final response = await bookingsRepo.resendTripOtp(
        tripId: tripId,
        body: body,
      );
      if (context.mounted && response.status == Status.success) {
        AppSnackBar.showSnackbar(
          context: context,
          title: L10n.tr.dr_success,
          message: response.message,
          type: SnackbarType.success,
        );
      } else {
        AppSnackBar.showSnackbar(
          context: context,
          title: L10n.tr.dr_error,
          message: response.message,
          type: SnackbarType.error,
        );
      }
    } catch (e) {
      AppSnackBar.showSnackbar(
        context: context,
        title: L10n.tr.dr_error,
        message: e.toString(),
        type: SnackbarType.error,
      );
    } finally {
      isLoading.value = false;
    }
  }
}
