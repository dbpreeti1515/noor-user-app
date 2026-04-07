import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:seer_app/utils/constants/app_colors.dart';

class BookingMapScreenController extends GetxController {
  Rx<GoogleMapController?> mapController = Rx<GoogleMapController?>(null);
  RxBool isLocationGranted = false.obs;
  Rx<LatLng> currentLocation = const LatLng(46.5, -119.5).obs;

  final RxSet<Polyline> polylines = <Polyline>{}.obs;
  final RxSet<Marker> markers = <Marker>{}.obs;

  final CameraPosition initialPosition = const CameraPosition(
    target: LatLng(46.5, -119.5),
    zoom: 1.0,
  );

  // Replace with your actual key (KEEP PRIVATE)
  final String googleApiKey = 'AIzaSyCQ4pjqi6m2VKB2Wp83L4rtnEKZD9eWUy0';

  @override
  void onInit() {
    super.onInit();
    requestLocationPermission();
  }

  void onMapCreated(GoogleMapController controller) {
    mapController.value = controller;
  }

  @override
  void onClose() {
    // Prevent late async callbacks from calling into a disposed map.
    try {
      mapController.value?.dispose();
    } catch (_) {}
    mapController.value = null;
    super.onClose();
  }

  Future<void> requestLocationPermission() async {
    final status = await Permission.location.request();
    if (status.isGranted) {
      isLocationGranted.value = true;
      await getCurrentLocation();
    } else if (status.isPermanentlyDenied) {
      await openAppSettings();
    }
  }

  Future<void> getCurrentLocation() async {
    try {
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );

      currentLocation.value = LatLng(position.latitude, position.longitude);

      try {
        final controller = mapController.value;
        if (controller == null || isClosed) return;
        await controller.animateCamera(
          CameraUpdate.newLatLngZoom(currentLocation.value, 14),
        );
      } catch (e) {
        // Some devices throw when the map is not fully ready yet.
        debugPrint("animateCamera(currentLocation) failed: $e");
      }

      markers.add(
        Marker(
          markerId: const MarkerId("currentLocation"),
          position: currentLocation.value,
          infoWindow: const InfoWindow(title: "You are here"),
        ),
      );
    } catch (e) {
      debugPrint("Error getting location: $e");
    }
  }

  Future<void> drawRouteBetweenPoints(LatLng start, LatLng end) async {
    // Capture the current controller so we don't animate after disposal.
    final controllerAtCallTime = mapController.value;
    if (controllerAtCallTime == null) return;

    final polylinePoints = PolylinePoints(
      apiKey: 'AIzaSyCQ4pjqi6m2VKB2Wp83L4rtnEKZD9eWUy0',
    );

    final request = PolylineRequest(
      origin: PointLatLng(start.latitude, start.longitude),
      destination: PointLatLng(end.latitude, end.longitude),
      mode: TravelMode.driving,
    );

    final result = await polylinePoints.getRouteBetweenCoordinates(
      request: request,
    );

    if (result.points.isNotEmpty) {
      final routeCoords =
          result.points.map((e) => LatLng(e.latitude, e.longitude)).toList();

      if (isClosed || mapController.value != controllerAtCallTime) return;
      if (routeCoords.isEmpty) return;

      polylines.clear();
      polylines.add(
        Polyline(
          polylineId: const PolylineId("route"),
          points: routeCoords,
          color: AppColor.buttonColor,
          width: 5,
        ),
      );

      markers.clear();
      markers.addAll([
        Marker(
          markerId: const MarkerId('start'),
          position: start,
          infoWindow: const InfoWindow(title: 'Start'),
        ),
        Marker(
          markerId: const MarkerId('end'),
          position: end,
          infoWindow: const InfoWindow(title: 'End'),
        ),
      ]);

      try {
        // `newLatLngBounds` can be fragile with very small/degenerate routes.
        if (routeCoords.length == 1) {
          await controllerAtCallTime.animateCamera(
            CameraUpdate.newLatLngZoom(routeCoords.first, 14),
          );
        } else {
          await controllerAtCallTime.animateCamera(
            CameraUpdate.newLatLngBounds(
              _boundsFromLatLngList(routeCoords),
              50,
            ),
          );
        }
      } catch (e) {
        debugPrint("animateCamera(route) failed: $e");
      }
    } else {
      log('âŒ Error fetching polyline: ${result.errorMessage}');
    }
  }

  /// Utility to create bounds around route
  LatLngBounds _boundsFromLatLngList(List<LatLng> list) {
    if (list.isEmpty) {
      // Shouldn't happen because we guard above, but keep this safe.
      return LatLngBounds(northeast: LatLng(0, 0), southwest: LatLng(0, 0));
    }
    double x0 = list.first.latitude;
    double x1 = list.first.latitude;
    double y0 = list.first.longitude;
    double y1 = list.first.longitude;

    for (LatLng latLng in list) {
      if (latLng.latitude > x1) x1 = latLng.latitude;
      if (latLng.latitude < x0) x0 = latLng.latitude;
      if (latLng.longitude > y1) y1 = latLng.longitude;
      if (latLng.longitude < y0) y0 = latLng.longitude;
    }

    return LatLngBounds(northeast: LatLng(x1, y1), southwest: LatLng(x0, y0));
  }
}














