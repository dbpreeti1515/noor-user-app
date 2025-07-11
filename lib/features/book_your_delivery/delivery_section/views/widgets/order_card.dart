import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:seer_app/features/book_your_delivery/delivery_section/controller/order_card_controller.dart';
import 'package:seer_app/utils/components/container/status_container.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

class OrderCard extends StatelessWidget {
  final String orderId;
  final String pickupAddress;
  final String pickupName;
  final String pickupPhone;
  final String dropOffAddress;
  final String dropOffName;
  final String dropOffPhone;
  final int statusValue;
  final void Function() onTap;

  const OrderCard({
    super.key,
    required this.orderId,
    required this.pickupAddress,
    required this.pickupName,
    required this.pickupPhone,
    required this.dropOffAddress,
    required this.dropOffName,
    required this.dropOffPhone,
    required this.statusValue,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context).size;
    var controller = ReviewBookingScreenController(statusValue: statusValue);
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: mq.width * .02),
        child: SizedBox(
          width: mq.width * .90,
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: EdgeInsets.only(
                    top: mq.width * .05,
                    left: mq.width * .05,
                    right: mq.width * .05,
                  ),
                  child: SizedBox(
                    height: mq.width * .48,
                    child: Column(
                      children: [
                        Row(
                          children: [
                            SvgPicture.asset(
                              AppSvg.orderIcon,
                              height: mq.width * .115,
                            ),
                            SizedBox(width: mq.width * .04),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                MyMontserratText(
                                  text: 'Order',
                                  color: AppColor.textGreyColor,
                                  fontWeight: FontWeight.w500,
                                  fontSize: mq.width * .028,
                                ),
                                SizedBox(height: mq.height * .005),
                                MyMontserratText(
                                  text: orderId,
                                  color: AppColor.textfieldColor,
                                  fontWeight: FontWeight.w600,
                                  fontSize: mq.width * .028,
                                ),
                              ],
                            ),
                            const Spacer(),
                            Obx(() {
                              return StatusContainer(
                                containerColor: controller.getStatusColor(),
                                textColor: controller.getStatusTextColor(),
                                title: controller.getStatusText(),
                              );
                            }),
                          ],
                        ),

                        SizedBox(height: mq.height * .02),

                        // Pickup Section
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SvgPicture.asset(
                              AppSvg.pickUp,
                              height: mq.width * .11,
                            ),
                            SizedBox(width: mq.width * .02),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                spacing: mq.width * .003,
                                children: [
                                  MyMontserratText(
                                    text: 'Pick-Up',
                                    fontSize: mq.width * .032,
                                    fontWeight: FontWeight.w600,
                                    color: AppColor.greenText2,
                                  ),
                                  MyMontserratText(
                                    text: pickupAddress,
                                    fontSize: mq.width * .032,
                                    fontWeight: FontWeight.w500,
                                    color: AppColor.textBlackColor,
                                    maxLines: 1,
                                  ),
                                  Row(
                                    children: [
                                      MyMontserratText(
                                        text: "$pickupName  • ",
                                        fontSize: mq.width * .028,
                                        fontWeight: FontWeight.w500,
                                        color: AppColor.textColor,
                                        maxLines: 1,
                                      ),
                                      MyMontserratText(
                                        text: pickupPhone,
                                        fontSize: mq.width * .028,
                                        fontWeight: FontWeight.w500,
                                        color: AppColor.borderColor,
                                        maxLines: 1,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: mq.height * .02),

                        // Drop-Off Section
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SvgPicture.asset(
                              AppSvg.dropOff,
                              height: mq.width * .11,
                            ),
                            SizedBox(width: mq.width * .02),
                            Expanded(
                              child: Column(
                                spacing: mq.width * .003,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  MyMontserratText(
                                    text: 'Drop-Off',
                                    fontSize: mq.width * .032,
                                    fontWeight: FontWeight.w600,
                                    color: AppColor.texthighlight.withAlpha(
                                      (.6 * 255).round(),
                                    ),
                                  ),
                                  MyMontserratText(
                                    text: dropOffAddress,
                                    fontSize: mq.width * .032,
                                    fontWeight: FontWeight.w500,
                                    color: AppColor.textBlackColor,
                                    maxLines: 1,
                                  ),
                                  Row(
                                    children: [
                                      MyMontserratText(
                                        text: "$dropOffName  • ",
                                        fontSize: mq.width * .027,
                                        fontWeight: FontWeight.w500,
                                        color: AppColor.textColor,
                                        maxLines: 1,
                                      ),
                                      MyMontserratText(
                                        text: dropOffPhone,
                                        fontSize: mq.width * .027,
                                        fontWeight: FontWeight.w500,
                                        color: AppColor.borderColor,
                                        maxLines: 1,
                                      ),
                                    ],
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
                SizedBox(height: mq.height * .01),
                Container(
                  height: mq.height * .055,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColor.primaryColor2.withAlpha((.9 * 255).round()),
                    borderRadius: BorderRadius.vertical(
                      bottom: Radius.circular(16),
                    ),
                  ),
                  alignment: Alignment.center,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SvgPicture.asset(AppSvg.trackIcon),
                      SizedBox(width: mq.width * .015),
                      MyMontserratText(
                        text: 'Track',
                        fontSize: mq.width * .038,
                        color: AppColor.bgColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
