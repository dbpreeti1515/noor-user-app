import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';

class LocationService {
  static Future<Position> getCurrentPosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Check location service
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw L10n.tr.locationServicesAreDisabled;
    }

    // Check permission
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        throw L10n.tr.locationPermissionDenied;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw L10n.tr.locationPermissionPermanentlyDenied;
    }

    return await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(accuracy: LocationAccuracy.high),
    );
  }

  static Future<String> getAddressFromLatLng(double lat, double lng) async {
    final placemarks = await placemarkFromCoordinates(lat, lng);
    final place = placemarks.first;

    return "${place.locality}, ${place.administrativeArea}, ${place.country}";
  }
}
