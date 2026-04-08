import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/single_driver/home_section/controllers/bid_timer_controller.dart';
import 'package:seer_app/features/single_driver/home_section/controllers/home_controller.dart';
import 'package:seer_app/features/common_driver_sections/common_controllers/common_booking_detail_controller.dart';
import 'package:seer_app/features/single_driver/home_section/views/widgets/bid_timer.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/features/single_driver/home_section/views/widgets/bid_action_section.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class AvailableJobsCard extends StatelessWidget {
  final HomeController homeController = Get.find<HomeController>();
  final CommonBookingDetailController bookingDetailController =
      Get.find<CommonBookingDetailController>();

  final String deliveryTitle;
  final String totalDistance;
  final List<DeliveryLocation> locations;
  final int initialMinutes;
  final int initialSeconds;
  final Widget? timerWidget;
  final String tag;
  final String bidAmount;
  final String currency;
  final String dateofTrip;
  final DateTime? closedAt;
  final String id;
  final bool isWon;

  AvailableJobsCard({
    super.key,
    required this.deliveryTitle,
    required this.totalDistance,
    required this.locations,
    this.timerWidget,
    required this.initialMinutes,
    required this.initialSeconds,
    required this.tag,
    required this.bidAmount,
    required this.currency,
    required this.dateofTrip,
    this.closedAt,
    required this.id,
    this.isWon = false,
  });

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    Get.put(
      BidTimerController(
        initialMinutes: initialMinutes,
        initialSeconds: initialSeconds,
        closedAt: closedAt,
      ),
      tag: tag,
    );

    return Card(
          elevation: .3,
          color: isWon ? const Color(0xFFFEF9EB) : AppColor.white,
          child: Stack(
            alignment: Alignment.center,
            children: [
              if (isWon)
                Center(
                  child: SvgPicture.asset(AppSvg.wonABid, fit: BoxFit.contain),
                ),
              Padding(
                padding: EdgeInsets.all(sizer.w(21.5)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Top Row: Timer and Bid Amount
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (isWon)
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: sizer.w(20),
                              vertical: sizer.w(15),
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFE9C441),
                              borderRadius: BorderRadius.circular(sizer.w(10)),
                            ),
                            child: MyMontserratText(
                              text: L10n.tr.sd_youWon,
                              color: AppColor.white,
                              fontSize: sizer.w(18),
                              fontWeight: FontWeight.w700,
                            ),
                          )
                        else
                          timerWidget ?? BidTimerWidget(tag: tag),

                        SizedBox(width: 10),

                        /// 👇 IMPORTANT FIX
                        Expanded(
                          child: Align(
                            alignment: Alignment.centerRight,
                            child: BidAmountWidget(
                              amount: "$bidAmount $currency",
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: sizer.w(12.9)),

                    // Delivery Details
                    DeliveryDetails(
                      title: deliveryTitle,
                      totalDistance: totalDistance,
                      locations: locations,
                      dateofTrip: dateofTrip,
                    ),

                    // Bottom Section
                    isWon
                        ? ReusableButton(
                          onTap: () {
                            bookingDetailController.getBookingDetail(
                              id,
                              context,
                            );
                          },
                          text: L10n.tr.sd_startJob,
                          backgroundColor: AppColor.greenText,
                          textColor: AppColor.white,
                          borderRadius: sizer.w(8.6),
                        )
                        : BidActionSection(
                          tag: tag,
                          tripId: id,
                          text: currency,
                        ),
                    SizedBox(height: sizer.w(12.9)),

                    // Footer: Distance and View Full Details
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        MyMontserratText(
                          text: '${L10n.tr.sd_totalDistance}: $totalDistance',
                          color: AppColor.textGrey,
                          fontSize: sizer.w(15.05),
                          fontWeight: FontWeight.w500,
                        ),
                        isWon
                            ? SizedBox.shrink()
                            : InkWell(
                              onTap: () async {
                                // await homeController.getActiveBidsDetails(id);
                                if (context.mounted) {
                                  context.pushNamed(
                                    RouteConstants.fullDetailScreen,
                                    extra: id,
                                  );
                                }
                              },
                              child: Row(
                                children: [
                                  MyMontserratText(
                                    text: L10n.tr.sd_viewFullDetails,
                                    color: AppColor.containerColor,
                                    fontSize: sizer.w(12.9),
                                    fontWeight: FontWeight.w600,
                                    textDecoration: TextDecoration.underline,
                                  ),
                                  SizedBox(width: sizer.w(4)),
                                  Icon(
                                    Icons.arrow_forward,
                                    size: sizer.w(14),
                                    color: AppColor.containerColor,
                                  ),
                                ],
                              ),
                            ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        )
        .animate()
        .fadeIn(duration: 220.ms, curve: Curves.easeOutCubic)
        .scale(
          begin: const Offset(0.98, 0.98),
          end: const Offset(1, 1),
          duration: 220.ms,
          curve: Curves.easeOutCubic,
        )
        .slideX(
          begin: 0.04,
          end: 0,
          duration: 220.ms,
          curve: Curves.easeOutCubic,
        );
  }
}

class BidAmountWidget extends StatelessWidget {
  final String amount;
  const BidAmountWidget({super.key, required this.amount});

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: sizer.w(12.9),
        vertical: sizer.w(6.45),
      ),
      decoration: BoxDecoration(
        color: AppColor.greenText.withAlpha((0.1 * 255).round()),
        borderRadius: BorderRadius.circular(sizer.w(8.6)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          MyMontserratText(
            text: L10n.tr.bidAmount,
            color: AppColor.greenText,
            fontSize: sizer.w(12.9),
            fontWeight: FontWeight.w600,
          ),
          MyMontserratText(
            text: amount,
            color: AppColor.greenText,
            fontSize: sizer.w(20),
            fontWeight: FontWeight.w700,
            maxLines: 3,
          ),
        ],
      ),
    );
  }
}

