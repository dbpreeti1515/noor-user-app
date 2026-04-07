import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/customer_app/book_your_delivery/delivery_dashboard/controllers/delivery_dashboard_controller.dart';
import 'package:seer_app/features/customer_app/book_your_delivery/delivery_dashboard/model/vehicle_model.dart';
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
            padding: EdgeInsets.all(sizer.w(5)),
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
  final TruckDetails? truckDetails;
  final int? mainIndex;
  final bool isBidding;

  const SelectedVehicleContainer({
    super.key,
    this.truckDetails,
    this.mainIndex,
    this.isBidding = false,
  });

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    final DeliveryDashboardController deliveryController = Get.find();

    // Determine target index either from passed parameter or controller state
    final int targetIndex =
        mainIndex ?? deliveryController.selectedSubVehicleIndex.value;

    // Extract data from truckDetails or fallback to controller list
    final String? imagePath =
        truckDetails?.imagePath ??
        (targetIndex != -1 &&
                targetIndex < deliveryController.subVehicleList.length
            ? deliveryController.subVehicleList[targetIndex].imagePath
            : null);

    final String name =
        truckDetails?.name ??
        (targetIndex != -1 &&
                targetIndex < deliveryController.subVehicleList.length
            ? deliveryController.subVehicleList[targetIndex].name ?? ''
            : '');

    final String maximumLoad =
        truckDetails?.maximumLoad ??
        (targetIndex != -1 &&
                targetIndex < deliveryController.subVehicleList.length
            ? deliveryController.subVehicleList[targetIndex].maximumLoad ?? ''
            : '');

    final String size =
        truckDetails?.size ??
        (targetIndex != -1 &&
                targetIndex < deliveryController.subVehicleList.length
            ? deliveryController.subVehicleList[targetIndex].size ?? ''
            : '');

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
                imagePath != null
                    ? Image.network(
                      imagePath,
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
                text: name,
                fontSize: sizer.w(14),
                fontWeight: FontWeight.w600,
                color: AppColor.textColor,
              ),
              SizedBox(height: 4),
              MyMontserratText(
                text: "${L10n.tr.capacity} : $maximumLoad",
                fontSize: sizer.w(12),
                color: AppColor.textGreyColor,
                fontWeight: FontWeight.w500,
              ),
              MyMontserratText(
                text: "${L10n.tr.size} : $size",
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







