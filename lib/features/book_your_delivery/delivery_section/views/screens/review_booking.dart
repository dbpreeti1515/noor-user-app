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
import 'package:seer_app/features/common/common_models/delivery_data_model.dart';
import 'package:seer_app/features/book_your_delivery/delivery_section/views/widgets/delivery_data_formatter.dart';
import 'package:seer_app/utils/components/widgets/profile_with_rating.dart';
import 'package:seer_app/utils/constants/app_colors.dart';

import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class ReviewBookingScreen extends StatelessWidget {
  const ReviewBookingScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);

    var controller = ReviewBookingScreenController(
      pickupValue: 1, // 1 for pickup and 0 for loading
      dropOffValue: 1, // 1 for drop off and 0 for pending
    );

    return Scaffold(
      appBar: SimpleAppbar(
        title: L10n.tr.reviewBooking,
        leadingWidth: sizer.w(21),
        leadingIcon: SvgPicture.asset(AppSvg.backIcon, height: sizer.w(24)),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Card(
                elevation: sizer.w(0.04),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: sizer.w(30),
                    vertical: sizer.w(21),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: sizer.w(77),
                            height: sizer.w(77),
                            child: Stack(
                              children: [
                                Obx(() {
                                  return controller.shouldShowFeedbackButton()
                                      ? Container(
                                        height: sizer.w(65),
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                        ),
                                        clipBehavior: Clip.antiAlias,
                                        child: Image.network(
                                          'https://static.vecteezy.com/system/resources/thumbnails/037/098/807/small/ai-generated-a-happy-smiling-professional-man-light-blurry-office-background-closeup-view-photo.jpg',
                                          fit: BoxFit.cover,
                                          height: sizer.w(65),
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
                          SizedBox(width: sizer.w(13)),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              MyMontserratText(
                                text: "Esther Howard",
                                color: AppColor.black,
                                fontWeight: FontWeight.w500,
                                fontSize: sizer.w(17),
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
                              width: sizer.w(44),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: sizer.h(9)),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          MyMontserratText(
                            text: "${L10n.tr.finalizeAmount} :",
                            color: AppColor.primaryBlack,
                            fontWeight: FontWeight.w500,
                            fontSize: sizer.w(14),
                          ),
                          MyMontserratText(
                            text: "110﷼",
                            color: AppColor.greenText,
                            fontSize: sizer.w(22),
                          ),
                        ],
                      ),
                      SizedBox(height: sizer.h(9)),

                      // Delivery Details
                      Align(
                        alignment: Alignment.centerLeft,
                        child: MyMontserratText(
                          text: L10n.tr.deliveryDetails,
                          color: AppColor.textColor,
                          fontWeight: FontWeight.w600,
                          fontSize: sizer.w(14),
                        ),
                      ),
                      SizedBox(height: sizer.h(19)),

                      // Pickup Info
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SvgPicture.asset(AppSvg.pickUp, width: sizer.w(47)),
                          SizedBox(width: sizer.w(11)),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,

                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    MyMontserratText(
                                      text: L10n.tr.pickUp,
                                      fontSize: sizer.w(14),
                                      fontWeight: FontWeight.w700,
                                      color: AppColor.textColor,
                                    ),
                                    Obx(
                                      () => StatusContainer(
                                        containerColor: controller
                                            .getStatusColor(
                                              controller.pickUpStatus.value,
                                            ),
                                        textColor: controller
                                            .getStatusTextColor(
                                              controller.pickUpStatus.value,
                                            ),
                                        title: controller.getPickUpStatusText(),
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: sizer.w(4)),
                                MyMontserratText(
                                  text:
                                      '2972 Westheimer Rd. Santa Ana, Illinois 85486',
                                  color: AppColor.borderColor,
                                  fontWeight: FontWeight.w500,
                                  maxLines: 1,
                                  fontSize: sizer.w(12),
                                ),
                                SizedBox(height: sizer.h(1)),
                                DeliveryDataFormatter(
                                  data: DeliveryDetailItemData(
                                    iconPath: AppSvg.pickUp,
                                    isPickUp: true,
                                    senderName: 'Abdulla Noor',
                                    phoneNumber: '123 123 1234',
                                    pickupDate: '25/08/2025',
                                    pickupTime: '10:00pm',
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: sizer.h(9)),

                      // Drop-Off Info
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SvgPicture.asset(AppSvg.dropOff, width: sizer.w(47)),
                          SizedBox(width: sizer.w(11)),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    MyMontserratText(
                                      text: L10n.tr.dropOff,
                                      fontSize: sizer.w(14),
                                      fontWeight: FontWeight.w700,
                                      color: AppColor.textColor,
                                    ),
                                    Obx(
                                      () => StatusContainer(
                                        containerColor: controller
                                            .getStatusColor(
                                              controller.dropOffStatus.value,
                                            ),
                                        textColor: controller
                                            .getStatusTextColor(
                                              controller.dropOffStatus.value,
                                            ),
                                        title:
                                            controller.getDropOffStatusText(),
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: sizer.w(6)),
                                MyMontserratText(
                                  text:
                                      '1901 Thornridge Cir. Shiloh, Hawaii 81063',
                                  color: AppColor.borderColor,
                                  fontWeight: FontWeight.w500,
                                  maxLines: 1,
                                  fontSize: sizer.w(12),
                                ),
                                DeliveryDataFormatter(
                                  data: DeliveryDetailItemData(
                                    iconPath: AppSvg.dropOff,
                                    isPickUp: false,
                                    receiverName: 'Prashant Kushwaha',
                                    receiverNumber: '999 399 9257',
                                    pickupDate: '26/08/2025',
                                    pickupTime: '10:00pm',
                                    orderType: 'Liquid Product',
                                    approximateWeight: '40 Kg',
                                    dimensions: '30 X 20 X 10 cm',
                                    description:
                                        'A stylish and comfortable sofa set featuring high-quality velvet fabric and dense foam cushions.',
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: sizer.w(21)),
              Obx(() {
                return controller.shouldShowFeedbackButton()
                    ? InkWell(
                      onTap: () {
                        showFeedbackBottomSheet(context);
                      },
                      child: MyMontserratText(
                        text: L10n.tr.giveFeedback,
                        fontSize: sizer.w(16),
                        color: AppColor.greenText,
                        fontWeight: FontWeight.bold,
                        textDecoration: TextDecoration.underline,
                      ),
                    )
                    : SizedBox.shrink();
              }),
              // Spacer(),
              SizedBox(height: sizer.w(21)),
              Padding(
                padding: EdgeInsets.all(sizer.w(21)),
                child: ReusableButton2(
                  onTap: () {},
                  text: '${L10n.tr.pay} 110 ﷼',
                  isEnable: controller.shouldShowFeedbackButton(),
                  textColor: AppColor.bgColor,
                  borderRadius: 10,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
