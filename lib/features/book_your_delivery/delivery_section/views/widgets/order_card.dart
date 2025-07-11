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
    var controller = OrderCardController(statusValue: statusValue);
    return SizedBox(
      // height: mq.height * 0.38,
      child: Card(
        margin: EdgeInsets.all(mq.width * .03),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Padding(
          padding: EdgeInsets.all(mq.width * .04),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header Row: Order Info + Status
              Container(
                height: mq.width * .48,
                child: Column(
                  children: [
                    Row(
                      children: [
                        SvgPicture.asset(AppSvg.orderIcon),
                        SizedBox(width: mq.width * .04),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            MyMontserratText(
                              text: 'Order',
                              color: AppColor.textColor.withAlpha(
                                (.8 * 255).round(),
                              ),
                              fontWeight: FontWeight.w500,
                              fontSize: mq.width * .028,
                            ),
                            SizedBox(height: mq.height * .005),
                            MyMontserratText(
                              text: orderId,
                              color: AppColor.borderColor,
                              fontWeight: FontWeight.w500,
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
                        SvgPicture.asset(AppSvg.pickUp),
                        SizedBox(width: mq.width * .02),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              MyMontserratText(
                                text: 'Pick-Up',
                                fontSize: mq.width * .032,
                                fontWeight: FontWeight.w700,
                                color: AppColor.greenText.withAlpha(
                                  (.6 * 255).round(),
                                ),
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
                        SvgPicture.asset(AppSvg.dropOff),
                        SizedBox(width: mq.width * .02),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              MyMontserratText(
                                text: 'Drop-Off',
                                fontSize: mq.width * .032,
                                fontWeight: FontWeight.w700,
                                color: AppColor.texthighlight.withAlpha(
                                  (.6 * 255).round(),
                                ),
                              ),
                              MyMontserratText(
                                text: dropOffAddress,
                                fontSize: mq.width * .027,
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

              SizedBox(height: mq.height * .025),

              Container(
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Color(0xFF1AA150), // green color
                  borderRadius: BorderRadius.vertical(
                    bottom: Radius.circular(16),
                  ),
                ),
                padding: const EdgeInsets.symmetric(vertical: 16),
                alignment: Alignment.center,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(Icons.local_shipping, color: Colors.white),
                    SizedBox(width: 8),
                    MyMontserratText(text: 'Track'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
