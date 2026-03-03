import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/book_your_delivery/bidding_section/controller/bidding_screen_controller.dart';
import 'package:seer_app/features/book_your_delivery/bidding_section/views/widgets/bid_timer.dart';
import 'package:seer_app/features/book_your_delivery/bidding_section/views/widgets/driver_bids_tile.dart';
import 'package:seer_app/features/book_your_delivery/bidding_section/views/widgets/driver_detail_bottomsheet.dart';
import 'package:seer_app/features/book_your_delivery/delivery_dashboard/controllers/delivery_dashboard_controller.dart';
import 'package:seer_app/features/common/common_models/delivery_data_model.dart';
import 'package:seer_app/utils/components/alert%20dialoge/custom_alert_dialoge.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/common_component/delivery_detail_card.dart';
import 'package:seer_app/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

class BiddingScreen extends StatelessWidget {
  const BiddingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    final controller = Get.put(BiddingController());
    final deliveryController = Get.find<DeliveryDashboardController>();
    // final mainIndex = deliveryController.selectedSubVehicleIndex.value;
    return Scaffold(
      appBar: SimpleAppbar(
        title: L10n.tr.bidding,
        trailingWidget: Padding(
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
                onTap: () {
                  log("1111111211111111${controller.cancelController.text}");
                  controller.cancelController.clear();
                  context.pop();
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
        ),
      ),
      body: Center(
        child: Obx(() {
          if (deliveryController.savedTripId.value.isNotEmpty) {
            return SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.all(sizer.w(17)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    BidTimerWidget(
                      amount: 100,
                      minutes: 20.obs,
                      seconds: 59.obs,
                    ),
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
                          // SelectedVehicleContainer(
                          //   deliveryController: deliveryController,
                          //   mainIndex: mainIndex,
                          //   isBidding: true,
                          // ),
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
                            text: 'Date: 15-05-2025  Time : 05:00pm',
                            fontSize: sizer.w(12),
                            color: AppColor.sheltenGrey,
                            fontWeight: FontWeight.w500,
                          ),

                          SizedBox(height: sizer.h(24)),

                          DeliveryDetailCard(
                            items: [
                              DeliveryDetailItemData(
                                title: "Pick Up",
                                address:
                                    "2972 Westheimer Rd. Santa Ana, Illinois 85486",
                                iconPath: AppSvg.pickUp,
                                isPickUp: true,
                                senderName: "Abdullah Noor",
                                phoneNumber: "123 123 1234",
                                pickupDate: "20/07/2025",
                                pickupTime: "03:00 PM",
                                initiallyExpanded: false,
                              ),
                              DeliveryDetailItemData(
                                title: "Drop Off",
                                address:
                                    "1901 Thornridge Cir. Shiloh, Hawaii 81063",
                                iconPath: AppSvg.dropOff,
                                isPickUp: false,
                                receiverName: "Prashant Kushwaha",
                                receiverNumber: "999 399 9257",
                                orderType: "Liquid Product",
                                approximateWeight: "40 Kg",
                                dimensions: "30 X 20 X 10 cm",
                                description:
                                    "A stylish and comfortable sofa set featuring high-quality velvet fabric and dense foam cushions.",
                                initiallyExpanded: false,
                              ),
                              DeliveryDetailItemData(
                                title: "Drop Off",
                                address:
                                    "1901 Thornridge Cir. Shiloh, Hawaii 81063",
                                iconPath: AppSvg.dropOff,
                                isPickUp: false,
                                receiverName: "Prashant Kushwaha",
                                receiverNumber: "999 399 9257",
                                orderType: "Liquid Product",
                                approximateWeight: "40 Kg",
                                dimensions: "30 X 20 X 10 cm",
                                description:
                                    "A stylish and comfortable sofa set featuring high-quality velvet fabric and dense foam cushions.",
                                initiallyExpanded: false,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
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
                              ListView.builder(
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                itemCount: 5,
                                itemBuilder: (context, index) {
                                  return DriverBidsTile(
                                    imageUrl:
                                        'https://static.vecteezy.com/system/resources/thumbnails/037/098/807/small/ai-generated-a-happy-smiling-professional-man-light-blurry-office-background-closeup-view-photo.jpg',
                                    name: 'Esther Howard',
                                    rate: "110﷼",
                                    rating: '4.8',
                                    onTap: () {
                                      showDriverDetailBottomSheet(context);
                                    },
                                  );
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          } else {
            return Column(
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
            );
          }
        }),
      ),
    );
  }
}
