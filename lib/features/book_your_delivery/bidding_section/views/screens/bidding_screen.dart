import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/book_your_delivery/bidding_section/controller/bidding_screen_controller.dart';
import 'package:seer_app/features/book_your_delivery/bidding_section/views/widgets/bid_timer.dart';
import 'package:seer_app/features/book_your_delivery/bidding_section/views/widgets/bidding_shimmer.dart';
import 'package:seer_app/features/book_your_delivery/bidding_section/views/widgets/driver_bids_tile.dart';
import 'package:seer_app/features/book_your_delivery/bidding_section/views/widgets/driver_detail_bottomsheet.dart';
import 'package:seer_app/features/book_your_delivery/delivery_dashboard/controllers/delivery_dashboard_controller.dart';
import 'package:seer_app/features/book_your_delivery/delivery_dashboard/model/vehicle_model.dart';
import 'package:seer_app/features/book_your_delivery/delivery_dashboard/views/widgets/vehicle_container.dart';
import 'package:seer_app/features/common/common_models/delivery_data_model.dart';
import 'package:seer_app/utils/components/alert%20dialoge/custom_alert_dialoge.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/common_component/delivery_detail_card.dart';
import 'package:seer_app/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_json.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

import 'package:intl/intl.dart';

class BiddingScreen extends StatelessWidget {
  const BiddingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    final controller = Get.find<BiddingController>();
    // final controller = Get.put(BiddingController());
    final deliveryController = Get.find<DeliveryDashboardController>();
    // final mainIndex = deliveryController.selectedSubVehicleIndex.value;
    return Scaffold(
      appBar: SimpleAppbar(
        title: L10n.tr.bidding,
        trailingWidget: Obx(() {
          if (controller.tripData.value == null ||
              !controller.isBiddingAvailable.value) {
            return const SizedBox.shrink();
          }
          return Padding(
            padding: EdgeInsets.only(right: sizer.w(16)),
            child: ReusableButton2(
              width: sizer.w(132),
              height: sizer.h(34),
              onTap: () {
                CustomAlertPopup.showCustomAlertPopup(
                  context: context,
                  title: L10n.tr.cancelBooking,
                  description: L10n.tr.cancleDescription,
                  cancelText: L10n.tr.cancel,
                  onTapText: L10n.tr.submit,
                  titleColor: AppColor.redIcon,
                  controller: controller.cancelController,
                  hintText: L10n.tr.additionalComment,
                  insetPadding: EdgeInsets.symmetric(horizontal: sizer.w(16)),
                  isLoading: controller.isCanceling,
                  onTap: () {
                    log("1111111211111111${controller.cancelController.text}");
                    controller.cancelBidding(context);
                  },
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return "Please enter a reason for cancellation";
                    }
                    return null;
                  },
                  cancelTap: () {
                    controller.cancelController.clear();
                    context.pop();
                  },
                );
              },
              fontSize: sizer.w(14),
              text: L10n.tr.cancelBooking,
              textColor: AppColor.white,
              buttonColor: AppColor.redIcon,
            ),
          );
        }),
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const BiddingShimmer();
        }

        if (controller.showInitialSearch.value &&
            controller.tripData.value == null) {
          return Center(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                LottieBuilder.asset(
                  AppJson.searchAnimation,
                  width: sizer.w(400),
                  height: sizer.h(200),
                  fit: BoxFit.contain,
                ),
                MyMontserratText(
                  text: "Fetching trip details...",
                  fontSize: sizer.w(16),
                  color: AppColor.grey,
                ),
              ],
            ),
          );
        }

        if (controller.tripData.value == null ||
            !controller.isBiddingAvailable.value) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SvgPicture.asset(AppSvg.emptyBidding),
                SizedBox(height: sizer.h(19)),
                MyMontserratText(
                  text: L10n.tr.emptyBidding,
                  maxLines: 2,
                  color: AppColor.textBlackColor,
                  fontSize: sizer.w(17),
                  fontWeight: FontWeight.normal,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          );
        }

        final trip = controller.tripData.value!;
        final pickup = trip.pickupLocation;

        List<DeliveryDetailItemData> deliveryItems = [];

        // Add Pickup
        if (pickup != null) {
          deliveryItems.add(
            DeliveryDetailItemData(
              title: L10n.tr.pickUp,
              address: pickup.location,
              iconPath: AppSvg.pickUp,
              isPickUp: true,
              senderName: pickup.name,
              phoneNumber: pickup.phoneNumber,
              pickupDate:
                  pickup.date != null
                      ? DateFormat('dd/MM/yyyy').format(pickup.date!)
                      : "",
              pickupTime: pickup.time,
              initiallyExpanded: true,
            ),
          );
        }

        // Add Drop Offs
        if (trip.deliveryLocation != null) {
          for (var item in trip.deliveryLocation!) {
            deliveryItems.add(
              DeliveryDetailItemData(
                title: L10n.tr.dropOff,
                address: item.location,
                iconPath: AppSvg.dropOff,
                isPickUp: false,
                receiverName: item.name,
                receiverNumber: item.phoneNumber,
                orderType: item.orderType,
                approximateWeight: "${item.approximateWeight} Kg",
                dimensions:
                    "${item.dimensions?.length} X ${item.dimensions?.width} X ${item.dimensions?.height} cm",
                description: item.productDescription?.en ?? "",
                initiallyExpanded: false,
              ),
            );
          }
        }

        // Find truck details
        TruckDetails? matchedTruck;
        if (trip.truck != null) {
          for (var vehicle in deliveryController.vehicleList) {
            final found = vehicle.truckDetails?.firstWhereOrNull(
              (t) => t.name == trip.truck?.name,
            );
            if (found != null) {
              matchedTruck = found;
              break;
            }
          }
          // Fallback to construction from trip.truck if not found in list
          matchedTruck ??= TruckDetails(
            name: trip.truck?.name,
            imagePath: trip.truck?.image,
            maximumLoad: trip.truck?.capacity,
            size: trip.truck?.size,
          );
        }

        return SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(sizer.w(17)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                BidTimerWidget(
                  amount: trip.bidAmount?.toDouble() ?? 0,
                  currency: trip.currency ?? 'SAR',
                  minutes: controller.minutes,
                  seconds: controller.seconds,
                ).animate().fade().slideY(begin: -0.1),
                SizedBox(height: sizer.h(14)),
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(sizer.w(20)),
                  decoration: BoxDecoration(
                    color: AppColor.white,
                    borderRadius: BorderRadius.circular(sizer.w(10)),
                    border: Border.all(
                      color: AppColor.black.withAlpha((.05 * 255).round()),
                      width: 1,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withAlpha((0.02 * 255).round()),
                        blurRadius: 10,
                        spreadRadius: 0,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SelectedVehicleContainer(
                        truckDetails: matchedTruck,
                        isBidding: true,
                      ),

                      SizedBox(height: sizer.h(14)),
                      Divider(
                        color: AppColor.borderColor.withValues(alpha: .5),
                      ),
                      MyMontserratText(
                        text: L10n.tr.bidPlacedOn,
                        fontSize: sizer.w(14),
                        color: AppColor.textColor,
                        fontWeight: FontWeight.w600,
                      ),
                      MyMontserratText(
                        text:
                            'Date: ${trip.createdAt != null ? DateFormat('dd-MM-yyyy').format(trip.createdAt!) : ""}  Time: ${trip.createdAt != null ? DateFormat('hh:mm a').format(trip.createdAt!) : ""}',
                        fontSize: sizer.w(12),
                        color: AppColor.sheltenGrey,
                        fontWeight: FontWeight.w500,
                      ),

                      SizedBox(height: sizer.h(24)),

                      DeliveryDetailCard(items: deliveryItems),
                    ],
                  ),
                ).animate().fade(delay: 100.ms).slideY(begin: 0.1),
                SizedBox(height: sizer.h(14)),
                SizedBox(
                  width: sizer.w(387),
                  child: Card(
                    child: Padding(
                      padding: EdgeInsets.all(sizer.w(6)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(height: sizer.h(9)),
                          MyMontserratText(
                            text: L10n.tr.driverBids,
                            color: AppColor.black,
                            fontSize: sizer.w(14),
                            fontWeight: FontWeight.w600,
                          ),
                          SizedBox(height: sizer.h(9)),
                          Obx(() {
                            if (controller.driverBids.isEmpty) {
                              return Padding(
                                padding: EdgeInsets.only(
                                  top: sizer.h(10),
                                  bottom: sizer.h(30),
                                ),
                                child: Center(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      LottieBuilder.asset(
                                        AppJson.searchAnimation,
                                        width: sizer.w(200),
                                        height: sizer.h(150),
                                        fit: BoxFit.contain,
                                      ),
                                      MyMontserratText(
                                        text: "Waiting for driver bids...",
                                        fontSize: sizer.w(14),
                                        color: AppColor.grey,
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }
                            return ListView.builder(
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              itemCount: controller.driverBids.length,
                              itemBuilder: (context, index) {
                                final bid = controller.driverBids[index];
                                final driver = bid.driver;
                                return DriverBidsTile(
                                  imageUrl:
                                      driver?.personalimage ??
                                      'https://static.vecteezy.com/system/resources/thumbnails/037/098/807/small/ai-generated-a-happy-smiling-professional-man-light-blurry-office-background-closeup-view-photo.jpg',
                                  name: driver?.fullName ?? 'Unknown Driver',
                                  rate:
                                      "${bid.bidAmount}${trip.currency ?? ""}", //'﷼'
                                  rating:
                                      driver?.ratings?.toStringAsFixed(1) ??
                                      '0.0',
                                  onTap: () {
                                    if (bid.id != null) {
                                      controller.getBidderDetail(bid.id!);
                                      showDriverDetailBottomSheet(
                                        context,
                                        controller,
                                      );
                                    }
                                  },
                                );
                              },
                            );
                          }),
                        ],
                      ),
                    ),
                  ),
                ).animate().fade(delay: 200.ms).slideY(begin: 0.1),
              ],
            ),
          ),
        );
      }),
    );
  }
}
