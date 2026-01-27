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

    // return Obx(() {
    // final isSelected = controller.selectedMainVehicleIndex.value == index;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: sizer.w(4)),
      decoration: BoxDecoration(
        color: AppColor.bgColor,
        borderRadius: BorderRadius.circular(16),
        // border: Border.all(
        //   color: isSelected ? Colors.green : Colors.transparent,
        //   width: 2,
        // ),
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
