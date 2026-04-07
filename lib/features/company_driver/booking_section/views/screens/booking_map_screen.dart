import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/company_driver/booking_section/controllers/booking_map_screen_controller.dart';
import 'package:seer_app/features/company_driver/booking_section/views/widgets/booking_bottomsheets.dart';
import 'package:seer_app/utils/components/app_bar/simple_appbar.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

import '../../controllers/booking_detail_controller.dart';

class BookingMapScreen extends StatelessWidget {
  final controller = Get.put(BookingMapScreenController());
  BookingMapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: SimpleAppbar(
        title: L10n.tr.dr_bookingDetail,
        leadingIcon: SvgPicture.asset(AppSvg.backIcon),
        trailingIcon: SvgPicture.asset(AppSvg.blackChat),
        trailingTap: () {
          final data =
              Get.find<BookingDetailController>().bookingDetailData.value;
          context.pushNamed(
            AppRoutes.chatDetailScreen,
            extra: {
              'tripId': data?.id?.toString(),
              'name': data?.customerName,
              'imageUrl': data?.customerProfilePicture,
            },
          );
        },
      ),
      body: Obx(() {
        if (!controller.isLocationGranted.value) {
          return Center(child: Text(L10n.tr.dr_locationPermissionNotGranted));
        }

        return GoogleMap(
          onMapCreated: (GoogleMapController gController) {
            controller.onMapCreated(gController);
            controller.drawRouteBetweenPoints(
              const LatLng(46.5, -119.5),
              const LatLng(47.5, -117.48),
            );
          },
          initialCameraPosition: controller.initialPosition,
          markers: controller.markers.toSet(),
          polylines: controller.polylines.toSet(),
          myLocationEnabled: true,
          myLocationButtonEnabled: true,
          zoomControlsEnabled: false,
          mapType: MapType.normal,
        );
      }),
      bottomSheet: Obx(() {
        if (!controller.isLocationGranted.value) {
          return const SizedBox.shrink();
        }
        return BookingBottomSheet();
      }),
    );
  }
}
