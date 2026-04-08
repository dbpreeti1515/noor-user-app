import 'dart:developer';
import 'package:get/get.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/features/common_driver_sections/common_driver_models/booking_trips_model.dart';
import 'package:seer_app/features/common_driver_sections/common_repositories/bookings_repo.dart';
import 'package:seer_app/utils/constants/enum.dart';

class SingleBookingsController extends GetxController {
  // *************************** Dependencies Injection ***************************
  final BookingsRepo bookingsRepo = BookingsRepo();

  // *************************** Rx Variables  ***************************
  final RxBool isLoading = false.obs;
  final RxBool isMoreLoading = false.obs;

  // *************************** List of Bookings  ***************************
  final RxList<BookingDetailData> scheduledTrips = <BookingDetailData>[].obs;
  final RxList<BookingDetailData> completedTrips = <BookingDetailData>[].obs;
  final RxList<BookingDetailData> cancelledTrips = <BookingDetailData>[].obs;

  ///--------------------Scheduled Pagination & Refresh--------------------
  int _scheduledPage = 1;
  int _completedPage = 1;
  int _cancelledPage = 1;

  bool _hasNextScheduled = true;
  bool _hasNextCompleted = true;
  bool _hasNextCancelled = true;

  ///--------------------Scheduled Job--------------------
  Future<void> getScheduleTrips({bool isRefresh = true}) async {
    if (isRefresh) {
      _scheduledPage = 1;
      _hasNextScheduled = true;
      scheduledTrips.clear();
      isLoading.value = true;
    } else {
      if (!_hasNextScheduled || isMoreLoading.value) {
        _scheduledPage++;
        isMoreLoading.value = true;
      }
    }

    try {
      _hasNextScheduled = await _fetchBookingList(
        BookingTripsStatus.scheduled,
        scheduledTrips,
        _scheduledPage,
      );
    } catch (e) {
      log(e.toString());
    } finally {
      isLoading.value = false;
      isMoreLoading.value = false;
    }
  }

  ///--------------------Completed Job--------------------
  Future<void> getCompletedTrips({bool isRefresh = true}) async {
    if (isRefresh) {
      _completedPage = 1;
      _hasNextCompleted = true;
      completedTrips.clear();
      isLoading.value = true;
    } else {
      if (!_hasNextCompleted || isMoreLoading.value) {
        _completedPage++;
        isMoreLoading.value = true;
      }
    }
    try {
      _hasNextCompleted = await _fetchBookingList(
        BookingTripsStatus.completed,
        completedTrips,
        _completedPage,
      );
    } catch (e) {
      log(e.toString());
    } finally {
      isLoading.value = false;
      isMoreLoading.value = false;
    }
  }

  ///--------------------Cancelled Job--------------------
  Future<void> getCancelledTrips({bool isRefresh = true}) async {
    if (isRefresh) {
      _cancelledPage = 1;
      _hasNextCancelled = true;
      cancelledTrips.clear();
      isLoading.value = true;
    } else {
      if (!_hasNextCancelled || isMoreLoading.value) {
        _cancelledPage++;
        isMoreLoading.value = true;
      }
    }
    try {
      _hasNextCancelled = await _fetchBookingList(
        BookingTripsStatus.cancelled,
        cancelledTrips,
        _cancelledPage,
      );
    } catch (e) {
      log(e.toString());
    } finally {
      isLoading.value = false;
      isMoreLoading.value = false;
    }
  }

  ///------------------------------------------------------------------------------------------------------
  Future<bool> _fetchBookingList(
    BookingTripsStatus status,
    RxList<BookingDetailData> targetList,
    int page,
  ) async {
    bool hasNext = false;
    try {
      final response = await bookingsRepo.getBookings(
        status: status,
        page: page,
        limit: 8,
      );

      ApiResponseHandler.handleResponse(
        shouldShowSnackbar: false,
        successSnackbarHide: true,
        response: response,
        onSuccess: (message, res) {
          final data = res.data;

          if (data != null && data.isNotEmpty) {
            for (var item in data) {
              bool alreadyExists = targetList.any(
                (existing) => existing.id == item.id,
              );
              if (!alreadyExists) {
                targetList.add(item);
              }
            }
          }

          final pagination = res.pagination;
          if (pagination != null) {
            final int currentPage = pagination['currentPage'] ?? 0;
            final int totalPages = pagination['totalPages'] ?? 0;
            hasNext = currentPage < totalPages;
          }
        },
      );
    } catch (e, stackTrace) {
      log(e.toString());
      log(stackTrace.toString());
    }
    return hasNext;
  }

  // ******************************* LifeCycle *******************************
  @override
  void onInit() {
    super.onInit();
    getScheduleTrips(isRefresh: true);
  }
}
