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
import 'package:seer_app/utils/validators/validators.dart';

class AddProductBottomsheet {
  //location bottom sheet
  static void addProductDetailsBottomSheet(
    BuildContext context, {
    bool isSecond = false,
  }) {
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();
    final DeliveryDashboardController controller =
        Get.find<DeliveryDashboardController>();
    final ExpandedDropdownController dropdownController =
        ExpandedDropdownController();
    final TextEditingController orderTypeController =
        isSecond
            ? controller.orderTypeController2.value
            : controller.orderTypeController1.value;
    if (orderTypeController.text.isNotEmpty) {
      dropdownController.selectOption(orderTypeController.text);
    }
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      sheetAnimationStyle: AnimationStyle(
        duration: Duration(milliseconds: 500),
        reverseDuration: Duration(milliseconds: 500),
      ),
      builder: (context) {
        final sizer = AppSizer(context);
        return Padding(
          padding: MediaQuery.of(context).viewInsets,
          child: StatefulBuilder(
            builder: (context, setState) {
              return Form(
                key: formKey,
                child: SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.all(sizer.w(21)),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(height: sizer.h(23)),
                        Obx(
                          () => CustomExpandedDropdown(
                            controller: dropdownController,
                            buttonWidth: sizer.w(392),
                            buttonHeight: sizer.h(56),
                            listOfItems:
                                controller.orderTypeList
                                    .map((e) => e.label ?? "")
                                    .toList(),
                            title: L10n.tr.orderType,
                            validator:
                                (value) => Validator.nullValidator(
                                  value,
                                  messege: L10n.tr.orderTypeIsRequired,
                                ),
                          ),
                        ),
                        SizedBox(height: sizer.h(16)),
                        CustomUnitTextField(
                          controller:
                              isSecond
                                  ? controller.weightController2.value
                                  : controller.weightController1.value,
                          hintText: L10n.tr.enterWeightOfPackageInKgs,
                          unit: L10n.tr.kg,
                          labalText: L10n.tr.approximateWeight,
                          keyboardType: TextInputType.number,
                          validator:
                              (value) => Validator.nullValidator(
                                value,
                                messege: L10n.tr.weightIsRequired,
                              ),
                        ),
                        SizedBox(height: sizer.h(8)),

                        MyMontserratText(
                          text: L10n.tr.minWeightNote,
                          fontSize: sizer.w(14),
                          fontWeight: FontWeight.w500,
                          color: AppColor.textGrey,
                        ),
                        SizedBox(height: sizer.h(16)),
                        MyMontserratText(
                          text: L10n.tr.packageDimensions,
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
                                  controller:
                                      isSecond
                                          ? controller.lengthController2.value
                                          : controller.lengthController1.value,
                                  hintText: L10n.tr.l,
                                  unit: L10n.tr.cm,
                                  labalText: L10n.tr.length,
                                  keyboardType: TextInputType.number,
                                  validator:
                                      (value) => Validator.nullValidator(
                                        value,
                                        messege: L10n.tr.lengthIsRequired,
                                      ),
                                ),
                              ),

                              _baselineIcon(sizer),
                              Expanded(
                                child: CustomUnitTextField(
                                  controller:
                                      isSecond
                                          ? controller.widthController2.value
                                          : controller.widthController1.value,
                                  hintText: L10n.tr.w,
                                  unit: L10n.tr.cm,
                                  labalText: L10n.tr.width,
                                  keyboardType: TextInputType.number,
                                  validator:
                                      (value) => Validator.nullValidator(
                                        value,
                                        messege: L10n.tr.widthIsRequired,
                                      ),
                                ),
                              ),

                              _baselineIcon(sizer),

                              Expanded(
                                child: CustomUnitTextField(
                                  controller:
                                      isSecond
                                          ? controller.heightController2.value
                                          : controller.heightController1.value,
                                  hintText: L10n.tr.h,
                                  unit: L10n.tr.cm,
                                  labalText: L10n.tr.height,
                                  keyboardType: TextInputType.number,
                                  validator:
                                      (value) => Validator.nullValidator(
                                        value,
                                        messege: L10n.tr.heightIsRequired,
                                      ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: sizer.h(16)),

                        CustomTextField(
                          controller:
                              isSecond
                                  ? controller.descriptionController2.value
                                  : controller.descriptionController1.value,
                          labalText: L10n.tr.deliveryProductDescription,
                          hintText: L10n.tr.enterProductDescription,
                          maxLines: 4,
                          isNotesField: true,
                          validator:
                              (value) => Validator.nullValidator(
                                value,
                                messege: L10n.tr.descriptionIsRequired,
                              ),
                        ),
                        SizedBox(height: sizer.h(30)),
                        SafeArea(
                          child: ReusableButton(
                            onTap: () {
                              if (formKey.currentState!.validate()) {
                                orderTypeController.text =
                                    dropdownController.valueSelected.value;
                                controller
                                    .forceRebuild(); // Trigger rebuild for dashboard button
                                context.pop();
                              }
                            },
                            width: sizer.w(430),
                            text: L10n.tr.confirmAndProceed,
                            backgroundColor: AppColor.greenText,
                            textColor: AppColor.bgColor,
                          ),
                        ),
                        SizedBox(height: sizer.h(28)),
                      ],
                    ),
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
