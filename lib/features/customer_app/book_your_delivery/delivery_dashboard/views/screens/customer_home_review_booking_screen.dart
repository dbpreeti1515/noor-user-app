import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/customer_app/book_your_delivery/bidding_section/controller/Customer_bidding_screen_controller.dart';
import 'package:seer_app/features/common/common_models/delivery_data_model.dart';
import 'package:seer_app/utils/components/common_component/delivery_detail_card.dart';
import 'package:seer_app/features/customer_app/book_your_delivery/delivery_dashboard/controllers/delivery_dashboard_controller.dart';
import 'package:seer_app/features/customer_app/book_your_delivery/delivery_dashboard/views/widgets/vehicle_container.dart';
import 'package:seer_app/utils/components/app_bar/simple_appbar.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/custom_textfield.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

class CustomerHomeReviewBookingScreen extends StatelessWidget {
  const CustomerHomeReviewBookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    final deliveryController = Get.find<DeliveryDashboardController>();

    Get.put(CustomerBiddingController());
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: AppColor.bgColor,
      appBar: SimpleAppbar(
        title: L10n.tr.reviewBooking,
        leadingWidth: sizer.w(21),
        leadingIcon: SvgPicture.asset(AppSvg.backIcon, height: sizer.w(24)),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: sizer.w(21)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: sizer.h(19)),
                  const SelectedVehicleContainer().animate().fade().slideY(
                    begin: -0.1,
                  ),

