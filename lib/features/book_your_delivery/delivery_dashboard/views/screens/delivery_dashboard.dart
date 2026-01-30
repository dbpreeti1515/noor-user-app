import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/book_your_delivery/delivery_dashboard/controllers/delivery_dashboard_controller.dart';
import 'package:seer_app/features/book_your_delivery/delivery_dashboard/views/widgets/vehicle_bottmsheet.dart';

import 'package:seer_app/features/book_your_delivery/delivery_dashboard/views/widgets/vehicle_container.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';

import 'package:seer_app/features/book_your_delivery/delivery_dashboard/views/widgets/home_bottomsheets.dart';

import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/custom_text_field.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

import '../../../../../utils/components/appbar/transparent_appBar.dart';

class DeliveryDashboard extends StatelessWidget {
  const DeliveryDashboard({super.key});
  void showSelectVehicleBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => SelectVehicleBottomSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    final DeliveryDashboardController deliveryController = Get.put(
      DeliveryDashboardController(),
    );

    final List<Map<String, String>> vehicleList = [
      {'title': 'Tanker Truck', 'image': AppSvg.truck},
      {'title': 'Refrigerated Van', 'image': AppSvg.van},
      {'title': 'FlatBed Truck', 'image': AppSvg.truck},
      {'title': 'Box Truck', 'image': AppSvg.van},
    ];

