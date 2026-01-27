import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/book_your_delivery/delivery_dashboard/controllers/delivery_dashboard_controller.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

class SelectVehicleBottomSheet extends StatelessWidget {
  const SelectVehicleBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    final controller = Get.put(DeliveryDashboardController());
    final subVehicles = [
      {
        'title': 'Light Truck',
        'desc': 'Up to 5 tons, 15m³\n6m x 2.5m x 2m',
        'image': AppSvg.truck,
      },
      {
        'title': 'Light Truck',
        'desc': 'Up to 5 tons, 15m³\n6m x 2.5m x 2m',
        'image': AppSvg.truck,
      },
      {
        'title': 'Light Truck',
        'desc': 'Up to 5 tons, 15m³\n6m x 2.5m x 2m',
        'image': AppSvg.truck,
      },
    ];

    return Padding(
      padding: EdgeInsets.only(
        left: sizer.w(21),
        right: sizer.w(21),
        top: sizer.h(18),
        bottom: sizer.h(37),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: sizer.w(86),
            height: sizer.h(4),
            decoration: BoxDecoration(
              color: AppColor.textGreyColor.withAlpha((.3 * 255).round()),
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          SizedBox(height: sizer.w(21)),
          Align(
            alignment: Alignment.centerLeft,
            child: MyMontserratText(
              text: L10n.tr.selectVehicle,
              fontSize: sizer.w(19),
              fontWeight: FontWeight.w600,
              color: AppColor.textBlackColor,
            ),
          ),
          SizedBox(height: sizer.h(14)),
          ...List.generate(subVehicles.length, (index) {
            final item = subVehicles[index];
            return Padding(
              padding: EdgeInsets.symmetric(vertical: sizer.h(9)),
              child: VehicleOptionCard(
                index: index,
                title: item['title'] ?? '',
                description: item['desc'] ?? '',
                imagePath: item['image'] ?? '',
              ),
            );
          }),
          SizedBox(height: sizer.h(23)),
          Obx(() {
            final isSelected = controller.selectedSubVehicleIndex.value != -1;
            return ElevatedButton(
              onPressed:
                  isSelected
                      ? () {
                        controller.confirmVehicle();
                        context.pop();
                      }
                      : null,
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, sizer.h(56)),
                disabledBackgroundColor: Colors.grey[400],
                backgroundColor:
                    isSelected ? AppColor.primaryColor2 : Colors.grey[400],
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: MyMontserratText(
                text: L10n.tr.confirm,
                fontSize: sizer.w(17),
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
    final sizer = AppSizer(context);
    final controller = Get.find<DeliveryDashboardController>();
    return Obx(() {
      final isSelected = controller.selectedSubVehicleIndex.value == index;

      return GestureDetector(
        onTap: () => controller.selectedSubVehicleIndex.value = index,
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
          ),
          padding: EdgeInsets.all(sizer.w(15)),
          child: Row(
            children: [
              Container(
                height: sizer.h(93),
                width: sizer.w(129),
                padding: EdgeInsets.all(sizer.w(30)),
                decoration: BoxDecoration(
                  color: AppColor.textGreyColor.withAlpha((.1 * 255).round()),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: SvgPicture.asset(
                  imagePath,
                  height: sizer.h(46),
                  width: sizer.w(21),
                ),
              ),
              SizedBox(width: sizer.w(17)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MyMontserratText(
                      text: title,
                      fontSize: sizer.w(16),
                      fontWeight: FontWeight.w600,
                      color: AppColor.textBlackColor,
                    ),
                    SizedBox(height: sizer.h(4)),
                    MyMontserratText(
                      text: description,
                      fontSize: sizer.w(12),
                      color: AppColor.textGreyColor,
                      fontWeight: FontWeight.w400,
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
