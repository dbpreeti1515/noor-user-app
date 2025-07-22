import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/features/book_your_delivery/bidding_section/views/widgets/delievery_card.dart';
import 'package:seer_app/features/book_your_delivery/delivery_dashboard/controllers/review_booking_controller.dart';
import 'package:seer_app/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/customeTextField.dart';
import 'package:seer_app/utils/components/widgets/Delivery_data_foramtter.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_strings.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

class HomeReviewBookingScreen extends StatelessWidget {
  const HomeReviewBookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    final controller = Get.put(ReviewBookingController());
    var mq = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: AppColor.bgColor,
      appBar: SimpleAppbar(
        title: AppStrings.reviewBooking,
        leadingWidth: width * .05,
        leadingIcon: SvgPicture.asset(AppSvg.backIcon, height: width * .055),
        onTap: () {
          context.pop();
        },
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.05),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: height * 0.02),
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(
                        width: 1,
                        color: AppColor.textfieldColor.withAlpha(60),
                      ),

                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: EdgeInsets.symmetric(
                      vertical: height * 0.01,
                      horizontal: width * 0.04,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SvgPicture.asset(
                              AppSvg.truck,
                              width: width * 0.18,
                              height: height * 0.034,
                            ),
                            SizedBox(height: height * 0.02),
                            MyMontserratText(
                              text: "Tanker Truck",
                              color: AppColor.textGreyColor,
                              fontSize: width * 0.03,
                              fontWeight: FontWeight.w600,
                            ),
                          ],
                        ),
                        MyMontserratText(
                          text: "Up to 5 tons, 15m³\n6m x 2.5m x 2m",
                          fontSize: width * 0.03,
                          color: AppColor.textGreyColor,
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: height * 0.02),

                  // Delivery Details
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(width * 0.04),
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
                          text: 'Delivery Details',
                          fontSize: mq.width * .032,
                          color: AppColor.black,
                          fontWeight: FontWeight.w600,
                        ),
                        SizedBox(height: mq.height * .005),

                        /// Pick Up Section
                        GestureDetector(
                          onTap: controller.togglePickup,
                          child: Obx(
                            () => SectionHeader(
                              title: "Pick Up",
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
                              width: mq.width * .62,
                              child: DeliveryDataForamtter(
                                nameTitle: 'Sender Name',
                                name: 'Abdulla Noor',
                                dateTitle: 'Pick-Up Date',
                                date: '25/08/2025',
                                phoneTitle: 'Phone Number',
                                phoneNumber: '123 123 1234',
                                timeTitle: "Pick-Up Time",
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
                              title: "Drop Off",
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
                              width: mq.width * .62,
                              child: DeliveryDataForamtter(
                                nameTitle: 'Receiver Name',
                                name: 'Prashant Kushwaha',
                                dateTitle: 'Drop-Off Date',
                                date: '26/08/2025',
                                phoneTitle: 'Phone Number',
                                phoneNumber: '123 123 1234',
                                timeTitle: "Drop-Off Time",
                                time: '10:00pm',
                              ),
                            ),
                          );
                        }),
                      ],
                    ),
                  ),
                  SizedBox(height: height * 0.02),
                  MyMontserratText(
                    text: "Delivery Product Description",
                    color: AppColor.textBlackColor,
                    fontSize: width * 0.032,
                    fontWeight: FontWeight.w600,
                  ),
                  CustomTextField(
                    hintText: " Product description",
                    maxLines: 4,
                    hintSize: width * 0.032,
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
            horizontal: mq.width * .05,
            vertical: mq.width * .05,
          ),
          child: ReusableButton2(
            onTap: () {},
            height: height * .05,
            width: width * 1,
            text: 'Create Bid',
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
                  fontSize: fontSize,
                  fontWeight: FontWeight.w500,
                  color: AppColor.black,
                ),
                MyMontserratText(
                  text: value1,
                  fontSize: fontSize,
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
                  fontSize: fontSize,
                  fontWeight: FontWeight.w500,
                  color: AppColor.black,
                ),
                MyMontserratText(
                  text: value2,
                  fontSize: fontSize,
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