                  SizedBox(height: sizer.h(19)),
                  // Delivery Details
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(sizer.w(20)),
                    decoration: BoxDecoration(
                      color: AppColor.white,
                      borderRadius: BorderRadius.circular(sizer.w(10)),
                      border: Border.all(
                        color: AppColor.black.withAlpha((.05 * 255).round()),
                        width: 1,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withAlpha((0.02 * 255).round()),
                          blurRadius: 10,
                          spreadRadius: 0,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: DeliveryDetailCard(
                      items: [
                        DeliveryDetailItemData(
                          title: L10n.tr.pickUp,
                          address:
                              deliveryController
                                  .pickupLocationController
                                  .value
                                  .text,
                          iconPath: AppSvg.pickUp,
                          isPickUp: true,
                          senderName:
                              deliveryController
                                  .senderNameController
                                  .value
                                  .text,
                          phoneNumber:
                              deliveryController
                                  .senderPhoneController
                                  .value
                                  .nsn,
                          pickupDate:
                              deliveryController
                                  .pickupDateController
                                  .value
                                  .textEditingController
                                  .text,
                          pickupTime:
                              deliveryController
                                  .pickupTimeController
                                  .value
                                  .text,
                          initiallyExpanded: false,
                        ),
                        DeliveryDetailItemData(
                          title: L10n.tr.dropOff,
                          address:
                              deliveryController
                                  .dropOffLocationController1
                                  .value
                                  .text,
                          iconPath: AppSvg.dropOff,
                          isPickUp: false,
                          receiverName:
                              deliveryController
                                  .receiverNameController1
                                  .value
                                  .text,
                          receiverNumber:
                              deliveryController
                                  .receiverPhoneController1
                                  .value
                                  .nsn,
                          orderType:
                              deliveryController
                                  .orderTypeController1
                                  .value
                                  .text,
                          approximateWeight:
                              deliveryController.weightController1.value.text,
                          dimensions:
                              "${deliveryController.lengthController1.value.text} X ${deliveryController.widthController1.value.text} X ${deliveryController.heightController1.value.text}",
                          description:
                              deliveryController
                                  .descriptionController1
                                  .value
                                  .text,
                          initiallyExpanded: false,
                        ),
                        if (deliveryController.dropOffList.isNotEmpty &&
                            deliveryController.hasSecondDropOffDetails())
                          DeliveryDetailItemData(
                            title: L10n.tr.dropOff,
                            address:
                                deliveryController
                                    .dropOffLocationController2
                                    .value
                                    .text,
                            iconPath: AppSvg.dropOff,
                            isPickUp: false,
                            receiverName:
                                deliveryController
                                    .receiverNameController2
                                    .value
                                    .text,
                            receiverNumber:
                                deliveryController
                                    .receiverPhoneController2
                                    .value
                                    .nsn,
                            orderType:
                                deliveryController
                                    .orderTypeController2
                                    .value
                                    .text,
                            approximateWeight:
                                deliveryController.weightController2.value.text,
                            dimensions:
                                "${deliveryController.lengthController2.value.text} X ${deliveryController.widthController2.value.text} X ${deliveryController.heightController2.value.text}",
                            description:
                                deliveryController
                                    .descriptionController2
                                    .value
                                    .text,
                            initiallyExpanded: false,
                          ),
                      ],
                    ),
                  ).animate().fade(delay: 200.ms).slideY(begin: 0.1),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: EdgeInsets.only(
          left: sizer.w(21),
          right: sizer.w(21),
          bottom: MediaQuery.of(context).viewInsets.bottom + sizer.w(21),
          top: sizer.w(21),
        ),

        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MyMontserratText(
              text: L10n.tr.addBidAmount,
              color: AppColor.textBlackColor,
              fontSize: sizer.w(14),
              fontWeight: FontWeight.w600,
            ),
            Form(
              key: deliveryController.formKey,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    flex: 3,
                    child: Obx(() {
                      return CustomTextField(
                            controller:
                                deliveryController.bidAmountController.value,
                            hintText: L10n.tr.enterBidAmmount,
                            hintSize: sizer.w(14),
                            keyboardType: TextInputType.number,
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'Please enter a bid amount';
                              }
                              if (double.tryParse(value) == null) {
                                return 'Enter a valid number';
                              }
                              return null;
                            },
                          )
                          .animate(
                            target:
                                deliveryController.hasAmountError.value ? 1 : 0,
                          )
                          .shakeX(duration: 300.ms, hz: 4);
                    }),
                  ).animate().fade().slideX(begin: -0.1),
                  // SizedBox(width: sizer.w(10)),
                  // Expanded(
                  //   flex: 1,
                  //   child: Obx(() {
                  //     return Container(
                  //           padding: EdgeInsets.symmetric(
                  //             horizontal: sizer.w(8),
                  //           ),
                  //           decoration: BoxDecoration(
                  //             color: AppColor.white,
                  //             borderRadius: BorderRadius.circular(sizer.w(8)),
                  //             border: Border.all(
                  //               color:
                  //                   deliveryController.hasCurrencyError.value
                  //                       ? Colors.red
                  //                       : AppColor.textfieldColor,
                  //               width: 1.4,
                  //             ),
                  //           ),
                  //           child: DropdownButtonHideUnderline(
                  //             child: DropdownButton<String>(
                  //               value:
                  //                   deliveryController.selectedCurrency.value,
                  //               isExpanded: true,
                  //               icon: Icon(
                  //                 Icons.keyboard_arrow_down,
                  //                 color: AppColor.textGreyColor,
                  //                 size: sizer.w(20),
                  //               ),
                  //               items:
                  //                   deliveryController.currencyList.map((
                  //                     String value,
                  //                   ) {
                  //                     return DropdownMenuItem<String>(
                  //                       value: value,
                  //                       child: MyMontserratText(
                  //                         text: value,
                  //                         fontSize: sizer.w(13),
                  //                         fontWeight: FontWeight.w600,
                  //                         color: AppColor.textBlackColor,
                  //                       ),
                  //                     );
                  //                   }).toList(),
                  //               onChanged: (String? newValue) {
                  //                 if (newValue != null) {
                  //                   deliveryController.selectedCurrency.value =
                  //                       newValue;
                  //                   deliveryController.hasCurrencyError.value =
                  //                       false;
                  //                 }
                  //               },
                  //             ),
                  //           ),
                  //         )
                  //         .animate(
                  //           target:
                  //               deliveryController.hasCurrencyError.value
                  //                   ? 1
                  //                   : 0,
                  //         )
                  //         .shakeX(duration: 300.ms, hz: 4);
                  //   }),
                  // ).animate().fade().slideX(begin: 0.1),
                ],
              ),
            ),

            SizedBox(height: sizer.h(20)),

            Obx(() {
              return SafeArea(
                child: ReusableButton2(
                  onTap: () {
                    deliveryController.validateAndSubmit(context);
                  },
                  height: sizer.h(47),
                  width: sizer.w(430),
                  text: L10n.tr.createBid,
                  isLoading: deliveryController.isLoading.value,
                  textColor: AppColor.bgColor,
                  borderRadius: 10,
                ).animate().fade(delay: 400.ms).scaleXY(begin: 0.9, end: 1.0),
              );
            }),
          ],
        ),
      ),
    );
  }
}

class LabelValueRow extends StatelessWidget {
  final String label1;
  final String value1;
  final String label2;
  final String value2;
  final double fontSize;
  final double horizontalPadding;
  final double verticalpadding;

  const LabelValueRow({
    super.key,
    required this.label1,
    required this.value1,
    required this.label2,
    required this.value2,
    this.fontSize = 14.0,
    this.horizontalPadding = 20.0,
    this.verticalpadding = 20.0,
  });

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    final effectiveFontSize = fontSize == 14.0 ? sizer.w(14) : fontSize;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: horizontalPadding,
        vertical: verticalpadding,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MyMontserratText(
                  text: label1,
                  fontSize: effectiveFontSize,
                  fontWeight: FontWeight.w500,
                  color: AppColor.black,
                ),
                MyMontserratText(
                  text: value1,
                  fontSize: effectiveFontSize,
                  fontWeight: FontWeight.w500,
                  color: AppColor.textGreyColor,
                ),
              ],
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                MyMontserratText(
                  text: label2,
                  fontSize: effectiveFontSize,
                  fontWeight: FontWeight.w500,
                  color: AppColor.black,
                ),
                MyMontserratText(
                  text: value2,
                  fontSize: effectiveFontSize,
                  fontWeight: FontWeight.w400,
                  color: AppColor.textGreyColor,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