    return Scaffold(
      backgroundColor: AppColor.bgColor,
      extendBodyBehindAppBar: true,
      resizeToAvoidBottomInset: false,
      appBar: TransparentAppBar(
        onTap: () {
          context.pushNamed(RouteConstants.profile);
        },
        profileIcon: false,
        walletIcon: true,
        walletTap: () {
          print('-----------wallet tap----------------');
          context.pushNamed(RouteConstants.walletScreen);
        },
        showLocationIcon: false,
        title: 'Abdullah Noor',
        textColor: AppColor.white,
        iconColor: AppColor.white,
        containerColor: AppColor.primaryColor1.withAlpha((.5 * 255).round()),
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: SvgPicture.asset(
              AppSvg.dDashboardBg,
              height: sizer.h(430),
              width: sizer.w(344),
              fit: BoxFit.fill,
            ),
          ),

          Positioned.fill(
            top: sizer.h(102),
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: sizer.w(17)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: sizer.h(28)),
                  Row(
                    children: [
                      MyMontserratText(
                        text: L10n.tr.bookYour,
                        fontSize: sizer.w(17),
                        color: AppColor.bgColor,
                      ),
                      SizedBox(width: sizer.w(8)),
                      MyMontserratText(
                        text: L10n.tr.delivery,
                        fontSize: sizer.w(17),
                        color: AppColor.texthighlight,
                      ),
                    ],
                  ),
                  SizedBox(height: sizer.h(9)),
                  Card(
                    elevation: .3,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    color: AppColor.bgColor,
                    child: Padding(
                      padding: EdgeInsets.all(sizer.w(17)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Obx(() {
                            return Column(
                              children: [
                                PickupDetailCard(
                                  label: L10n.tr.pickUp,
                                  pickupDetails: null,
                                  onTap:
                                      () =>
                                          HomeBottomSheets.showPickupBottomSheet(
                                            context,
                                          ),
                                ),
                                SizedBox(height: sizer.h(7)),
                                PickupDetailCard(
                                  label: L10n.tr.dropOff,

                                  pickupDetails: null,
                                  onTap:
                                      () =>
                                          HomeBottomSheets.showPickupBottomSheet(
                                            context,
                                            isDropOff: true,
                                          ),
                                ),
                                SizedBox(height: sizer.h(7)),
                                ...deliveryController.dropOffList.map((index) {
                                  return PickupDetailCard(
                                    label: L10n.tr.dropOff,
                                    pickupDetails: null,
                                    onTap:
                                        () =>
                                            HomeBottomSheets.showPickupBottomSheet(
                                              context,
                                              isDropOff: true,
                                            ),
                                    showRemoveIcon: true,
                                    onRemove: () {
                                      deliveryController.removeDropOff(index);
                                    },
                                  );
                                }),
                              ],
                            );
                          }),

                          SizedBox(height: sizer.h(18)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Obx(() {
                                final isVehicleSelected =
                                    deliveryController.isVehicleConfirmed.value;
                                return ReusableButton2(
                                  isEnable: isVehicleSelected,
                                  onTap: () {
                                    context.pushNamed(
                                      RouteConstants.homeReviewBooking,
                                    );
                                  },
                                  height: sizer.h(46),
                                  width: sizer.w(172),
                                  text: L10n.tr.confirm,
                                  textColor: AppColor.bgColor,
                                  borderRadius: 10,
                                );
                              }),

                              Obx(
                                () => ReusableButton(
                                  iconData: Icons.add_circle_outlined,
                                  onTap: deliveryController.addDropOff,
                                  height: sizer.h(46),
                                  width: sizer.w(150),
                                  text: L10n.tr.addStop,
                                  textColor:
                                      deliveryController.dropOffList.isEmpty
                                          ? AppColor.textColor
                                          : AppColor.textfieldColor,
                                  iconColor:
                                      deliveryController.dropOffList.isEmpty
                                          ? AppColor.greenText
                                          : AppColor.textfieldColor,
                                  borderRadius: 10,
                                  backgroundColor: Colors.transparent,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: sizer.h(18)),
                  Obx(() {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        MyMontserratText(
                          text: L10n.tr.availableVehicle,
                          fontSize: sizer.w(15),
                          color: AppColor.textColor,
                        ),
                        if (deliveryController.isVehicleConfirmed.value)
                          GestureDetector(
                            onTap: deliveryController.changeVehicle,
                            child: MyMontserratText(
                              text: L10n.tr.change,
                              fontSize: sizer.w(15),
                              color: AppColor.greenText,
                              fontWeight: FontWeight.w600,
                              textDecoration: TextDecoration.underline,
                            ),
                          ),
                      ],
                    );
                  }),
                  SizedBox(height: sizer.h(9)),
                  Obx(() {
                    if (deliveryController.isVehicleConfirmed.value) {
                      final mainIndex =
                          deliveryController.selectedMainVehicleIndex.value;

                      return Container(
                        padding: EdgeInsets.all(sizer.w(17)),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(15),
                          border: Border.all(color: Colors.grey.shade200),
                        ),
                        child: Row(
                          children: [
                            Container(
                              height: sizer.h(93),
                              width: sizer.w(129),
                              padding: EdgeInsets.all(sizer.w(8)),
                              decoration: BoxDecoration(
                                color: AppColor.textGreyColor.withAlpha(
                                  (.1 * 255).round(),
                                ),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: SvgPicture.asset(
                                vehicleList[mainIndex]['image']!,
                                fit: BoxFit.contain,
                              ),
                            ),
                            SizedBox(width: sizer.w(17)),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                MyMontserratText(
                                  text: "Short Trailer",
                                  fontSize: sizer.w(14),
                                  fontWeight: FontWeight.w600,
                                  color: AppColor.textColor,
                                ),
                                SizedBox(height: 4),
                                MyMontserratText(
                                  text: "Capacity : 25 Ton",
                                  fontSize: sizer.w(12),
                                  color: AppColor.textGreyColor,
                                  fontWeight: FontWeight.w500,
                                ),
                                MyMontserratText(
                                  text: "Size: 12m-12.5",
                                  fontSize: sizer.w(11),
                                  color: AppColor.textGreyColor,
                                  fontWeight: FontWeight.w500,
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    }

                    return SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: List.generate(vehicleList.length, (index) {
                          final isSelected =
                              deliveryController
                                  .selectedMainVehicleIndex
                                  .value ==
                              index;

                          return GestureDetector(
                            onTap: () {
                              deliveryController.selectMainVehicle(index);
                              showSelectVehicleBottomSheet(context);
                            },
                            child: SizedBox(
                              width: sizer.w(215),
                              child: VehicleContainer(
                                index: index,
                                title: vehicleList[index]['title']!,
                                image: vehicleList[index]['image']!,
                                isSelected: isSelected,
                              ),
                            ),
                          );
                        }),
                      ),
                    );
                  }),
                  SizedBox(height: sizer.h(18)),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Padding(
                      padding: EdgeInsets.only(bottom: sizer.h(9)),
                      child: SvgPicture.asset(
                        AppSvg.transparentBg,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
