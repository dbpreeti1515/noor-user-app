import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/customer_app/book_your_delivery/delivery_dashboard/controllers/delivery_dashboard_controller.dart';
import 'package:seer_app/features/customer_app/book_your_delivery/delivery_dashboard/views/widgets/add_product_bottomsheet.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/dashed_border/dashed_border.dart';
import 'package:seer_app/utils/components/date_formatter/date_formatter.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/custom_textfield.dart';
import 'package:seer_app/utils/components/textfields/phone_field.dart';
import 'package:seer_app/utils/components/textfields/time_input_field.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:seer_app/utils/validators/validators.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/enum.dart';

class HomeBottomSheets {
  static void showPickupBottomSheet(
    BuildContext context, {
    DeliveryStopType stopType = DeliveryStopType.pickup,
  }) {
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();
    final sizer = AppSizer(context);
    final DeliveryDashboardController controller =
        Get.find<DeliveryDashboardController>();
    final bool isPickup = stopType == DeliveryStopType.pickup;
    final bool isDrop2 = stopType == DeliveryStopType.drop2;
    final String locationSubtitle =
        isPickup ? L10n.tr.senderLocation : L10n.tr.receiverLocation;
    final String nameHintText =
        isPickup ? L10n.tr.enterSenderFullName : L10n.tr.enterReceiverFullName;
    final String nameLabelText =
        isPickup ? L10n.tr.sendersName : L10n.tr.receiverName;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      sheetAnimationStyle: AnimationStyle(
        duration: Duration(milliseconds: 500),
        reverseDuration: Duration(milliseconds: 500),
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(sizer.w(26))),
      ),
      builder: (context) {
        final sizer = AppSizer(context);
        return Padding(
          padding: MediaQuery.of(context).viewInsets,
          child: StatefulBuilder(
            builder: (context, setState) {
              return Form(
                key: formKey,
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: sizer.w(21),
                    vertical: sizer.h(19),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(height: sizer.h(19)),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.location_on_outlined, size: 30),
                              SizedBox(width: sizer.w(4)),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  MyMontserratText(
                                    text: L10n.tr.addLocation,
                                    color: AppColor.textColor,
                                    fontWeight: FontWeight.w600,
                                    fontSize: sizer.w(17),
                                  ),
                                  MyMontserratText(
                                    text: locationSubtitle,
                                    fontSize: sizer.w(13),
                                    color: AppColor.textGreyColor,
                                    fontWeight: FontWeight.normal,
                                  ),
                                ],
                              ),
                            ],
                          ),
                          GestureDetector(
                            onTap: () {
                              showLocationbottomSheet(
                                context,
                                stopType: stopType,
                              );
                            },
                            child: Container(
                              padding: EdgeInsets.all(5),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(5),
                                border: Border.all(
                                  width: 1,
                                  color: AppColor.greenText,
                                ),
                              ),
                              child: MyMontserratText(
                                text: L10n.tr.select,
                                color: AppColor.greenText,
                                fontWeight: FontWeight.normal,
                                fontSize: sizer.w(14),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: sizer.h(19)),

                      CustomTextField(
                        controller:
                            isPickup
                                ? controller.senderNameController.value
                                : isDrop2
                                ? controller.receiverNameController2.value
                                : controller.receiverNameController1.value,
                        hintText: nameHintText,
                        labalText: nameLabelText,
                        hintTextColor: AppColor.textGrey,
                        labalSize: sizer.w(14),
                        keyboardType: TextInputType.text,

                        validator: (value) => Validator.validateFullName(value),
                      ),
                      SizedBox(height: sizer.h(9)),
                      MyMontserratText(
                        color: Colors.black,
                        fontSize: sizer.w(14),
                        fontWeight: FontWeight.w500,
                        textAlign: TextAlign.start,
                        text:
                            isPickup
                                ? L10n.tr.sendersPhone
                                : L10n.tr.receiverNumber,
                      ),
                      SizedBox(height: sizer.h(6)),
                      Obx(
                        () => PhoneInputField(
                          key: Key(
                            isPickup
                                ? controller.senderFullPhone.value
                                : isDrop2
                                ? controller.receiverFullPhone2.value
                                : controller.receiverFullPhone1.value,
                          ),
                          controller:
                              isPickup
                                  ? controller.senderPhoneController.value
                                  : isDrop2
                                  ? controller.receiverPhoneController2.value
                                  : controller.receiverPhoneController1.value,
                          initialValue: PhoneNumber(
                            phoneNumber:
                                isPickup
                                    ? controller.senderFullPhone.value
                                    : isDrop2
                                    ? controller.receiverFullPhone2.value
                                    : controller.receiverFullPhone1.value,
                          ),
                          onChanged: (val) {
                            if (isPickup) {
                              controller.senderFullPhone.value = val;
                            } else if (isDrop2) {
                              controller.receiverFullPhone2.value = val;
                            } else {
                              controller.receiverFullPhone1.value = val;
                            }
                          },
                          keyboardType: TextInputType.phone,
                        ),
                      ),

                      SizedBox(height: sizer.h(9)),

                      !isPickup
                          ? CustomPaint(
                            painter: DashedBorderPainter(
                              color: AppColor.greenText.withValues(alpha: .5),
                              strokeWidth: sizer.w(2),
                              dashWidth: sizer.w(4),
                              dashSpace: sizer.w(4),
                              radius: sizer.w(6),
                            ),
                            child: InkWell(
                              onTap: () {
                                AddProductBottomsheet.addProductDetailsBottomSheet(
                                  context,
                                  isSecond: isDrop2,
                                );
                              },
                              splashColor: Colors.transparent,
                              highlightColor: Colors.transparent,
                              child: Container(
                                height: sizer.h(50),
                                width: sizer.w(392),
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: AppColor.disableGreen.withValues(
                                    alpha: .1,
                                  ),
                                  borderRadius: BorderRadius.circular(
                                    sizer.w(6),
                                  ),
                                ),
                                child: MyMontserratText(
                                  text: L10n.tr.addProductDetails,
                                  color: AppColor.greenText,
                                  fontWeight: FontWeight.w500,
                                  fontSize: sizer.w(14),
                                ),
                              ),
                            ),
                          )
                          : Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: DateInputField(
                                  firstDate: DateTime.now(),
                                  controller:
                                      controller.pickupDateController.value,
                                  hintText: L10n.tr.enterDate,
                                  title: L10n.tr.date,
                                  validator:
                                      (value) =>
                                          Validator.validatePickupDate(value),
                                ),
                              ),
                              SizedBox(width: sizer.w(9)),
                              Expanded(
                                child: TimeInputField(
                                  title: L10n.tr.time,
                                  controller:
                                      controller.pickupTimeController.value,
                                  validator:
                                      (value) =>
                                          Validator.validatePickupTime(value),
                                ),
                              ),
                            ],
                          ),

                      SizedBox(height: sizer.h(19)),
                      ReusableButton(
                        onTap: () {
                          final String locationText =
                              isPickup
                                  ? controller
                                      .pickupLocationController
                                      .value
                                      .text
                                  : isDrop2
                                  ? controller
                                      .dropOffLocationController2
                                      .value
                                      .text
                                  : controller
                                      .dropOffLocationController1
                                      .value
                                      .text;

                          if (locationText.isEmpty) {
                            Fluttertoast.showToast(
                              msg: L10n.tr.pleaseAddALocation,
                            );
                            return;
                          }

                          if (formKey.currentState!.validate()) {
                            if (!isPickup) {
                              // Check for product details if dropoff
                              final bool isValid =
                                  isDrop2
                                      ? controller.isDropOff2Valid
                                      : controller.isDropOff1Valid;
                              if (!isValid) {
                                Fluttertoast.showToast(
                                  msg: L10n.tr.pleaseAddProductDetails,
                                );
                                return;
                              }
                            }
                            controller.forceRebuild();
                            context.pop();
                          }
                        },
                        text: L10n.tr.confirmAndProceed,
                        backgroundColor: AppColor.greenText,
                        textColor: AppColor.bgColor,
                      ),
                      SizedBox(height: sizer.h(37)),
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

  //location bottom sheet
  static void showLocationbottomSheet(
    BuildContext context, {
    DeliveryStopType stopType = DeliveryStopType.pickup,
  }) {
    final DeliveryDashboardController controller =
        Get.find<DeliveryDashboardController>();
    final bool isPickup = stopType == DeliveryStopType.pickup;
    final String locationHintText =
        isPickup ? L10n.tr.pickUpLocation : L10n.tr.receiverLocation;
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();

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
                        CustomTextField(
                          labalFontWeight: FontWeight.w700,
                          labalText: L10n.tr.addLocation,
                          hintText: locationHintText,
                          controller:
                              isPickup
                                  ? controller.pickupLocationController.value
                                  : stopType == DeliveryStopType.drop2
                                  ? controller.dropOffLocationController2.value
                                  : controller.dropOffLocationController1.value,
                          prefixIcon: Icon(Icons.location_on_outlined),
                          validator:
                              (value) => Validator.nullValidator(
                                value,
                                message: L10n.tr.locationIsRequired,
                              ),
                        ),
                        SizedBox(height: sizer.h(605)),
                        SafeArea(
                          child: ReusableButton(
                            onTap: () {
                              if (formKey.currentState!.validate()) {
                                context.pop();
                              }
                            },
                            text: L10n.tr.confirmAndProceed,
                            backgroundColor: AppColor.greenText,
                            textColor: AppColor.bgColor,
                          ),
                        ),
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
