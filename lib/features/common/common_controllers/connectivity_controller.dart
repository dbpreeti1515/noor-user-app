import 'dart:async';
import 'package:get/get.dart';
import 'package:seer_app/data/services/connectivity_services.dart';

// Controller managing internet connectivity status throughout the application
class ConnectivityController extends GetxController {
  //------------------------------------------properties----------------------------------
  final ConnectivityService _connectivityService = ConnectivityService();

  //------------------------------------------variables & observables---------------------
  final RxBool isConnected = true.obs;
  StreamSubscription<bool>? _connectivitySubscription;

  //------------------------------------------lifecycle methods---------------------------
  @override
  void onInit() {
    super.onInit();
    _initConnectivity();
  }

  @override
  void onClose() {
    _connectivitySubscription?.cancel();
    _connectivityService.dispose();
    super.onClose();
  }

  //------------------------------------------business logic functions--------------------
  Future<void> _initConnectivity() async {
    // Check initial connectivity
    final initialStatus = await _connectivityService.checkConnectivity();
    isConnected.value = initialStatus;

    // Listen to connectivity changes
    _connectivitySubscription = _connectivityService.connectionStream.listen((
      connected,
    ) {
      isConnected.value = connected;
    });
  }

  Future<bool> checkInternet() async {
    final status = await _connectivityService.checkConnectivity();
    isConnected.value = status;
    return status;
  }
}




