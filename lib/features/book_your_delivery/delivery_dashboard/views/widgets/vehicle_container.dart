import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:seer_app/features/book_your_delivery/delivery_dashboard/controllers/delivery_dashboard_controller.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';

import 'package:seer_app/utils/constants/app_sizer.dart';

class VehicleContainer extends StatelessWidget {
  final int index;
  final String title;
  final String image;
  final bool isSelected;

  VehicleContainer({
    super.key,
    required this.index,
    required this.title,
    required this.image,
    required this.isSelected,
  });

  final DeliveryDashboardController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: sizer.w(4)),
      decoration: BoxDecoration(
        color: AppColor.bgColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Container(
            height: sizer.h(121),
            width: double.infinity,
            padding: EdgeInsets.all(sizer.w(30)),
            decoration: BoxDecoration(
              color: AppColor.textGreyColor.withAlpha((.1 * 255).round()),
              borderRadius: BorderRadius.circular(5),
            ),
            child: SvgPicture.asset(
              image,
              height: sizer.h(93),
              width: sizer.w(43),
            ),
          ),
          SizedBox(height: sizer.h(14)),
          MyMontserratText(
            text: title,
            fontSize: sizer.w(15),
            fontWeight: FontWeight.w600,
            color: AppColor.textBlackColor,
          ),
        ],
      ),
    );
    // });
  }
}

class SelectedVehicleContainer extends StatelessWidget {
  final DeliveryDashboardController deliveryController;
  final int mainIndex;
  final bool isBidding;
  const SelectedVehicleContainer({
    super.key,
    required this.deliveryController,
    required this.mainIndex,
    this.isBidding = false,
  });

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);

    return Container(
      padding: isBidding ? EdgeInsets.zero : EdgeInsets.all(sizer.w(17)),
      decoration:
          isBidding
              ? null
              : BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(sizer.w(10)),
                border: Border.all(color: Colors.grey.shade200),
              ),
      child: Row(
        children: [
          Container(
            height: sizer.h(93),
            width: sizer.w(129),
            padding: EdgeInsets.all(sizer.w(8)),
            decoration: BoxDecoration(
              color: AppColor.textGreyColor.withAlpha((.1 * 255).round()),
              borderRadius: BorderRadius.circular(sizer.w(10)),
            ),
            child: SvgPicture.asset(
              deliveryController.subVehicles[mainIndex]['image']!,
              fit: BoxFit.contain,
            ),
          ),
          SizedBox(width: sizer.w(17)),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MyMontserratText(
                text: deliveryController.subVehicles[mainIndex]['title']!,
                fontSize: sizer.w(14),
                fontWeight: FontWeight.w600,
                color: AppColor.textColor,
              ),
              SizedBox(height: 4),
              MyMontserratText(
                text: deliveryController.subVehicles[mainIndex]['desc']!,
                fontSize: sizer.w(12),
                color: AppColor.textGreyColor,
                fontWeight: FontWeight.w500,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
