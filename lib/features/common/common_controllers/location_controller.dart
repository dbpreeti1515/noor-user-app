import 'dart:developer';
import 'package:get/get.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/data/services/location_service.dart';
import 'package:seer_app/utils/components/snackbar/app_snackbar.dart';

class LocationController extends GetxController {
  var isLoading = false.obs;
  var address = ''.obs;
  var latitude = 0.0.obs;
  var longitude = 0.0.obs;

  @override
  void onInit() {
    fetchLocation(openSettins: false);
    super.onInit();
  }

  Future<void> fetchLocation({bool openSettins = true}) async {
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
      log(e.toString());
      address.value = L10n.tr.locationNotFound;

      // Show toast message for permission denied
      AppSnackBar.showToast(message: e.message);

      // Open app settings so user can enable permission manually
      openSettins ? await LocationService.openAppSettings() : null;
    } catch (e) {
      log(e.toString());
      address.value = L10n.tr.locationNotFound;
    } finally {
      isLoading.value = false;
    }
  }
}
