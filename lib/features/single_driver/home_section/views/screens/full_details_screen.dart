import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/single_driver/home_section/controllers/bid_timer_controller.dart';
import 'package:seer_app/features/single_driver/home_section/controllers/home_controller.dart';
import 'package:seer_app/features/single_driver/home_section/views/widgets/available_jobs_card.dart';
import 'package:seer_app/features/single_driver/home_section/views/widgets/bid_timer.dart';
import 'package:seer_app/utils/components/app_bar/simple_appbar.dart';
import 'package:seer_app/utils/components/shimmer/app_shimmer_effect.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/features/single_driver/home_section/views/widgets/route_information_card.dart';
import 'package:seer_app/features/common_driver_sections/common_widgets/trip_details_card.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:seer_app/utils/formatters/formatter.dart';

class FullDetailsScreen extends StatelessWidget {
  FullDetailsScreen({super.key, required this.id});
  final String id;

  final HomeController controller = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.getActiveBidsDetails(id);
    });

    final sizer = AppSizer(context);
    final String timerTag = id;

    return Obx(() {
      final bidDetailsData = controller.activeBidsDetails.value;

      // Initialize controller here if not already initialized (e.g., from home screen)
      if (!Get.isRegistered<BidTimerController>(tag: timerTag)) {
        Get.put(
          BidTimerController(
            initialMinutes: 0,
            initialSeconds: 0,
            closedAt: bidDetailsData.closedAt,
          ),
          tag: timerTag,
        );
      }

      return Scaffold(
        backgroundColor: AppColor.white,
        appBar: SimpleAppbar(
          title: L10n.tr.sd_tripDetails,
          leadingIcon: Icon(Icons.arrow_back_ios),
          trailingIcon: Padding(
            padding: EdgeInsets.only(right: sizer.w(15)),
            child:
                controller.isLoading.value
                    ? Row(
                      children: [
                        AppShimerEffect.buildDefaultShimmer(
                          height: sizer.h(48),
                          width: sizer.w(48),
                          radius: sizer.w(5),
                        ),
                        SizedBox(width: sizer.w(10)),
                        AppShimerEffect.buildDefaultShimmer(
                          height: sizer.h(48),
                          width: sizer.w(48),
                          radius: sizer.w(5),
                        ),
                      ],
                    )
                    : Get.isRegistered<BidTimerController>(tag: timerTag)
                    ? BidTimerWidget(tag: timerTag)
                    : SizedBox(),
          ),
        ),

        body:
            controller.isLoading.value
                ? AppShimerEffect.buildBookingDetailShimmer(context)
                : SafeArea(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: EdgeInsets.all(sizer.w(15)),
                      child: Column(
                            children: [
                              Align(
                                alignment: Alignment.centerLeft,
                                child: BidAmountWidget(
                                  amount:
                                      "${bidDetailsData.bidAmount} ${bidDetailsData.currency}",
                                ),
                              ),
                              SizedBox(height: sizer.w(20)),
                              RouteInformationCard(
                                items: [
                                  RouteItemData(
                                    title: L10n.tr.pickUp,
                                    address:
                                        bidDetailsData
                                            .pickupLocation
                                            ?.location ??
                                        '',
                                    iconPath: AppSvg.pickUp,
                                    isPickUp: true,
                                    pickupDate: TFormatter.formatBidDate(
                                      bidDetailsData.pickupLocation?.date,
                                    ),
                                    pickupTime:
                                        bidDetailsData.pickupLocation?.time ??
                                        '',
                                    initiallyExpanded: false,
                                  ),
                                  ...?bidDetailsData.deliveryLocation?.map(
                                    (loc) => RouteItemData(
                                      title: L10n.tr.dropOff,
                                      address: loc.location ?? '',
                                      iconPath: AppSvg.dropOff,
                                      isPickUp: false,
                                      orderType: loc.orderType ?? '',
                                      approximateWeight:
                                          loc.approximateWeight?.toString() ??
                                          '',
                                      dimensions:
                                          loc.dimensions == null
                                              ? ''
                                              : "${loc.dimensions!.length} x ${loc.dimensions!.width} x ${loc.dimensions!.height}",
                                      description: loc.productDescription ?? '',
                                      initiallyExpanded: false,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: sizer.w(20)),
                              TripDetailsCard(
                                vehicleInfo: bidDetailsData.truck ?? '',
                                date: TFormatter.formatBidDate(
                                  bidDetailsData.pickupLocation?.date,
                                ),
                                time: bidDetailsData.pickupLocation?.time ?? '',
                              ),
                            ],
                          )
                          .animate()
                          .fadeIn(duration: 300.ms)
                          .slideY(
                            begin: 0.1,
                            duration: 300.ms,
                            curve: Curves.easeOutCubic,
                          ),
                    ),
                  ),
                ),
      );
    });
  }
}
