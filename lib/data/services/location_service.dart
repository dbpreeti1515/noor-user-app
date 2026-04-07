import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';

/// Custom exception for location permission denied forever
class LocationPermissionDeniedException implements Exception {
  final String message;
  final bool isPermanentlyDenied;

  LocationPermissionDeniedException({
    required this.message,
    this.isPermanentlyDenied = false,
  });

  @override
  String toString() => message;
}

class LocationService {
  /// Opens the app settings for the user to manually enable location permission
  static Future<bool> openAppSettings() async {
    return await Geolocator.openAppSettings();
  }

  /// Opens the location settings on the device
  static Future<bool> openLocationSettings() async {
    return await Geolocator.openLocationSettings();
  }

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
        throw LocationPermissionDeniedException(
          message: L10n.tr.locationPermissionDenied,
          isPermanentlyDenied: false,
        );
      }
    }

    if (permission == LocationPermission.deniedForever) {
      throw LocationPermissionDeniedException(
        message: L10n.tr.locationPermissionPermanentlyDenied,
        isPermanentlyDenied: true,
      );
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



