import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app/data/datasources/ApiManager/api_response_handler.dart';
import 'package:seer_app/features/customer_app/book_your_delivery/delivery_section/models/delivery_model.dart';
import 'package:seer_app/features/customer_app/book_your_delivery/delivery_section/repositories/delivery_repo.dart';
import 'package:seer_app/utils/constants/enum.dart';

// Controller managing the delivery orders list with multiple statuses and pagination
class CustomerDeliveryOrdersController extends GetxController {
  //------------------------------------------properties----------------------------------
  final DeliveryRepo deliveryRepo = DeliveryRepo();

  //------------------------------------------variables & observables---------------------
  final RxBool isLoading = false.obs;
  final RxBool isMoreLoading = false.obs;
  final RxList<DeliveryStatusData> activeOrders = <DeliveryStatusData>[].obs;
  final RxList<DeliveryStatusData> completedOrders = <DeliveryStatusData>[].obs;
  final RxList<DeliveryStatusData> cancelOrders = <DeliveryStatusData>[].obs;
  final RxList<DeliveryStatusData> pendingOrders = <DeliveryStatusData>[].obs;

  int _activePage = 1;
  int _completedPage = 1;
  int _cancelledPage = 1;
  bool _hasNextActive = true;
  bool _hasNextCompleted = true;
  bool _hasNextCancelled = true;

  //------------------------------------------lifecycle methods---------------------------
  @override
  void onInit() {
    super.onInit();
    getActiveOrders();
  }

  //------------------------------------------api call functions--------------------------
  Future<void> getActiveOrders({bool isRefresh = true}) async {
    if (isRefresh) {
      _activePage = 1;
      _hasNextActive = true;
      activeOrders.clear();
      isLoading.value = true;
    } else {
      if (!_hasNextActive || isMoreLoading.value) return;
      _activePage++;
      isMoreLoading.value = true;
    }

    try {
      _hasNextActive = await _fetchDeliveryList(
        OrderStatus.active,
        activeOrders,
        _activePage,
      );
      debugPrint("Active Page: $_activePage");
    } finally {
      isLoading.value = false;
      isMoreLoading.value = false;
    }
  }

  Future<void> getCompletedOrders({bool isRefresh = true}) async {
    if (isRefresh) {
      _completedPage = 1;
      _hasNextCompleted = true;
      completedOrders.clear();
      isLoading.value = true;
    } else {
      if (!_hasNextCompleted || isMoreLoading.value) return;
      _completedPage++;
      isMoreLoading.value = true;
    }

    try {
      _hasNextCompleted = await _fetchDeliveryList(
        OrderStatus.completed,
        completedOrders,
        _completedPage,
      );
    } finally {
      isLoading.value = false;
      isMoreLoading.value = false;
    }
  }

  Future<void> getCancelledOrders({bool isRefresh = true}) async {
    if (isRefresh) {
      _cancelledPage = 1;
      _hasNextCancelled = true;
      cancelOrders.clear();
      isLoading.value = true;
    } else {
      if (!_hasNextCancelled || isMoreLoading.value) return;
      _cancelledPage++;
      isMoreLoading.value = true;
    }

    try {
      bool cancelledHasNext = await _fetchDeliveryList(
        OrderStatus.cancelled,
        cancelOrders,
        _cancelledPage,
      );
      bool expiredHasNext = await _fetchDeliveryList(
        OrderStatus.expired,
        cancelOrders,
        _cancelledPage,
      );
      _hasNextCancelled = cancelledHasNext || expiredHasNext;
    } finally {
      isLoading.value = false;
      isMoreLoading.value = false;
    }
  }

  Future<void> getPendingOrders({bool isRefresh = true}) async {
    if (isRefresh) {
      _activePage = 1;
      _hasNextActive = true;
      pendingOrders.clear();
      isLoading.value = true;
    } else {
      if (!_hasNextActive || isMoreLoading.value) return;
      _activePage++;
      isMoreLoading.value = true;
    }

    try {
      _hasNextActive = await _fetchDeliveryList(
        OrderStatus.pending,
        pendingOrders,
        _activePage,
      );
      debugPrint("Pending Page: $_activePage");
    } finally {
      isLoading.value = false;
      isMoreLoading.value = false;
    }
  }

  //------------------------------------------helper functions----------------------------
  Future<bool> _fetchDeliveryList(
    OrderStatus status,
    RxList<DeliveryStatusData> targetList,
    int page,
  ) async {
    bool hasNext = false;
    try {
      final response = await deliveryRepo.getDeliveryList(
        status,
        page: page,
        limit: 5,
      );

      ApiResponseHandler.handleResponse(
        shouldShowSnackbar: false,
        successSnackbarHide: true,
        response: response,
        onSuccess: (message, response) {
          DelivertyStatusModel? deliveryModel =
              response.data as DelivertyStatusModel?;
          if (deliveryModel?.data != null) {
            for (var item in deliveryModel!.data!) {
              bool alreadyExists = targetList.any(
                (existing) => existing.sId == item.sId,
              );
              if (!alreadyExists) targetList.add(item);
            }
          }
          final pagination = deliveryModel?.pagination;
          if (pagination != null) {
            hasNext =
                (pagination.currentPage ?? 0) < (pagination.totalPages ?? 0);
          }
        },
      );
    } catch (e, stackTrace) {
      debugPrint("API Error: _fetchDeliveryList | $e");
      debugPrint("Stacktrace: $stackTrace");
    }
    return hasNext;
  }
}
