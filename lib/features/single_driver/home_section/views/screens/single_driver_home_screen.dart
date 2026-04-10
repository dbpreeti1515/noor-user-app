import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:seer_app/features/single_driver/home_section/controllers/home_controller.dart';
import 'package:seer_app/features/single_driver/home_section/views/widgets/available_jobs_card.dart';
import 'package:seer_app/features/single_driver/home_section/views/widgets/home_bottom_sheets.dart';
import 'package:seer_app/features/common_driver_sections/common_controllers/common_booking_detail_controller.dart';
import 'package:seer_app/features/single_driver/common/common_controllers/current_user_controller.dart';
import 'package:seer_app/utils/components/app_bar/app_bar_header.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/formatters/formatter.dart';
import 'package:seer_app/utils/routes/route_constant.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/components/shimmer/app_shimmer_effect.dart';

class SingleDriverHomeScreen extends StatefulWidget {
  const SingleDriverHomeScreen({super.key});

  @override
  State<SingleDriverHomeScreen> createState() => _SingleDriverHomeScreenState();
}

class _SingleDriverHomeScreenState extends State<SingleDriverHomeScreen> {
  final HomeController controller = Get.put(HomeController());
  final CommonBookingDetailController bookingDetailController = Get.put(
    CommonBookingDetailController(),
  );

  final CurrentSingleDriverController profileController = Get.put(
    CurrentSingleDriverController(),
  );

  final RefreshController _refreshController = RefreshController(
    initialRefresh: false,
  );

  @override
  void initState() {
    super.initState();
    ever(controller.showNoBidSheet, (bool show) {
      if (show && mounted) {
        HomeBottomSheets.showNoBidBottomSheet(context);
        controller.showNoBidSheet.value = false;
      }
    });
  }

