import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/book_your_delivery/delivery_section/controller/review_booking_screen_controller.dart';
import 'package:seer_app/features/book_your_delivery/delivery_section/views/widgets/feedback_bottomsheet.dart';
import 'package:seer_app/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/container/status_container.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/widgets/Delivery_data_foramtter.dart';
import 'package:seer_app/utils/components/widgets/profile_with_rating.dart';
import 'package:seer_app/utils/constants/app_colors.dart';

import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class ReviewBookingScreen extends StatelessWidget {
  const ReviewBookingScreen({super.key});
  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.of(context).size;

    var controller = ReviewBookingScreenController(
      pickupValue: 1, // 1 for pickup and 0 for loading
      dropOffValue: 1, // 1 for drop off and 0 for pending
    );

    return Scaffold(
      appBar: SimpleAppbar(
        title: L10n.tr.reviewBooking,
        leadingWidth: mq.width * .05,
        leadingIcon: SvgPicture.asset(AppSvg.backIcon, height: mq.width * .055),
      ),
      body: Column(
        children: [
          SizedBox(
            height: mq.height * 0.64,
            child: Card(
              elevation: mq.width * .0001,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: mq.width * .07,
                  vertical: mq.width * .05,
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: mq.width * 0.18,
                          height: mq.width * 0.18,
                          child: Stack(
                            children: [
                              Obx(() {
                                return controller.shouldShowFeedbackButton()
                                    ? Container(
                                      height: mq.width * 0.15,
                                      decoration: BoxDecoration(
                                        shape: BoxShape.circle,
                                      ),
                                      clipBehavior: Clip.antiAlias,
                                      child: Image.network(
                                        'https://static.vecteezy.com/system/resources/thumbnails/037/098/807/small/ai-generated-a-happy-smiling-professional-man-light-blurry-office-background-closeup-view-photo.jpg',
                                        fit: BoxFit.cover,
                                        height: mq.width * 0.15,
                                      ),
                                    )
                                    : ProfileWithRating(
                                      rating: '4.3',
                                      imageUrl:
                                          'https://static.vecteezy.com/system/resources/thumbnails/037/098/807/small/ai-generated-a-happy-smiling-professional-man-light-blurry-office-background-closeup-view-photo.jpg',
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
                        GestureDetector(
                          onTap: () {
                            context.pushNamed(RouteConstants.chatDetails);
                          },
                          child: SvgPicture.asset(
                            AppSvg.chatFrame,
                            width: mq.width * .103,
                          ),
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
                              SizedBox(height: mq.width * .01),
                              MyMontserratText(
                                text:
                                    '2972 Westheimer Rd. Santa Ana, Illinois 85486',
                                color: AppColor.borderColor,
                                fontWeight: FontWeight.w500,
                                maxLines: 1,
                                fontSize: mq.width * .027,
                              ),
                              SizedBox(height: mq.height * .001),
                              SizedBox(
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
                            ],
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: mq.height * .01),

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
                              // SizedBox(height: mq.height * .01),
                              SizedBox(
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
                            ],
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: mq.height * .01),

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
          // Spacer(),
          SizedBox(height: mq.width * .05),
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
