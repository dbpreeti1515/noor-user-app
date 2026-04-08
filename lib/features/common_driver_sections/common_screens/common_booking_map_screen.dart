import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/common_driver_sections/common_controllers/common_booking_detail_controller.dart';
import 'package:seer_app/features/common_driver_sections/common_controllers/common_booking_map_screen_controller.dart';
import 'package:seer_app/features/common_driver_sections/common_widgets/booking_bottomsheets.dart';
import 'package:seer_app/utils/components/app_bar/simple_appbar.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class CommonBookingMapScreen extends StatelessWidget {
  final controller = Get.put(CommonBookingMapScreenController());
  CommonBookingMapScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bookingDetailController = Get.find<CommonBookingDetailController>();
    final sizer = AppSizer(context);
    return Scaffold(
      appBar: SimpleAppbar(
        title: L10n.tr.dr_onTheWay,
        leadingIcon: SvgPicture.asset(AppSvg.backIcon),
        trailingIcon: Obx(() {
          final data = bookingDetailController.bookingDetailData.value;
          return InkWell(
            onTap: () {
              context.pushNamed(
                RouteConstants.chatDetailScreen,
                extra: {
                  'id': data?.id,
                  'name': data?.customerName,
                  'imageUrl': data?.customerProfilePicture,
                },
              );
            },
            child: SvgPicture.asset(AppSvg.chatIcon, width: sizer.w(50)),
          );
        }),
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
