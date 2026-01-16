import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/features/book_your_delivery/delivery_dashboard/controllers/delivery_dashboard_controller.dart';
import 'package:seer_app/features/book_your_delivery/delivery_dashboard/views/widgets/vehicle_bottmsheet.dart';

import 'package:seer_app/features/book_your_delivery/delivery_dashboard/views/widgets/vehicle_container.dart';
import 'package:seer_app/utils/components/appbar/transparent_appbar.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';

import 'package:seer_app/features/book_your_delivery/delivery_dashboard/views/widgets/home_bottomsheets.dart';

import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/custom_text_field.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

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
    final mq = MediaQuery.of(context).size;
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
              height: mq.height * 0.46137,
              width: mq.width * 0.8000,
              fit: BoxFit.fill,
            ),
          ),

          Positioned.fill(
            top: mq.height * 0.11,
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: mq.width * .04),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: mq.height * .03),
                  Row(
                    children: [
                      MyMontserratText(
                        text: 'Book Your',
                        fontSize: mq.width * .04,
                        color: AppColor.bgColor,
                      ),
                      SizedBox(width: mq.width * .02),
                      MyMontserratText(
                        text: 'Delivery',
                        fontSize: mq.width * .04,
                        color: AppColor.texthighlight,
                      ),
                    ],
                  ),
                  SizedBox(height: mq.height * .01),
                  Card(
                    elevation: .3,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    color: AppColor.bgColor,
                    child: Padding(
                      padding: EdgeInsets.all(mq.width * .04),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Obx(() {
                            return Column(
                              children: [
                                PickupDetailCard(
                                  label: 'Pickup',
                                  pickupDetails: null,
                                  onTap:
                                      () =>
                                          HomeBottomSheets.showPickupBottomSheet(
                                            context,
                                          ),
                                ),
                                SizedBox(height: mq.height * .008),
                                PickupDetailCard(
                                  label: 'Drop-Off',
                                  pickupDetails: null,
                                  onTap:
                                      () =>
                                          HomeBottomSheets.showPickupBottomSheet(
                                            context,
                                          ),
                                ),
                                ...deliveryController.dropOffList.map((index) {
                                  return PickupDetailCard(
                                    label: 'Drop-Off',
                                    pickupDetails: null,
                                    onTap:
                                        () =>
                                            HomeBottomSheets.showPickupBottomSheet(
                                              context,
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

                          SizedBox(height: mq.height * .02),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Obx(() {
                                final isVehicleSelected =
                                    deliveryController
                                        .selectedMainVehicleIndex
                                        .value !=
                                    -1;
                                return ReusableButton2(
                                  isEnable: isVehicleSelected,
                                  onTap: () {
                                    context.pushNamed(
                                      RouteConstants.homeReviewBooking,
                                    );
                                  },
                                  height: mq.height * .05,
                                  width: mq.width * .40,
                                  text: 'Confirm',
                                  textColor: AppColor.bgColor,
                                  borderRadius: 10,
                                );
                              }),

                              Obx(
                                () =>
                                    deliveryController.dropOffList.isEmpty
                                        ? ReusableButton(
                                          iconData: Icons.add_circle_outlined,
                                          onTap: deliveryController.addDropOff,
                                          height: mq.height * .05,
                                          width: mq.width * .35,
                                          text: 'Add Stop',
                                          textColor: AppColor.greenText,
                                          borderRadius: 10,
                                          backgroundColor: Colors.transparent,
                                        )
                                        : ReusableButton(
                                          iconData: Icons.add_circle_outlined,
                                          onTap: deliveryController.addDropOff,
                                          height: mq.height * .05,
                                          width: mq.width * .35,
                                          text: 'Add Stop',
                                          textColor: AppColor.textfieldColor,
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
                  SizedBox(height: mq.height * .02),
                  MyMontserratText(
                    text: 'Available Vehicle',
                    fontSize: mq.width * .035,
                    color: AppColor.textColor,
                  ),
                  SizedBox(height: mq.height * .01),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: List.generate(vehicleList.length, (index) {
                        return Obx(() {
                          final isSelected =
                              deliveryController
                                  .selectedMainVehicleIndex
                                  .value ==
                              index;

                          return GestureDetector(
                            onTap: () {
                              deliveryController
                                  .selectedMainVehicleIndex
                                  .value = index;
                              showSelectVehicleBottomSheet(context);
                            },
                            child: SizedBox(
                              width: mq.width * 0.50,
                              child: VehicleContainer(
                                index: index,
                                title: vehicleList[index]['title']!,
                                image: vehicleList[index]['image']!,
                                isSelected: isSelected,
                              ),
                            ),
                          );
                        });
                      }),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: EdgeInsets.only(bottom: mq.height * .01),
              child: SvgPicture.asset(
                AppSvg.transparentBg,
                fit: BoxFit.contain,
              ),
            ),
          ),
          SizedBox(height: mq.height * .03),
        ],
      ),
    );
  }
}
