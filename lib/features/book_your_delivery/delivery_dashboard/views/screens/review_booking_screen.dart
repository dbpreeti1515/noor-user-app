import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/book_your_delivery/bidding_section/views/widgets/delievery_card.dart';
import 'package:seer_app/features/book_your_delivery/delivery_dashboard/controllers/review_booking_controller.dart';
import 'package:seer_app/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/custom_text_field.dart';
import 'package:seer_app/utils/components/widgets/Delivery_data_foramtter.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

class HomeReviewBookingScreen extends StatelessWidget {
  const HomeReviewBookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    final controller = Get.put(ReviewBookingController());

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
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(
                        width: 1,
                        color: AppColor.textfieldColor.withAlpha(60),
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: EdgeInsets.symmetric(
                      vertical: sizer.h(9),
                      horizontal: sizer.w(17),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SvgPicture.asset(
                              AppSvg.truck,
                              width: sizer.w(77),
                              height: sizer.h(32),
                            ),
                            SizedBox(height: sizer.h(19)),
                            MyMontserratText(
                              text: L10n.tr.tankerTruck,
                              color: AppColor.textGreyColor,
                              fontSize: sizer.w(13),
                              fontWeight: FontWeight.w600,
                            ),
                          ],
                        ),
                        MyMontserratText(
                          text: L10n.tr.truckSpecs,
                          fontSize: sizer.w(13),
                          color: AppColor.textGreyColor,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: sizer.h(19)),
                  // Delivery Details
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(sizer.w(17)),
                    decoration: BoxDecoration(
                      border: Border.all(
                        width: 1,
                        color: AppColor.textfieldColor.withAlpha(60),
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        MyMontserratText(
                          text: L10n.tr.deliveryDetails,
                          fontSize: sizer.w(14),
                          color: AppColor.black,
                          fontWeight: FontWeight.w600,
                        ),
                        SizedBox(height: sizer.h(5)),

                        /// Pick Up Section
                        GestureDetector(
                          onTap: controller.togglePickup,
                          child: Obx(
                            () => SectionHeader(
                              title: L10n.tr.pickUp,
                              iconPath: AppSvg.pickUp,
                              subTitle:
                                  '2972 Westheimer Rd. Santa Ana, Illinois 85486',
                              isExpanded: controller.showPickupDetails.value,
                            ),
                          ),
                        ),
                        Obx(() {
                          if (!controller.showPickupDetails.value) {
                            return const SizedBox.shrink();
                          }
                          return Align(
                            alignment: Alignment.center,
                            child: SizedBox(
                              width: sizer.w(267),
                              child: DeliveryDataForamtter(
                                nameTitle: L10n.tr.senderName,
                                name: 'Abdulla Noor',
                                dateTitle: L10n.tr.pickUpDate,
                                date: '25/08/2025',
                                phoneTitle: 'Phone Number',
                                phoneNumber: '123 123 1234',
                                timeTitle: L10n.tr.pickUpTime,
                                time: '10:00pm',
                              ),
                            ),
                          );
                        }),

                        /// Drop Off Section
                        GestureDetector(
                          onTap: controller.toggleDropoff,
                          child: Obx(
                            () => SectionHeader(
                              title: L10n.tr.dropOff,
                              iconPath: AppSvg.dropOff,
                              subTitle:
                                  '2972 Westheimer Rd. Santa Ana, Illinois 85486',
                              isExpanded: controller.showDropoffDetails.value,
                            ),
                          ),
                        ),
                        Obx(() {
                          if (!controller.showDropoffDetails.value) {
                            return const SizedBox.shrink();
                          }
                          return Align(
                            alignment: Alignment.center,
                            child: SizedBox(
                              width: sizer.w(267),
                              child: DeliveryDataForamtter(
                                nameTitle: L10n.tr.receiverName,
                                name: 'Prashant Kushwaha',
                                dateTitle: L10n.tr.dropOffDate,
                                date: '26/08/2025',
                                phoneTitle: 'Phone Number',
                                phoneNumber: '123 123 1234',
                                timeTitle: L10n.tr.dropOffTime,
                                time: '10:00pm',
                              ),
                            ),
                          );
                        }),
                      ],
                    ),
                  ),
                  SizedBox(height: sizer.h(19)),
                  MyMontserratText(
                    text: L10n.tr.deliveryProductDescription,
                    color: AppColor.textBlackColor,
                    fontSize: sizer.w(14),
                    fontWeight: FontWeight.w600,
                  ),
                  CustomTextField(
                    hintText: L10n.tr.productDescriptionHint,
                    maxLines: 4,
                    hintSize: sizer.w(14),
                    keyboardType: TextInputType.multiline,
                    isNotesField: true,
                    fillColor: Colors.white,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: sizer.w(21),
            vertical: sizer.w(21),
          ),
          child: ReusableButton2(
            onTap: () {},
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
