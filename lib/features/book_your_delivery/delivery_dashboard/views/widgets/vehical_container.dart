import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:seer_app/features/book_your_delivery/delivery_dashboard/controllers/vehicle_controller.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';

class VehicleContainer extends StatelessWidget {
  final int index;
  final String title;
  final String image;

  VehicleContainer({
    super.key,
    required this.index,
    required this.title,
    required this.image,
  });

  final VehicleController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context).size;

    return Obx(() {
      final isSelected = controller.selectedIndex.value == index;

      return GestureDetector(
        onTap: () {
          controller.selectedIndex.value = index;
        },
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: mq.width * .01),
          decoration: BoxDecoration(
            color: AppColor.bgColor,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isSelected ? Colors.green : Colors.transparent,
              width: 2,
            ),
          ),
          child: Column(
            children: [
              Container(
                height: mq.height * .13,
                width: double.infinity,
                padding: EdgeInsets.all(mq.width * .07),
                decoration: BoxDecoration(
                  color: AppColor.textGreyColor.withAlpha((.1 * 255).round()),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: SvgPicture.asset(
                  image,
                  height: mq.height * .1,
                  width: mq.width * .1,
                ),
              ),
              SizedBox(height: mq.height * 0.015),
              MyMontserratText(
                text: title,
                fontSize: mq.width * 0.035,
                fontWeight: FontWeight.w600,
                color: AppColor.textBlackColor,
              ),
            ],
          ),
        ),
      );
    });
  }
}
