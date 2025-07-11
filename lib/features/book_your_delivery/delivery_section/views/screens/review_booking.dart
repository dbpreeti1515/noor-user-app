import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/features/book_your_delivery/delivery_section/controller/review_booking_screen_controller.dart';
import 'package:seer_app/features/book_your_delivery/delivery_section/views/widgets/feedback_bottomsheet.dart';
import 'package:seer_app/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/container/status_container.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';

import 'package:seer_app/utils/constants/app_svg.dart';

class ReviewBookingScreen extends StatelessWidget {
  const ReviewBookingScreen({super.key});
  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.of(context).size;

    var controller = ReviewBookingScreenController(
      pickupValue: 0, // 1 for pickup and 0 for loading
      dropOffValue: 0, // 1 for drop off and 0 for pending
    );

    return Scaffold(
      appBar: SimpleAppbar(
        title: 'Review Booking',
        leadingWidth: mq.width * .05,
        leadingIcon: SvgPicture.asset(AppSvg.backIcon, height: mq.width * .055),
        onTap: () {
          context.pop();
        },
      ),
      body: Column(
        children: [
          SizedBox(
            height: mq.height * 0.618,
            child: Card(
              elevation: mq.width * .0001,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: mq.width * .08,
                  vertical: mq.width * .05,
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: mq.width * 0.14,
                          height: mq.width * 0.14,
                          child: Stack(
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                ),
                                clipBehavior: Clip.antiAlias,
                                child: Image.network(
                                  'https://static.vecteezy.com/system/resources/thumbnails/037/098/807/small/ai-generated-a-happy-smiling-professional-man-light-blurry-office-background-closeup-view-photo.jpg',
                                  fit: BoxFit.cover,
                                  height: mq.width * 0.14,
                                ),
                              ),
                              Obx(() {
                                return controller.shouldShowFeedbackButton()
                                    ? const SizedBox.shrink()
                                    : Positioned(
                                      bottom: mq.width * .001,
                                      right: mq.width * .001,
                                      child: Container(
                                        height: mq.height * .03,
                                        width: mq.width * .15,
                                        decoration: BoxDecoration(
                                          color: AppColor.bgColor,
                                          borderRadius: BorderRadius.circular(
                                            15,
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            MyMontserratText(
                                              text: '4.8',
                                              fontSize: mq.width * .028,
                                              color: AppColor.textGreyColor3,
                                              fontWeight: FontWeight.w600,
                                            ),
                                            // Text("4.8", style: TextStyle(fontSize: 14)),
                                            Icon(
                                              Icons.star,
                                              color: AppColor.texthighlight,
                                              size: mq.width * .05,
                                            ),
                                          ],
                                        ),
                                      ),
                                    );
                              }),
                            ],
                          ),
                        ),
                        SizedBox(width: mq.width * .03),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            MyMontserratText(
                              text: "Esther Howard",
                              color: AppColor.black,
                              fontWeight: FontWeight.w500,
                              fontSize: mq.width * .04,
                            ),
                          ],
                        ),
                        Spacer(),
                        SvgPicture.asset(
                          AppSvg.chatFrame,
                          width: mq.width * .103,
                        ),
                      ],
                    ),
                    SizedBox(height: mq.height * 0.01),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        MyMontserratText(
                          text: "Finalize Amount :",
                          color: AppColor.primaryBlack,
                          fontWeight: FontWeight.w500,
                          fontSize: mq.width * .033,
                        ),
                        MyMontserratText(
                          text: "110﷼",
                          color: AppColor.greenText,
                          fontSize: mq.width * .052,
                        ),
                      ],
                    ),
                    SizedBox(height: mq.height * .01),

                    // Delivery Details
                    Align(
                      alignment: Alignment.centerLeft,
                      child: MyMontserratText(
                        text: "Delivery Details",
                        color: AppColor.textColor,
                        fontWeight: FontWeight.w600,
                        fontSize: mq.width * .033,
                      ),
                    ),
                    SizedBox(height: mq.height * .02),

                    // Pickup Info
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SvgPicture.asset(AppSvg.pickUp, width: mq.width * .11),
                        SizedBox(width: mq.width * .025),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  MyMontserratText(
                                    text: 'Pick-Up',
                                    fontSize: mq.width * .033,
                                    fontWeight: FontWeight.w700,
                                    color: AppColor.textColor,
                                  ),
                                  Obx(
                                    () => StatusContainer(
                                      containerColor: controller.getStatusColor(
                                        controller.pickUpStatus.value,
                                      ),
                                      textColor: controller.getStatusTextColor(
                                        controller.pickUpStatus.value,
                                      ),
                                      title: controller.getPickUpStatusText(),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: mq.width * .015),
                              MyMontserratText(
                                text:
                                    '2972 Westheimer Rd. Santa Ana, Illinois 85486',
                                color: AppColor.borderColor,
                                fontWeight: FontWeight.w500,
                                maxLines: 1,
                                fontSize: mq.width * .027,
                              ),
                              SizedBox(height: mq.height * .005),
                              SizedBox(
                                width: mq.width * .62,
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        MyMontserratText(
                                          text: "Sender Name",
                                          color: AppColor.textColor,
                                          fontWeight: FontWeight.w500,
                                          fontSize: mq.width * .033,
                                        ),
                                        MyMontserratText(
                                          text: "Abdullah Noor",
                                          color: AppColor.textGrey,
                                          fontWeight: FontWeight.normal,
                                          fontSize: mq.width * .027,
                                        ),
                                        SizedBox(height: mq.height * .015),
                                        MyMontserratText(
                                          text: "Pick-Up Date",
                                          color: AppColor.textColor,
                                          fontWeight: FontWeight.w500,
                                          fontSize: mq.width * .033,
                                        ),
                                        MyMontserratText(
                                          text: "22/07/2025",
                                          color: AppColor.textGrey,
                                          fontWeight: FontWeight.normal,
                                          fontSize: mq.width * .027,
                                        ),
                                      ],
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        MyMontserratText(
                                          text: "Phone Number",
                                          color: AppColor.textColor,
                                          fontWeight: FontWeight.w500,
                                          fontSize: mq.width * .033,
                                        ),
                                        MyMontserratText(
                                          text: "123 123 1235",
                                          color: AppColor.textGrey,
                                          fontWeight: FontWeight.normal,
                                          fontSize: mq.width * .027,
                                        ),
                                        SizedBox(height: mq.height * .015),
                                        MyMontserratText(
                                          text: "Pick-Up Time",
                                          color: AppColor.textColor,
                                          fontWeight: FontWeight.w500,
                                          fontSize: mq.width * .033,
                                        ),
                                        MyMontserratText(
                                          text: "03:00 PM",
                                          color: AppColor.textGrey,
                                          fontWeight: FontWeight.normal,
                                          fontSize: mq.width * .027,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: mq.height * .02),

                    // Drop-Off Info
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SvgPicture.asset(AppSvg.dropOff, width: mq.width * .11),
                        SizedBox(width: mq.width * .025),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  MyMontserratText(
                                    text: 'Drop-Off',
                                    fontSize: mq.width * .033,
                                    fontWeight: FontWeight.w700,
                                    color: AppColor.textColor,
                                  ),
                                  Obx(
                                    () => StatusContainer(
                                      containerColor: controller.getStatusColor(
                                        controller.dropOffStatus.value,
                                      ),
                                      textColor: controller.getStatusTextColor(
                                        controller.dropOffStatus.value,
                                      ),
                                      title: controller.getDropOffStatusText(),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: mq.width * .015),
                              MyMontserratText(
                                text:
                                    '1901 Thornridge Cir. Shiloh, Hawaii 81063',
                                color: AppColor.borderColor,
                                fontWeight: FontWeight.w500,
                                maxLines: 1,
                                fontSize: mq.width * .027,
                              ),
                              SizedBox(height: mq.height * .005),
                              SizedBox(
                                width: mq.width * .62,
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        MyMontserratText(
                                          text: "Receiver Name",
                                          color: AppColor.textColor,
                                          fontWeight: FontWeight.w500,
                                          fontSize: mq.width * .033,
                                        ),
                                        MyMontserratText(
                                          text: "Archit Batham",
                                          color: AppColor.textGrey,
                                          fontWeight: FontWeight.normal,
                                          fontSize: mq.width * .027,
                                        ),
                                        SizedBox(height: mq.height * .015),
                                        MyMontserratText(
                                          text: "Pick-Up Date",
                                          color: AppColor.textColor,
                                          fontWeight: FontWeight.w500,
                                          fontSize: mq.width * .032,
                                        ),
                                        MyMontserratText(
                                          text: "24/07/2025",
                                          color: AppColor.textGrey,
                                          fontWeight: FontWeight.normal,
                                          fontSize: mq.width * .027,
                                        ),
                                      ],
                                    ),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        MyMontserratText(
                                          text: "Receiver Number",
                                          color: AppColor.textColor,
                                          fontWeight: FontWeight.w500,
                                          fontSize: mq.width * .032,
                                        ),
                                        MyMontserratText(
                                          text: "999 777 8414",
                                          color: AppColor.textGrey,
                                          fontWeight: FontWeight.normal,
                                          fontSize: mq.width * .027,
                                        ),
                                        SizedBox(height: mq.height * .015),
                                        MyMontserratText(
                                          text: "Pick-Up Time",
                                          color: AppColor.textColor,
                                          fontWeight: FontWeight.w500,
                                          fontSize: mq.width * .033,
                                        ),
                                        MyMontserratText(
                                          text: "04:00 PM",
                                          color: AppColor.textGrey,
                                          fontWeight: FontWeight.normal,
                                          fontSize: mq.width * .027,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: mq.height * .020),

                    // Product Description
                    Align(
                      alignment: Alignment.centerLeft,
                      child: MyMontserratText(
                        text: "Delivery Product Description",
                        color: AppColor.textColor,
                        fontSize: mq.width * .032,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(height: mq.width * .01),
                    MyMontserratText(
                      text:
                          "A stylish and comfortable sofa set featuring high-quality velvet fabric and dense foam cushions.",
                      fontSize: mq.width * .032,
                      color: AppColor.textGrey,
                      fontWeight: FontWeight.normal,
                    ),
                  ],
                ),
              ),
            ),
          ),

          SizedBox(height: mq.width * .05),
          Obx(() {
            return controller.shouldShowFeedbackButton()
                ? InkWell(
                  onTap: () {
                    showFeedbackBottomSheet(context);
                  },
                  child: MyMontserratText(
                    text: "Give Feedback",
                    fontSize: mq.width * .037,
                    color: AppColor.greenText,
                    fontWeight: FontWeight.bold,
                    textDecoration: TextDecoration.underline,
                  ),
                )
                : SizedBox.shrink();
          }),
          Spacer(),
          Padding(
            padding: EdgeInsets.all(mq.width * .05),
            child: ReusableButton2(
              onTap: () {},
              height: mq.height * .06,
              width: mq.width * 1,
              text: 'Pay 110 ﷼',
              isEnable: controller.shouldShowFeedbackButton(),
              textColor: AppColor.bgColor,
              borderRadius: 10,
            ),
          ),
        ],
      ),
    );
  }
}

// onPressed: () {
//   context.pushNamed(
//     RouteConstants.reviewBooking,
//     extra: ReviewBookingArgs(
//       senderName: 'Abdullah Noor',
//       senderPhone: '123 123 1234',
//       pickupAddress: '2972 Westheimer Rd. Santa Ana, Illinois 85486',
//       pickupDate: '20/07/2025',
//       pickupTime: '03:00 PM',
//       dropOffName: 'Archit Batham',
//       dropOffPhone: '999 399 9257',
//       dropOffAddress: '1901 Thornridge Cir. Shiloh, Hawaii 81063',
//       dropOffDate: '22/07/2025',
//       dropOffTime: '04:00 PM',
//       statusPickup: 'Loading',
//       statusDrop: 'Pending',
//     ),
//   );
// }
