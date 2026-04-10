import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/data/datasources/local/user_preference.dart';
import 'package:seer_app/features/common_driver_sections/common_controllers/common_booking_detail_controller.dart';
import 'package:seer_app/utils/components/empty_state/empty_state_widget.dart';
import 'package:seer_app/utils/components/shimmer/app_shimmer_effect.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/features/single_driver/booking_section/controllers/single_bookings_controller.dart';
import 'package:seer_app/features/single_driver/booking_section/views/widgets/alert_box.dart';
import 'package:seer_app/features/common_driver_sections/common_widgets/expandable_delivery_card.dart';
import 'package:seer_app/utils/components/app_bar/simple_appbar.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_json.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/enum.dart';
import 'package:seer_app/utils/formatters/formatter.dart';
import 'package:seer_app/utils/routes/route_constant.dart';
import 'package:seer_app/utils/utils.dart';

class CommonBookingDetailScreen extends StatelessWidget {
  CommonBookingDetailScreen({super.key});

  final bookingsController = Get.put(SingleBookingsController());

  final bookingDetailController = Get.put(CommonBookingDetailController());

  @override
  Widget build(BuildContext context) {
    final UserPreferences prefs = UserPreferences();
    final String? role = prefs.getRoleSync();
    final sizer = AppSizer(context);
    return Scaffold(
      appBar: SimpleAppbar(
        title: L10n.tr.dr_bookingDetail,
        leadingIcon: Padding(
          padding: EdgeInsets.all(sizer.w(10)),
          child: SvgPicture.asset(AppSvg.backIcon),
        ),
        trailingIcon: Obx(() {
          final data = bookingDetailController.bookingDetailData.value;
          final statusString = data?.status;
          final statusEnum = ColorUtils.getStatusValue(statusString);
          if (bookingDetailController.isLoading.value) {
            return Row(
              children: [
                AppShimerEffect.buildDefaultShimmer(
                  height: sizer.h(48),
                  width: sizer.w(48),
                  radius: sizer.w(100),
                ),
                SizedBox(width: sizer.w(10)),
                role == UserType.company_driver.name
                    ? SizedBox.shrink()
                    : AppShimerEffect.buildDefaultShimmer(
                      height: sizer.h(48),
                      width: sizer.w(48),
                      radius: sizer.w(100),
                    ),
              ],
            );
          }
          if (statusEnum == BookingTripsStatus.completed ||
              statusEnum == BookingTripsStatus.cancelled) {
            return MyMontserratText(
              text: statusString?.capitalizeFirst ?? '',
              color: ColorUtils.getTripStatusColor(statusEnum),
              fontSize: sizer.w(15),
              fontWeight: FontWeight.w600,
            );
          }
          return Row(
            children: [
              InkWell(
                highlightColor: Colors.transparent,
                splashColor: Colors.transparent,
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
              ),
              SizedBox(width: sizer.w(5)),
              role == UserType.company_driver.name ||
                      data?.pickupLocation?.status == 'completed'
                  ? SizedBox.shrink()
                  : InkWell(
                    highlightColor: Colors.transparent,
                    splashColor: Colors.transparent,
                    onTap: () {
                      showDialog(
                        context: context,
                        builder:
                            (context) => alertBox(
                              context,
                              submitTap: () {
                                bookingDetailController.cancelTrip(
                                  tripId: data?.id.toString() ?? "",
                                  context: context,
                                );
                              },
                            ),
                      );
                    },
                    child: SvgPicture.asset(
                      AppSvg.alertIcon,
                      width: sizer.w(50),
                    ),
                  ),
            ],
          );
        }),
      ),
      body: Obx(() {
        final data = bookingDetailController.bookingDetailData.value;

        if (bookingDetailController.isLoading.value) {
          return AppShimerEffect.buildBookingDetailShimmer(context);
        }
        if (data == null) {
          return SizedBox(
            height: sizer.h(700),
            child: Center(
              child: EmptyStateWidget(
                iconPath: AppJson.noInternet,
                title: L10n.tr.somethingWentWrong,
                description: L10n.tr.sd_tripDetailNotFound,
                isLottie: true,
              ),
            ),
          );
        }
        return SingleChildScrollView(
          child: Center(
            child: Column(
              children: [
                SizedBox(height: sizer.h(20)),
                ExpandableDeliveryCard(
                  title: L10n.tr.pickUp,
                  status:
                      data.pickupLocation?.status == "pending"
                          ? L10n.tr.pending
                          : data.pickupLocation?.status == "arrived"
                          ? L10n.tr.dr_arrived
                          : data.pickupLocation?.status == "completed"
                          ? L10n.tr.completed
                          : data.pickupLocation?.status == "cancelled"
                          ? L10n.tr.cancel
                          : data.pickupLocation?.status,
                  statusColor: ColorUtils.getTripLocationStatusColor(
                    TripEnumUtils.getTripEnum(data.pickupLocation?.status),
                  ),
                  address: data.pickupLocation?.location.toString() ?? "",
                  svgIconPath: AppSvg.pickUp,
                  isExpandable: true,
                  initiallyExpanded: false,
                  senderName: data.pickupLocation?.name.toString() ?? "",
                  senderNumber:
                      data.pickupLocation?.phoneNumber.toString() ?? "",
                  pickupDate: TFormatter.formatBidDate(
                    data.pickupLocation?.date,
                  ),
                  pickupTime: data.pickupLocation?.time.toString() ?? "",
                ),
                if (data.deliveryLocation != null)
                  ...data.deliveryLocation!.map((delivery) {
                    return Column(
                      children: [
                        SizedBox(height: sizer.h(18.64)),
                        ExpandableDeliveryCard(
                          title: L10n.tr.dropOff,
                          status:
                              delivery.status == "pending"
                                  ? L10n.tr.pending
                                  : delivery.status == "arrived"
                                  ? L10n.tr.dr_arrived
                                  : delivery.status == "completed"
                                  ? L10n.tr.completed
                                  : delivery.status == "cancelled"
                                  ? L10n.tr.cancel
                                  : delivery.status,
                          statusColor: ColorUtils.getTripLocationStatusColor(
                            TripEnumUtils.getTripEnum(delivery.status),
                          ),
                          address: delivery.location.toString(),
                          svgIconPath: AppSvg.dropOff,
                          isExpandable: true,
                          initiallyExpanded: false,
                          receiverName: delivery.name.toString(),
                          receiverNumber: delivery.phoneNumber.toString(),
                          orderType: delivery.orderType.toString(),
                          approximateWeight:
                              delivery.approximateWeight.toString(),
                          dimensions:
                              "${delivery.dimensions?.length.toString() ?? ""} x ${delivery.dimensions?.width.toString() ?? ""} x ${delivery.dimensions?.height.toString() ?? ""}",
                          description: delivery.productDescription.toString(),
                        ),
                      ],
                    );
                  }),
                SizedBox(height: sizer.h(93.2)),
              ],
            ).animate().fade(delay: 100.ms).moveY(begin: 10, end: 0),
          ),
        );
      }),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: sizer.w(21.5), // 430 * 0.05
          vertical: sizer.w(20), // 430 * 0.1
        ),
        child: SafeArea(
          child: Obx(() {
            final data = bookingDetailController.bookingDetailData.value;
            final statusEnum = ColorUtils.getStatusValue(data?.status);
            if (bookingDetailController.isLoading.value) {
              return AppShimerEffect.buildDefaultShimmer(
                height: sizer.h(48),
                width: sizer.w(387),
              );
            }

            if (statusEnum == BookingTripsStatus.completed ||
                statusEnum == BookingTripsStatus.cancelled) {
              return SizedBox.shrink();
            }
            return ReusableButton(
              onTap: () {
                data?.status == "accepted"
                    ? bookingDetailController.startTrip(data?.id ?? "", context)
                    : context.pushNamed(RouteConstants.bookingMapDetail);
              },
              text: L10n.tr.dr_startTrip,
              backgroundColor: AppColor.greenText,
              textColor: AppColor.white,
            ).animate().fade(delay: 100.ms).moveY(begin: 10, end: 0);
          }),
        ),
      ),
    );
  }
}
