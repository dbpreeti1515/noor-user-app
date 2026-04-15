import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/customer_app/book_your_delivery/delivery_dashboard/controllers/delivery_dashboard_controller.dart';
import 'package:seer_app/features/customer_app/book_your_delivery/delivery_dashboard/views/widgets/vehicle_bottmsheet.dart';
import 'package:seer_app/features/customer_app/book_your_delivery/delivery_dashboard/views/widgets/vehicle_container.dart';
import 'package:seer_app/features/common/common_controllers/current_user_controller.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/features/customer_app/book_your_delivery/delivery_dashboard/views/widgets/home_bottomsheets.dart';
import 'package:seer_app/utils/components/shimmer/app_shimmer_effect.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/custom_textfield.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/enum.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

import 'package:seer_app/utils/components/app_bar/transparent_app_bar.dart';

class CustomerDeliveryDashboard extends StatelessWidget {
  CustomerDeliveryDashboard({super.key});

  final CurrentUserController controller = Get.find<CurrentUserController>();

  void showSelectVehicleBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      sheetAnimationStyle: AnimationStyle(
        duration: Duration(milliseconds: 500),
        reverseDuration: Duration(milliseconds: 500),
      ),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.8,
          minChildSize: 0.4,
          maxChildSize: 0.85,
          builder: (_, scrollController) {
            return SelectVehicleBottomSheet(scrollController: scrollController);
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    final DeliveryDashboardController deliveryController =
        Get.find<DeliveryDashboardController>();

    return Scaffold(
      backgroundColor: AppColor.bgColor,
      extendBodyBehindAppBar: true,
      resizeToAvoidBottomInset: false,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: Obx(() {
          final user = controller.userModel.value;

          return TransparentAppBar(
            profilePic: user?.profilePicture ?? '',
            walletIcon: true,
            walletTap: () {
              context.pushNamed(RouteConstants.customerWalletScreen);
            },
            showLocationIcon: false,
            title: user?.fullName ?? '',
            textColor: AppColor.white,
            iconColor: AppColor.white,
            containerColor: AppColor.primaryColor1.withAlpha(
              (.5 * 255).round(),
            ),
            profileIcon: false,
          );
        }),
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
                            deliveryController.rebuildTrigger.value;
                            return Column(
                              children: [
                                PickupDetailCard(
                                  label: L10n.tr.pickUp,
                                  pickupDetails:
                                      deliveryController
                                                  .senderNameController
                                                  .value
                                                  .text !=
                                              ''
                                          ? PickupDetails(
                                            name:
                                                deliveryController
                                                    .senderNameController
                                                    .value
                                                    .text,
                                            phone:
                                                deliveryController
                                                    .senderFullPhone
                                                    .value,
                                            address:
                                                deliveryController
                                                    .pickupLocationController
                                                    .value
                                                    .text,
                                            label: L10n.tr.pickUp,
                                          )
                                          : null,
                                  onTap:
                                      () =>
                                          HomeBottomSheets.showPickupBottomSheet(
                                            context,
                                            stopType: DeliveryStopType.pickup,
                                          ),
                                ),
                                SizedBox(height: sizer.h(7)),
                                PickupDetailCard(
                                  label: L10n.tr.dropOff,

                                  pickupDetails:
                                      deliveryController
                                                  .receiverNameController1
                                                  .value
                                                  .text !=
                                              ''
                                          ? PickupDetails(
                                            name:
                                                deliveryController
                                                    .receiverNameController1
                                                    .value
                                                    .text,
                                            phone:
                                                deliveryController
                                                    .receiverFullPhone1
                                                    .value,
                                            address:
                                                deliveryController
                                                    .dropOffLocationController1
                                                    .value
                                                    .text,
                                            label: L10n.tr.dropOff,
                                          )
                                          : null,
                                  onTap:
                                      () =>
                                          HomeBottomSheets.showPickupBottomSheet(
                                            context,
                                            stopType: DeliveryStopType.drop1,
                                          ),
                                ),
                                if (deliveryController
                                    .dropOffList
                                    .isNotEmpty) ...[
                                  SizedBox(height: sizer.h(7)),
                                  PickupDetailCard(
                                    label: L10n.tr.dropOff,
                                    pickupDetails:
                                        deliveryController
                                                    .receiverNameController2
                                                    .value
                                                    .text !=
                                                ''
                                            ? PickupDetails(
                                              name:
                                                  deliveryController
                                                      .receiverNameController2
                                                      .value
                                                      .text,
                                              phone:
                                                  deliveryController
                                                      .receiverFullPhone2
                                                      .value,
                                              address:
                                                  deliveryController
                                                      .dropOffLocationController2
                                                      .value
                                                      .text,
                                              label: L10n.tr.dropOff,
                                            )
                                            : null,
                                    onTap:
                                        () =>
                                            HomeBottomSheets.showPickupBottomSheet(
                                              context,
                                              stopType: DeliveryStopType.drop2,
                                            ),
                                    showRemoveIcon: true,
                                    onRemove: () {
                                      if (deliveryController
                                          .dropOffList
                                          .isNotEmpty) {
                                        deliveryController.removeDropOff(
                                          deliveryController.dropOffList.first,
                                        );
                                      }
                                    },
                                  ),
                                ],
                              ],
                            );
                          }),

