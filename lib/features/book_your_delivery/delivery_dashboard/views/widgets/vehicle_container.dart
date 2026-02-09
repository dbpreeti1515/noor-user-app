import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/book_your_delivery/delivery_dashboard/controllers/delivery_dashboard_controller.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

class VehicleContainer extends StatelessWidget {
  final int index;
  final String title;
  final String? image;
  final bool isSelected;

  VehicleContainer({
    super.key,
    required this.index,
    required this.title,
    this.image,
    required this.isSelected,
  });

  final DeliveryDashboardController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: sizer.w(4)),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(sizer.w(16)),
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
            child:
                image != null
                    ? Image.network(
                      image ?? '',
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        return Padding(
                          padding: EdgeInsets.all(sizer.w(8)),
                          child: SvgPicture.asset(
                            AppSvg.van,
                            fit: BoxFit.scaleDown,
                          ),
                        );
                      },
                    )
                    : Padding(
                      padding: EdgeInsets.all(sizer.w(8)),
                      child: SvgPicture.asset(
                        AppSvg.van,
                        fit: BoxFit.scaleDown,
                      ),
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
            child:
                deliveryController.subVehicleList[mainIndex].imagePath != null
                    ? Image.network(
                      deliveryController.subVehicleList[mainIndex].imagePath ??
                          '',
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        return Padding(
                          padding: EdgeInsets.all(sizer.w(8)),
                          child: SvgPicture.asset(
                            AppSvg.van,
                            fit: BoxFit.contain,
                          ),
                        );
                      },
                    )
                    : Padding(
                      padding: EdgeInsets.all(sizer.w(8)),
                      child: SvgPicture.asset(AppSvg.van, fit: BoxFit.contain),
                    ),
          ),
          SizedBox(width: sizer.w(17)),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MyMontserratText(
                text: deliveryController.subVehicleList[mainIndex].name ?? '',
                fontSize: sizer.w(14),
                fontWeight: FontWeight.w600,
                color: AppColor.textColor,
              ),
              SizedBox(height: 4),

              MyMontserratText(
                text:
                    "${L10n.tr.capacity} : ${deliveryController.subVehicleList[mainIndex].maximumLoad}",
                fontSize: sizer.w(12),
                color: AppColor.textGreyColor,
                fontWeight: FontWeight.w500,
              ),
              MyMontserratText(
                text:
                    "${L10n.tr.size} : ${deliveryController.subVehicleList[mainIndex].size}",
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
