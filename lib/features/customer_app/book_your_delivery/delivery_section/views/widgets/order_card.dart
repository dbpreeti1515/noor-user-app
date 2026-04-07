import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/customer_app/book_your_delivery/delivery_section/models/delivery_model.dart';
import 'package:seer_app/utils/components/container/status_container.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/utils.dart';
import 'package:seer_app/utils/constants/enum.dart';

class OrderCard extends StatelessWidget {
  final String orderId;
  final String pickupAddress;
  final String pickupName;
  final String pickupPhone;
  final List<DeliveryLocation> deliveryLocations;
  final OrderStatus statusValue;
  final void Function() onTap;

  const OrderCard({
    super.key,
    required this.orderId,
    required this.pickupAddress,
    required this.pickupName,
    required this.pickupPhone,
    required this.deliveryLocations,
    required this.statusValue,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: sizer.w(9)),
        child: SizedBox(
          width: sizer.w(387),
          child: Card(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: EdgeInsets.only(
                    top: sizer.w(21),
                    left: sizer.w(21),
                    right: sizer.w(21),
                  ),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          SvgPicture.asset(
                            AppSvg.orderIcon,
                            height: sizer.w(49),
                          ),
                          SizedBox(width: sizer.w(17)),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              MyMontserratText(
                                text: L10n.tr.order,
                                color: AppColor.textGreyColor,
                                fontWeight: FontWeight.w500,
                                fontSize: sizer.w(12),
                              ),
                              SizedBox(height: sizer.h(5)),
                              MyMontserratText(
                                text: orderId,
                                color: AppColor.textfieldColor,
                                fontWeight: FontWeight.w600,
                                fontSize: sizer.w(12),
                              ),
                            ],
                          ),
                          const Spacer(),
                          StatusContainer(
                            containerColor: OrderUtils.getStatusColor(
                              statusValue,
                            ),
                            textColor: OrderUtils.getStatusTextColor(
                              statusValue,
                            ),
                            title: OrderUtils.getStatusText(statusValue),
                          ),
                        ],
                      ),

                      SizedBox(height: sizer.h(19)),

                      // Pickup Section
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SvgPicture.asset(AppSvg.pickUp, height: sizer.w(47)),
                          SizedBox(width: sizer.w(9)),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              // Use a fixed gap or sizedbox between items if spacing is not supported in the flutter version
                              children: [
                                MyMontserratText(
                                  text: L10n.tr.pickUp,
                                  fontSize: sizer.w(14),
                                  fontWeight: FontWeight.w600,
                                  color: AppColor.greenText2,
                                ),
                                SizedBox(height: sizer.w(1)),
                                MyMontserratText(
                                  text: pickupAddress,
                                  fontSize: sizer.w(14),
                                  fontWeight: FontWeight.w500,
                                  color: AppColor.textBlackColor,
                                  maxLines: 1,
                                ),
                                SizedBox(height: sizer.w(1)),
                                Row(
                                  children: [
                                    MyMontserratText(
                                      text: "$pickupName  • ",
                                      fontSize: sizer.w(12),
                                      fontWeight: FontWeight.w500,
                                      color: AppColor.textColor,
                                      maxLines: 1,
                                    ),
                                    Flexible(
                                      child: MyMontserratText(
                                        text: pickupPhone,
                                        fontSize: sizer.w(12),
                                        fontWeight: FontWeight.w500,
                                        color: AppColor.borderColor,
                                        maxLines: 1,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: sizer.h(9)),

                      // Drop-Off Section
                      ...deliveryLocations.map((location) {
                        return Padding(
                          padding: EdgeInsets.only(bottom: sizer.h(9)),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SvgPicture.asset(
                                AppSvg.dropOff,
                                height: sizer.w(47),
                              ),
                              SizedBox(width: sizer.w(9)),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    MyMontserratText(
                                      text: L10n.tr.dropOff,
                                      fontSize: sizer.w(14),
                                      fontWeight: FontWeight.w600,
                                      color: AppColor.texthighlight.withAlpha(
                                        (.6 * 255).round(),
                                      ),
                                    ),
                                    SizedBox(height: sizer.w(1)),
                                    SizedBox(
                                      width: sizer.w(250),
                                      child: MyMontserratText(
                                        text: location.location ?? 'N/A',
                                        fontSize: sizer.w(14),
                                        fontWeight: FontWeight.w500,
                                        color: AppColor.textBlackColor,
                                        textAlign: TextAlign.start,
                                        maxLines: 1,
                                      ),
                                    ),
                                    SizedBox(height: sizer.w(1)),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        MyMontserratText(
                                          text: "${location.name ?? 'N/A'}  • ",
                                          fontSize: sizer.w(12),
                                          fontWeight: FontWeight.w500,
                                          color: AppColor.textColor,
                                          maxLines: 1,
                                        ),
                                        Flexible(
                                          child: MyMontserratText(
                                            text: location.phoneNumber ?? 'N/A',
                                            fontSize: sizer.w(12),
                                            fontWeight: FontWeight.w500,
                                            color: AppColor.borderColor,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    ],
                  ),
                ),
                SizedBox(height: sizer.h(9)),
                Container(
                  height: sizer.h(51),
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
                      SizedBox(width: sizer.w(6)),
                      MyMontserratText(
                        text: L10n.tr.track,
                        fontSize: sizer.w(16),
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








