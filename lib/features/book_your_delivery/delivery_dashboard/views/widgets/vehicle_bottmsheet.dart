import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/features/book_your_delivery/delivery_dashboard/controllers/delivery_dashboard_controller.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

class SelectVehicleBottomSheet extends StatelessWidget {
  const SelectVehicleBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context).size;
    final controller = Get.put(DeliveryDashboardController());

    final vehicles = [
      {
        'title': 'Light Truck',
        'desc': 'Up to 5 tons, 15m³\n6m x 2.5m x 2m',
        'image': AppSvg.truck,
      },
      {
        'title': 'Light Truck',
        'desc': 'Up to 5 tons, 15m³\n6m x 2.5m x 2m',
        'image': AppSvg.van,
      },
      {
        'title': 'Light Truck',
        'desc': 'Up to 5 tons, 15m³\n6m x 2.5m x 2m',
        'image': AppSvg.truck,
      },
    ];

    return Padding(
      padding: EdgeInsets.only(
        left: mq.width * 0.05,
        right: mq.width * 0.05,
        top: mq.height * 0.02,
        bottom: mq.height * 0.04,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: mq.width * 0.2,
            height: mq.height * 0.01,
            decoration: BoxDecoration(
              color: AppColor.textGreyColor,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: MyMontserratText(
              text: "Select Vehicle",
              fontSize: mq.width * 0.045,
              fontWeight: FontWeight.w600,
              color: AppColor.textBlackColor,
            ),
          ),
          SizedBox(height: mq.height * 0.015),
          ...List.generate(vehicles.length, (index) {
            final item = vehicles[index];
            return Padding(
              padding: EdgeInsets.symmetric(vertical: mq.height * .01),
              child: VehicleOptionCard(
                index: index,
                title: item['title'] ?? '',
                description: item['desc'] ?? '',
                imagePath: item['image'] ?? '',
              ),
            );
          }),
          SizedBox(height: mq.height * 0.025),
          Obx(() {
            final isSelected = controller.selectedVehicleIndex.value != -1;
            return ElevatedButton(
              onPressed:
                  isSelected
                      ? () {
                        context.pop();
                      }
                      : null,
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, mq.height * 0.06),
                backgroundColor:
                    isSelected ? AppColor.primaryColor2 : Colors.grey[400],
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: MyMontserratText(
                text: "Confirm",
                fontSize: mq.width * 0.04,
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            );
          }),
        ],
      ),
    );
  }
}

class VehicleOptionCard extends StatelessWidget {
  final int index;
  final String title;
  final String description;
  final String imagePath;

  const VehicleOptionCard({
    super.key,
    required this.index,
    required this.title,
    required this.description,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context).size;
    final controller = Get.find<DeliveryDashboardController>();
    return Obx(() {
      final isSelected = controller.selectedVehicleIndex.value == index;

      return GestureDetector(
        onTap: () => controller.selectedVehicleIndex.value = index,
        child: Container(
          decoration: BoxDecoration(
            color:
                isSelected
                    ? AppColor.greenText.withAlpha(20)
                    : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected ? AppColor.greenText : Colors.grey.shade300,
              width: isSelected ? 2 : 1,
            ),
            // boxShadow: [
            //   if (isSelected)
            //     BoxShadow(
            //       color: AppColor.textGreyColor,
            //       blurRadius: 2,
            //       spreadRadius: 2,
            //       offset: Offset(0, 2),
            //     ),
            // ],
          ),

          padding: EdgeInsets.all(mq.width * 0.035),
          child: Row(
            children: [
              Container(
                height: mq.height * .1,
                width: mq.width * .3,
                padding: EdgeInsets.all(mq.width * .07),
                decoration: BoxDecoration(
                  color: AppColor.textGreyColor.withAlpha((.1 * 255).round()),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: SvgPicture.asset(
                  imagePath,
                  height: mq.height * .05,
                  width: mq.width * .05,
                ),
              ),
              SizedBox(width: mq.width * 0.04),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MyMontserratText(
                      text: title,
                      fontSize: mq.width * 0.04,
                      fontWeight: FontWeight.w600,
                      color: AppColor.textBlackColor,
                    ),
                    SizedBox(height: mq.height * .01),
                    MyMontserratText(
                      text: description,
                      fontSize: mq.width * 0.03,
                      color: AppColor.textGreyColor,
                      maxLines: 2,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
