import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/data/services/location_service.dart';
import 'package:seer_app/utils/components/snackbar/app_snackbar.dart';

// Controller managing device location fetching and address reverse geocoding
class LocationController extends GetxController {
  //------------------------------------------variables & observables---------------------
  final RxBool isLoading = false.obs;
  final RxString address = ''.obs;
  final RxDouble latitude = 0.0.obs;
  final RxDouble longitude = 0.0.obs;

  //------------------------------------------lifecycle methods---------------------------
  @override
  void onInit() {
    fetchLocation(openSettings: false);
    super.onInit();
  }

  //------------------------------------------business logic functions--------------------
  Future<void> fetchLocation({bool openSettings = true}) async {
    try {
      isLoading.value = true;
      final position = await LocationService.getCurrentPosition();
      latitude.value = position.latitude;
      longitude.value = position.longitude;

      address.value = await LocationService.getAddressFromLatLng(
        position.latitude,
        position.longitude,
      );
    } on LocationPermissionDeniedException catch (e) {
      debugPrint("Location Permission Denied: ${e.toString()}");
      address.value = L10n.tr.locationNotFound;
      AppSnackBar.showToast(message: e.message);

      if (openSettings) {
        await LocationService.openAppSettings();
      }
    } catch (e) {
      debugPrint("Error fetching location: $e");
      address.value = L10n.tr.locationNotFound;
    } finally {
      isLoading.value = false;
    }
  }
}






