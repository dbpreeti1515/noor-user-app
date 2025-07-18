import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/features/book_your_delivery/delivery_dashboard/controllers/review_booking_controller.dart';
import 'package:seer_app/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/customeTextField.dart';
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

                  // Vehicle Info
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
                          text: "Delivery Details",
                          color: AppColor.textBlackColor,
                          fontSize: width * 0.04,
                          fontWeight: FontWeight.w600,
                        ),
                        SizedBox(height: height * 0.02),

                        // Pick Up Section
                        Obx(
                          () => GestureDetector(
                            onTap: () {
                              controller.isPickupExpanded.toggle();
                            },
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    SvgPicture.asset(
                                      AppSvg.pickupIcon,
                                      height: height * 0.04,
                                      width: width * 0.04,
                                    ),
                                    SizedBox(width: width * 0.03),
                                    Expanded(
                                      child: MyMontserratText(
                                        text:
                                            "Pick Up\n2972 Westheimer Rd. Santa Ana, Illinois 85486",
                                        fontSize: width * 0.032,
                                        fontWeight: FontWeight.w500,
                                        color: AppColor.textGreyColor,
                                      ),
                                    ),
                                    Icon(
                                      controller.isPickupExpanded.value
                                          ? Icons.keyboard_arrow_up
                                          : Icons.keyboard_arrow_down,
                                    ),
                                  ],
                                ),
                                if (controller.isPickupExpanded.value) ...[
                                  SizedBox(height: height * 0.015),
                                  LabelValueRow(
                                    label1: "Sender Name",
                                    value1: "Abdullah Noor",
                                    label2: "Phone Number",
                                    value2: "123 123 1234",
                                    verticalpadding: height * 0.01,
                                    horizontalPadding: width * 0.09,
                                  ),
                                  SizedBox(height: height * 0.015),
                                  LabelValueRow(
                                    label1: "Pickup Date",
                                    value1: "20/07/2025",
                                    label2: "Pickup Time",
                                    value2: "03:00 PM",
                                    verticalpadding: height * 0.01,
                                    horizontalPadding: width * 0.09,
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: height * 0.02),

                        //--drop off
                        Obx(
                          () => GestureDetector(
                            onTap: () {
                              controller.isDropOffExpanded.toggle();
                            },
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    SvgPicture.asset(
                                      AppSvg.dropIcon,
                                      height: height * 0.04,
                                      width: width * 0.04,
                                    ),
                                    SizedBox(width: width * 0.03),
                                    Expanded(
                                      child: MyMontserratText(
                                        text:
                                            "Pick Up\n2972 Westheimer Rd. Santa Ana, Illinois 85486",
                                        fontSize: width * 0.032,
                                        fontWeight: FontWeight.w500,
                                        color: AppColor.textGreyColor,
                                      ),
                                    ),
                                    Icon(
                                      controller.isDropOffExpanded.value
                                          ? Icons.keyboard_arrow_up
                                          : Icons.keyboard_arrow_down,
                                    ),
                                  ],
                                ),
                                if (controller.isDropOffExpanded.value) ...[
                                  SizedBox(height: height * 0.015),
                                  LabelValueRow(
                                    label1: "Sender Name",
                                    value1: "Abdullah Noor",
                                    label2: "Phone Number",
                                    value2: "123 123 1234",
                                    verticalpadding: height * 0.01,
                                    horizontalPadding: width * 0.09,
                                  ),
                                  SizedBox(height: height * 0.015),
                                  LabelValueRow(
                                    label1: "Drop Off Date",
                                    value1: "20/07/2025",
                                    label2: "Drop Off Time",
                                    value2: "03:00 PM",
                                    verticalpadding: height * 0.01,
                                    horizontalPadding: width * 0.09,
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: height * 0.02),
                  MyMontserratText(
                    text: "Delivery Product Description",
                    color: AppColor.textBlackColor,
                    fontSize: width * 0.03,
                    fontWeight: FontWeight.w600,
                  ),
                  // SizedBox(height: height * 0.01),
                  CustomTextField(
                    hintText: "Enter your product description",
                    maxLines: 4,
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
            horizontal: 16.0,
            // vertical: height * 0.03,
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
    final width = MediaQuery.of(context).size.width;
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