  @override
  void dispose() {
    _refreshController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: AppColor.white,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(sizer.w(146.2)),
        child: Obx(
          () => AppBar(
            surfaceTintColor: AppColor.white,
            backgroundColor: AppColor.white,
            automaticallyImplyLeading: false,
            toolbarHeight: sizer.h(146.2),
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppBarHeader(
                  driverName:
                      profileController
                          .currentUserController
                          .userModel
                          .value
                          ?.fullName,
                  phoneNumber:
                      profileController
                          .currentUserController
                          .userModel
                          .value
                          ?.phoneNumber,
                  imageUrl:
                      profileController
                          .currentUserController
                          .userModel
                          .value
                          ?.profilePicture,
                  notificationTap: () {
                    // Close dashboard overlay before navigating
                    if (controller.isDashboardOpen.value) {
                      controller.removeDashboardOverlay();
                    }
                    context.pushNamed(RouteConstants.notificationList);
                  },
                ),
                SizedBox(height: sizer.h(10)), // 430 * 0.02
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: sizer.w(5)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InkWell(
                        onTap: () {
                          controller.toggleDashboardOverlay(
                            context,
                            bidCount: profileController.totalBids.value,
                            tripCount: profileController.totalTrips.value,
                          );
                        },
                        child: Row(
                          children: [
                            MyMontserratText(
                              text: L10n.tr.sd_myDashboard,
                              fontSize: sizer.w(15.91), // 430 * .037
                              color: AppColor.greenText,
                              textDecoration: TextDecoration.underline,
                              fontWeight: FontWeight.w500,
                            ),
                            Obx(
                              () => Icon(
                                controller.isDashboardOpen.value
                                    ? Icons.keyboard_arrow_up
                                    : Icons.keyboard_arrow_down,
                                color: AppColor.greenText,
                              ),
                            ),
                          ],
                        ),
                      ),
                      FlutterSwitch(
                        padding: 1.5,
                        width: sizer.w(45.6), // 430 * .12
                        height: sizer.w(25.1), // 430 * .07
                        toggleSize: sizer.w(25.8), // 430 * .06
                        value: controller.bidShowSwitch.value,
                        borderRadius: sizer.w(21.5), // 430 * .05
                        activeColor: AppColor.hightlightIcon,
                        inactiveColor: AppColor.textfieldColor,
                        toggleColor: AppColor.white,
                        onToggle: (value) {
                          controller.onToggleSwitch(
                            value,
                            refreshController: _refreshController,
                          );
                        },
                        showOnOff: false,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: Obx(() {
        //off toggle view
        if (!controller.hasDisplayedJobs.value) {
          return SingleChildScrollView(
                key: const ValueKey('offline_view'),
                child: Column(
                  children: [
                    SizedBox(height: sizer.h(140)),
                    NoBidsPlaceholder(sizer: sizer, isOffline: true),
                  ],
                ),
              )
              .animate()
              .fadeIn(duration: 300.ms)
              .slideY(begin: 0.1, duration: 300.ms, curve: Curves.easeOutCubic);
        }

        return Container(
              key: const ValueKey('jobs_view'),
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFFF5F7FD),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(sizer.w(25.8)),
                  topRight: Radius.circular(sizer.w(25.8)),
                ),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: sizer.w(15.05)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: sizer.w(20)),
                    MyMontserratText(
                      text: L10n.tr.sd_availableJobs,
                      fontSize: sizer.w(15.91), // 430 * .037
                      fontWeight: FontWeight.w600,
                      color: AppColor.textColor,
                    ),
                    SizedBox(height: sizer.w(15.05)), // 430 * .035
                    Expanded(
                      child:
                          controller.isLoading.value &&
                                  controller.activeBids.isEmpty
                              ? AppShimerEffect.buildJobCardShimmerList(context)
                              : SmartRefresher(
                                controller: _refreshController,
                                enablePullDown: false,
                                enablePullUp: true,
                                onLoading: () async {
                                  await controller.loadMoreBids(
                                    _refreshController,
                                  );
                                },
                                footer: ClassicFooter(
                                  noDataText: '',
                                  loadingIcon: SizedBox(
                                    width: sizer.w(25),
                                    height: sizer.h(25),
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: AppColor.greenText,
                                    ),
                                  ),
                                  idleIcon: Icon(
                                    Icons.arrow_upward,
                                    color: AppColor.greenText,
                                  ),
                                  failedIcon: Icon(
                                    Icons.error,
                                    color: AppColor.greenText,
                                  ),
                                  canLoadingIcon: Icon(
                                    Icons.autorenew,
                                    color: AppColor.greenText,
                                  ),
                                  // textStyle: TextStyle(color: AppColor.greenText),
                                ),
                                child:
                                    controller.activeBids.isEmpty
                                        ? ListView(
                                          physics:
                                              const AlwaysScrollableScrollPhysics(),
                                          children: [
                                            SizedBox(height: sizer.h(100)),
                                            NoBidsPlaceholder(
                                              sizer: sizer,
                                              isOffline: false,
                                            ),
                                          ],
                                        )
                                        : ListView.builder(
                                          itemCount:
                                              controller.activeBids.length,
                                          physics:
                                              const AlwaysScrollableScrollPhysics(),
                                          itemBuilder: (context, index) {
                                            final bid =
                                                controller.activeBids[index];

                                            return AvailableJobsCard(
                                                  tag: bid.tripuuid.toString(),
                                                  initialMinutes: 0,
                                                  initialSeconds: 0,
                                                  closedAt: bid.closedAt,
                                                  deliveryTitle:
                                                      L10n.tr.sd_deliveryDetail,
                                                  totalDistance:
                                                      bid.totalDistance
                                                          .toString(),
                                                  locations: [
                                                    DeliveryLocation(
                                                      title: L10n.tr.pickUp,
                                                      subTitle:
                                                          bid
                                                              .pickupLocation
                                                              ?.location ??
                                                          '',
                                                      iconPath: AppSvg.pickUp,
                                                    ),
                                                    ...bid.deliveryLocation!
                                                        .map(
                                                          (
                                                            e,
                                                          ) => DeliveryLocation(
                                                            title:
                                                                L10n.tr.dropOff,
                                                            subTitle:
                                                                e.location ??
                                                                '',
                                                            iconPath:
                                                                AppSvg.dropOff,
                                                          ),
                                                        ),
                                                  ],
                                                  bidAmount:
                                                      bid.bidAmount.toString(),
                                                  currency:
                                                      bid.currency.toString(),
                                                  dateofTrip:
                                                      TFormatter.formatTripDate(
                                                        bid.date,
                                                      ),
                                                  id: bid.tripId.toString(),
                                                  isWon: bid.isWon,
                                                )
                                                .animate()
                                                .fadeIn(
                                                  duration: 200.ms,
                                                  delay: (index % 5 * 10).ms,
                                                )
                                                .slideY(
                                                  begin: 0.15,
                                                  end: 0,
                                                  duration: 300.ms,
                                                  delay: (index % 5 * 80).ms,
                                                  curve: Curves.easeOutCubic,
                                                );
                                          },
                                        ),
                              ),
                    ),
                  ],
                ),
              ),
            )
            .animate()
            .fadeIn(duration: 300.ms)
            .slideY(begin: 0.1, duration: 300.ms, curve: Curves.easeOutCubic);
      }),
    );
  }
}

class NoBidsPlaceholder extends StatelessWidget {
  const NoBidsPlaceholder({
    super.key,
    required this.sizer,
    this.isOffline = false,
  });

  final AppSizer sizer;
  final bool isOffline;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: sizer.h(150)),
          SvgPicture.asset(AppSvg.noVehicle),
          SizedBox(height: sizer.h(18.64)), // 932 * .02
          MyMontserratText(
            text: isOffline ? L10n.tr.sd_offline : L10n.tr.sd_noBidYet,
            color: AppColor.textGrey,
            fontSize: sizer.w(11.61), // 430 * .027
            fontWeight: FontWeight.w500,
          ),
        ],
      ),
    );
  }
}
