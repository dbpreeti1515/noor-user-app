import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/book_your_delivery/bidding_section/controller/bidding_screen_controller.dart';
import 'package:seer_app/features/common/common_models/delivery_data_model.dart';
import 'package:seer_app/utils/components/common_component/delivery_detail_card.dart';
import 'package:seer_app/features/book_your_delivery/delivery_dashboard/controllers/delivery_dashboard_controller.dart';
import 'package:seer_app/features/book_your_delivery/delivery_dashboard/views/widgets/vehicle_container.dart';
import 'package:seer_app/features/bottom_bar/controller/bottom_bar_controller.dart';
import 'package:seer_app/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/custom_text_field.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

class HomeReviewBookingScreen extends StatelessWidget {
  const HomeReviewBookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    final deliveryController = Get.find<DeliveryDashboardController>();
    final mainIndex = deliveryController.selectedSubVehicleIndex.value;
    final biddingController = Get.put(BiddingController());
    final bottomBarController = Get.find<BottomBarController>();
    return Scaffold(
      backgroundColor: AppColor.bgColor,
      appBar: SimpleAppbar(
        title: L10n.tr.reviewBooking,
        leadingWidth: sizer.w(21),
        leadingIcon: SvgPicture.asset(AppSvg.backIcon, height: sizer.w(24)),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: sizer.w(21)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: sizer.h(19)),
                  SelectedVehicleContainer(
                    deliveryController: deliveryController,
                    mainIndex: mainIndex,
                  ),
                  SizedBox(height: sizer.h(19)),
                  // Delivery Details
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
                    child: DeliveryDetailCard(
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
                          address: "1901 Thornridge Cir. Shiloh, Hawaii 81063",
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
                          address: "1901 Thornridge Cir. Shiloh, Hawaii 81063",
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
                  ),

                  SizedBox(height: sizer.h(19)),
                  MyMontserratText(
                    text: L10n.tr.addBidAmount,
                    color: AppColor.textBlackColor,
                    fontSize: sizer.w(14),
                    fontWeight: FontWeight.w600,
                  ),
                  CustomTextField(
                    hintText: L10n.tr.enterBidAmmount,
                    hintSize: sizer.w(14),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: sizer.w(21),
          vertical: sizer.w(21),
        ),
        child: SafeArea(
          child: ReusableButton2(
            onTap: () {
              biddingController.isBiddingAvailable.value = true;
              bottomBarController.changeIndex(3);
              biddingController.startTimer(context);
              context.pop();
            },
            height: sizer.h(47),
            width: sizer.w(430),
            text: L10n.tr.createBid,
            isEnable: true,
            textColor: AppColor.bgColor,
            borderRadius: 10,
          ),
        ),
      ),
    );
  }
}

class LabelValueRow extends StatelessWidget {
  final String label1;
  final String value1;
  final String label2;
  final String value2;
  final double fontSize;
  final double horizontalPadding;
  final double verticalpadding;

  const LabelValueRow({
    super.key,
    required this.label1,
    required this.value1,
    required this.label2,
    required this.value2,
    this.fontSize = 14.0,
    this.horizontalPadding = 20.0,
    this.verticalpadding = 20.0,
  });

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    final effectiveFontSize = fontSize == 14.0 ? sizer.w(14) : fontSize;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPadding,
        vertical: verticalpadding,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MyMontserratText(
                  text: label1,
                  fontSize: effectiveFontSize,
                  fontWeight: FontWeight.w500,
                  color: AppColor.black,
                ),
                MyMontserratText(
                  text: value1,
                  fontSize: effectiveFontSize,
                  fontWeight: FontWeight.w500,
                  color: AppColor.textGreyColor,
                ),
              ],
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MyMontserratText(
                  text: label2,
                  fontSize: effectiveFontSize,
                  fontWeight: FontWeight.w500,
                  color: AppColor.black,
                ),
                MyMontserratText(
                  text: value2,
                  fontSize: effectiveFontSize,
                  fontWeight: FontWeight.w400,
                  color: AppColor.textGreyColor,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