                          SizedBox(height: sizer.h(18)),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Obx(() {
                                deliveryController.rebuildTrigger.value;
                                final isFormValid =
                                    deliveryController.isFormValid;
                                return Expanded(
                                  child: ReusableButton2(
                                    isEnable: isFormValid,
                                    onTap: () {
                                      deliveryController
                                          .validateAndNavigateToReview(context);
                                    },
                                    height: sizer.h(46),
                                    width: sizer.w(172),
                                    text: L10n.tr.confirm,
                                    textColor: AppColor.bgColor,
                                    borderRadius: 10,
                                  ),
                                );
                              }),

                              Obx(
                                () => Expanded(
                                  child: ReusableButton(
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
                                    backgroundColor: Colors.transparent,
                                  ),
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
                          fontSize: sizer.w(14),
                          color: AppColor.textColor,
                          fontWeight: FontWeight.w600,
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
                    if (deliveryController.isLoading.value) {
                      return SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: List.generate(3, (index) {
                            return Padding(
                              padding: EdgeInsets.only(right: sizer.w(10)),
                              child: SizedBox(
                                width: sizer.w(215),
                                child: AppShimerEffect.buildVehicleShimmer(
                                  context,
                                ),
                              ),
                            );
                          }),
                        ),
                      );
                    }
                    if (deliveryController.vehicleList.isEmpty) {
                      return Center(
                        child: MyMontserratText(
                          text: L10n.tr.noVehicleFound,
                          fontSize: sizer.w(14),
                          color: AppColor.textColor,
                          fontWeight: FontWeight.w600,
                        ),
                      );
                    }
                    if (deliveryController.isVehicleConfirmed.value) {
                      return const SelectedVehicleContainer();
                    }

                    return SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: List.generate(
                          deliveryController.vehicleList.length,
                          (index) {
                            final isSelected =
                                deliveryController
                                    .selectedMainVehicleIndex
                                    .value ==
                                index;

                            final vehicle =
                                deliveryController.vehicleList[index];

                            return GestureDetector(
                              onTap: () {
                                deliveryController.selectMainVehicle(index);
                                showSelectVehicleBottomSheet(context);
                              },
                              child: SizedBox(
                                width: sizer.w(215),
                                child: VehicleContainer(
                                  index: index,
                                  title: vehicle.name ?? '',
                                  image: vehicle.imagePath ?? '',
                                  isSelected: isSelected,
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    );
                  }),
                  SizedBox(height: sizer.h(18)),

                  /// ðŸ”¥ PREMIUM ERROR UI
                  Obx(() {
                    deliveryController.rebuildTrigger.value;

                    return AnimatedSwitcher(
                      duration: const Duration(milliseconds: 300),
                      child:
                          deliveryController.shouldShowVehicleWarning
                              ? Container(
                                key: const ValueKey("vehicle_error"),
                                padding: EdgeInsets.all(sizer.w(10)),
                                decoration: BoxDecoration(
                                  color: AppColor.redAlert.withOpacity(0.08),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.info_outline,
                                      color: AppColor.redAlert,
                                      size: sizer.w(16),
                                    ),
                                    SizedBox(width: sizer.w(6)),
                                    Expanded(
                                      child: MyMontserratText(
                                        text: L10n.tr.selectVehicleToContinue,
                                        fontSize: sizer.w(12),
                                        color: AppColor.redAlert,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              )
                              : const SizedBox.shrink(),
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
    ).animate().fade(delay: 100.ms).moveX(begin: 10, end: 0);
  }
}
