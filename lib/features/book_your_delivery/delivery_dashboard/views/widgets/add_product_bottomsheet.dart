import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/book_your_delivery/delivery_dashboard/controllers/delivery_dashboard_controller.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/custom_dropdown.dart';
import 'package:seer_app/utils/components/textfields/custom_text_field.dart';
import 'package:seer_app/utils/components/textfields/custom_unit_field.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

class AddProductBottomsheet {
  //location bottom sheet
  static void addProductDetailsBottomSheet(BuildContext context) {
    final DeliveryDashboardController controller =
        Get.find<DeliveryDashboardController>();
    final ExpandedDropdownController dropdownController = Get.put(
      ExpandedDropdownController(),
    );
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        final sizer = AppSizer(context);
        return Padding(
          padding: MediaQuery.of(context).viewInsets,
          child: StatefulBuilder(
            builder: (context, setState) {
              return SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.all(sizer.w(21)),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(height: sizer.h(23)),
                      CustomExpandedDropdown(
                        controller: dropdownController,
                        buttonWidth: sizer.w(392),
                        buttonHeight: sizer.h(56),
                        listOfItems: ["Liquid Product", "Physics Product"],
                        title: "Order Type",
                      ),
                      SizedBox(height: sizer.h(16)),
                      CustomUnitTextField(
                        controller: controller.weightController,
                        hintText: "Enter the weight of package in Kgs",
                        unit: "KG",
                        labalText: "Approximate Weight",
                      ),
                      SizedBox(height: sizer.h(8)),

                      MyMontserratText(
                        text: "Note: The Minimum weight is 0.50 kg",
                        fontSize: sizer.w(14),
                        fontWeight: FontWeight.w500,
                        color: AppColor.textGrey,
                      ),
                      SizedBox(height: sizer.h(16)),
                      MyMontserratText(
                        text: "Package Dimensions",
                        fontSize: sizer.w(14),
                        fontWeight: FontWeight.w600,
                        color: AppColor.shelterBlack,
                      ),
                      SizedBox(height: sizer.h(4)),

                      IntrinsicHeight(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Expanded(
                              child: CustomUnitTextField(
                                controller: controller.lengthController,
                                hintText: "L",
                                unit: "CM",
                                labalText: "Length",
                              ),
                            ),

                            _baselineIcon(sizer),
                            Expanded(
                              child: CustomUnitTextField(
                                controller: controller.widthController,
                                hintText: "W",
                                unit: "CM",
                                labalText: "Width",
                              ),
                            ),

                            _baselineIcon(sizer),

                            Expanded(
                              child: CustomUnitTextField(
                                controller: controller.heightController,
                                hintText: "H",
                                unit: "CM",
                                labalText: "Height",
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: sizer.h(16)),

                      CustomTextField(
                        controller: controller.descriptionController,
                        labalText: "Delivery product Description",
                        hintText: "Enter product description",
                        maxLines: 4,
                        isNotesField: true,
                      ),
                      SizedBox(height: sizer.h(30)),
                      ReusableButton(
                        onTap: () {
                          context.pop();
                        },
                        width: sizer.w(430),
                        text: L10n.tr.confirmAndProceed,
                        backgroundColor: AppColor.greenText,
                        textColor: AppColor.bgColor,
                      ),
                      SizedBox(height: sizer.h(28)),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}

Widget _baselineIcon(AppSizer sizer) {
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: sizer.w(8)),
    child: Baseline(
      baseline: sizer.w(65),
      baselineType: TextBaseline.alphabetic,
      child: Icon(Icons.close, size: sizer.w(18), color: AppColor.black),
    ),
  );
}
