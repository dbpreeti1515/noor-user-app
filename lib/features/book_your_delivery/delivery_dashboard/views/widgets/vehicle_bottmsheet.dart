import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/book_your_delivery/delivery_dashboard/controllers/delivery_dashboard_controller.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

class SelectVehicleBottomSheet extends StatelessWidget {
  final ScrollController scrollController;

  const SelectVehicleBottomSheet({super.key, required this.scrollController});

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    final DeliveryDashboardController controller =
        Get.find<DeliveryDashboardController>();

    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: SafeArea(
        child: Column(
          children: [
            // =================== SCROLLABLE CONTENT ===================
            Expanded(
              child: ListView(
                controller: scrollController,
                padding: EdgeInsets.only(
                  left: sizer.w(21),
                  right: sizer.w(21),
                  top: sizer.h(18),
                  bottom: sizer.h(12),
                ),
                children: [
                  Center(
                    child: Container(
                      width: sizer.w(86),
                      height: sizer.h(4),
                      decoration: BoxDecoration(
                        color: AppColor.textGreyColor.withAlpha(
                          (.3 * 255).round(),
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                  ),

                  SizedBox(height: sizer.h(21)),

                  // Title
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

                  // Vehicle options
                  Obx(() {
                    if (controller.subVehicleList.isEmpty) {
                      return Padding(
                        padding: EdgeInsets.symmetric(vertical: sizer.h(30)),
                        child: SizedBox(
                          height: sizer.h(400),
                          child: Center(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SvgPicture.asset(
                                  AppSvg.noVehicle,
                                  height: sizer.h(80),
                                ),
                                SizedBox(height: sizer.h(14)),
                                MyMontserratText(
                                  text: L10n.tr.noVehicleFound,
                                  fontSize: sizer.w(14),
                                  color: AppColor.textGreyColor,
                                  fontWeight: FontWeight.w500,
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }

                    return Column(
                      children: List.generate(
                        controller.subVehicleList.length,
                        (index) {
                          final item = controller.subVehicleList[index];

                          return Padding(
                            padding: EdgeInsets.symmetric(vertical: sizer.h(9)),
                            child: VehicleOptionCard(
                              index: index,
                              title: item.name ?? '',
                              size: "${L10n.tr.size} : ${item.size}",
                              maximumLoad:
                                  "${L10n.tr.capacity} : ${item.maximumLoad}",
                              imagePath: item.imagePath ?? '',
                            ),
                          );
                        },
                      ),
                    );
                  }),
                ],
              ),
            ),

            // =================== FIXED BOTTOM BUTTON ===================
            Container(
              padding: EdgeInsets.only(
                left: sizer.w(21),
                right: sizer.w(21),
                top: sizer.h(12),
                bottom: sizer.h(16),
              ),
              decoration: BoxDecoration(
                color: AppColor.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withAlpha((0.05 * 255).round()),
                    blurRadius: 10,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              child: Obx(() {
                final isSelected =
                    controller.selectedSubVehicleIndex.value != -1;

                return ReusableButton(
                  onTap:
                      isSelected
                          ? () {
                            controller.confirmVehicle();
                            context.pop();
                          }
                          : () {},
                  text: L10n.tr.confirm,
                  backgroundColor:
                      isSelected ? AppColor.primaryColor2 : Colors.grey[400]!,
                  textColor: Colors.white,
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}

class VehicleOptionCard extends StatelessWidget {
  final int index;
  final String title;
  final String? size;
  final String? imagePath;
  final String? maximumLoad;

  const VehicleOptionCard({
    super.key,
    required this.index,
    required this.title,
    this.size,
    this.imagePath,
    this.maximumLoad,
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
                child:
                    imagePath != null
                        ? Image.network(
                          imagePath.toString(),
                          fit: BoxFit.cover,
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
                      text: size ?? '',
                      fontSize: sizer.w(12),
                      color: AppColor.textGreyColor,
                      fontWeight: FontWeight.w400,
                    ),
                    MyMontserratText(
                      text: maximumLoad ?? '',
                      fontSize: sizer.w(12),
                      color: AppColor.textGreyColor,
                      fontWeight: FontWeight.w400,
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