class DeliveryDetails extends StatelessWidget {
  final String title;
  final List<DeliveryLocation> locations;
  final String totalDistance;
  final String dateofTrip;

  const DeliveryDetails({
    super.key,
    required this.title,
    required this.locations,
    required this.totalDistance,
    required this.dateofTrip,
  });

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MyMontserratText(
          text: title,
          color: AppColor.shelterBlack,
          fontSize: sizer.w(13.76),
          fontWeight: FontWeight.w600,
        ),
        MyMontserratText(
          text: dateofTrip,
          color: AppColor.dateGrey,
          fontSize: sizer.w(13),
          fontWeight: FontWeight.w600,
        ),
        SizedBox(height: sizer.w(8.6)),

        ...locations.map(
          (loc) => Padding(
            padding: EdgeInsets.only(bottom: sizer.w(8.6)),
            child: SectionHeader(
              title: loc.title,
              subTitle: loc.subTitle,
              iconPath: loc.iconPath,
            ),
          ),
        ),
      ],
    );
  }
}

class DeliveryLocation {
  final String title;
  final String subTitle;
  final String iconPath;

  DeliveryLocation({
    required this.title,
    required this.subTitle,
    required this.iconPath,
  });
}

class SectionHeader extends StatelessWidget {
  final String title;
  final String? subTitle;
  final String iconPath;

  const SectionHeader({
    super.key,
    required this.title,
    required this.iconPath,
    this.subTitle,
  });

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);

    return Padding(
      padding: EdgeInsets.symmetric(vertical: sizer.w(8.6)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(iconPath, width: sizer.w(38.7)),
          SizedBox(width: sizer.w(8.6)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    MyMontserratText(
                      text: title,
                      fontSize: sizer.w(13.76),
                      fontWeight: FontWeight.w600,
                      color: AppColor.textColor,
                    ),
                  ],
                ),
                if (subTitle != null && subTitle!.isNotEmpty) ...[
                  MyMontserratText(
                    text: subTitle!,
                    color: AppColor.borderColor,
                    fontWeight: FontWeight.w500,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    fontSize: sizer.w(11.61),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
