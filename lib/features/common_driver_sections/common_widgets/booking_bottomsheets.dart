import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:seer_app/data/datasources/local/user_preference.dart';
import 'package:seer_app/features/common_driver_sections/common_controllers/common_booking_bottom_sheet_controller.dart';
import 'package:seer_app/features/common_driver_sections/common_controllers/common_booking_detail_controller.dart';
import 'package:seer_app/features/company_driver/booking_section/controllers/company_bookings_controller.dart';
import 'package:seer_app/features/single_driver/booking_section/controllers/single_bookings_controller.dart';
import 'package:seer_app/features/common_driver_sections/common_widgets/expandable_delivery_card.dart';
import 'package:seer_app/features/common_driver_sections/common_widgets/otp_verification_card.dart';
import 'package:seer_app/features/common_driver_sections/common_widgets/trip_container.dart';
import 'package:seer_app/features/single_driver/home_section/controllers/home_controller.dart';
import 'package:seer_app/utils/components/bottom_sheet/app_bottom_sheet.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_images.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/constants/enum.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class BookingBottomSheet extends StatelessWidget {
  final CommonBookingBottomSheetController controller = Get.put(
    CommonBookingBottomSheetController(),
  );

  BookingBottomSheet({super.key}) {
    try {
      final bookingsController = Get.find<CommonBookingDetailController>();
      if (bookingsController.bookingDetailData.value?.id != null) {
        controller.setBookingDetail(
          bookingsController.bookingDetailData.value!,
        );
      }
    } catch (e) {
      debugPrint("BookingBottomSheet: BookingsController not found");
    }
  }

  static bool isDrop = false;

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final detail = controller.bookingDetail.value;

      switch (controller.stage.value) {
        case BookingStage.arrivedAtPickup:
          return _buildArrivedCard(
            context,
            L10n.tr.pickUp,
            L10n.tr.dr_arrivedPickUp,
            AppSvg.pickUp,
            detail?.customerName ?? L10n.tr.dr_customer,
            detail?.customerPhoneNumber ?? "N/A",
            detail?.pickupLocation?.location ?? "N/A",
            detail?.customerProfilePicture,
          );

        case BookingStage.pickupDocsAttached:
          return _buildUploadCard(
            context,
            L10n.tr.dr_attachDocs,
            detail?.customerName ?? L10n.tr.dr_customer,
            detail?.customerPhoneNumber ?? "N/A",
            controller.pickUpImages,
            detail?.customerProfilePicture,
          );

        case BookingStage.verifyPickUpOtp:
          return OtpVerificationCard(
            key: const ValueKey('pickup_otp'),
            instruction: L10n.tr.dr_senderOtpNotice,
            controller: controller,
          );

        case BookingStage.selectDropDetail:
          return _buildSelectDropDetail(context);

        case BookingStage.arrivedAtDrop:
          final drop = controller.currentDropPoint;
          if (drop == null) {
            return const SizedBox();
          }
          return _buildArrivedCard(
            context,
            L10n.tr.dropOff,
            L10n.tr.dr_arrivedAtDrop,
            AppSvg.dropOff,
            drop.name,
            drop.phone,
            drop.address,
            null,
          );

        case BookingStage.dropDocsAttached:
          final drop = controller.currentDropPoint;
          if (drop == null) return const SizedBox();
          return _buildUploadCard(
            context,
            L10n.tr.dr_attachDocs,
            drop.name,
            drop.phone,
            controller.dropOffImages,
            null,
          );

        case BookingStage.verifyDropOtp:
          return OtpVerificationCard(
            key: ValueKey(
              'drop_otp_${controller.currentDropPoint?.originalIndex}',
            ),
            instruction: L10n.tr.dr_receiverOtpNotice,
            controller: controller,
          );

        case BookingStage.tripCompleted:
          return _buildTripCompleted(context);
      }
    });
  }

  Widget _buildArrivedCard(
    BuildContext context,
    String label,
    String buttonText,
    String icon,
    String name,
    String number,
    String address,
    String? imageUrl,
  ) {
    final sizer = AppSizer(context);
    return _baseContainer(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          CustumerCard(
            imageUrl: imageUrl ?? AppImages.profileDummy,
            name: name,
            number: number,
            trailingIcon: false,
          ),
          SizedBox(height: sizer.h(18.64)),
          Row(
            children: [
              SvgPicture.asset(icon, width: sizer.w(47.3)),
              SizedBox(width: sizer.w(10.75)),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MyMontserratText(
                      text: label,
                      fontSize: sizer.w(14.19),
                      fontWeight: FontWeight.w600,
                      color: AppColor.shelterBlack,
                    ),
                    SizedBox(height: sizer.w(4.3)),
                    MyMontserratText(
                      text: address,
                      color: AppColor.grey,
                      fontWeight: FontWeight.w500,
                      maxLines: 1,
                      fontSize: sizer.w(11.61),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: sizer.h(37.28)),
          SafeArea(
            child: Obx(
              () => ReusableButton2(
                onTap: () => controller.nextStage(context),
                text: buttonText,
                isLoading: controller.isLoading.value,
                textColor: AppColor.white,
                buttonColor: AppColor.greenText,
              ),
            ),
          ),
          SizedBox(height: sizer.h(32.62)),
        ],
      ),
    );
  }

  Widget _buildUploadCard(
    BuildContext context,
    String buttonText,
    String name,
    String number,
    List<File> targetList,
    String? imageUrl,
  ) {
    final sizer = AppSizer(context);

    return _baseContainer(
      ConstrainedBox(
        constraints: BoxConstraints(maxHeight: sizer.h(792.2)),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustumerCard(
                imageUrl: imageUrl ?? AppImages.profileDummy,
                name: name,
                number: number,
                trailingIcon: false,
              ),
              SizedBox(height: sizer.w(8.6)),
              Obx(
                () =>
                    targetList.isEmpty
                        ? GestureDetector(
                          onTap:
                              () => AppBottomSheet.showImageSourceBottomSheet(
                                context,
                                cameraTap: () {
                                  controller.pickImage(
                                    targetList,
                                    ImageSource.camera,
                                  );
                                },
                                galleryTap: () {
                                  controller.pickImage(
                                    targetList,
                                    ImageSource.gallery,
                                  );
                                },
                              ),
                          child: _addImagePlaceholder(sizer),
                        )
                        : Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: [
                            ...List.generate(
                              targetList.length,
                              (index) => _imageWithRemove(
                                targetList[index],
                                index,
                                (i) => controller.removeImage(targetList, i),
                                sizer,
                              ),
                            ),
                            GestureDetector(
                              onTap:
                                  () =>
                                      AppBottomSheet.showImageSourceBottomSheet(
                                        context,
                                        cameraTap: () {
                                          controller.pickImage(
                                            targetList,
                                            ImageSource.camera,
                                          );
                                        },
                                        galleryTap: () {
                                          controller.pickImage(
                                            targetList,
                                            ImageSource.gallery,
                                          );
                                        },
                                      ),
                              child: _addImagePlaceholder(sizer),
                            ),
                          ],
                        ),
              ),
              SizedBox(height: sizer.h(37.28)),
              Obx(
                () => SafeArea(
                  child: ReusableButton2(
                    onTap: () => controller.nextStage(context),
                    text: buttonText,
                    isLoading: controller.isLoading.value,
                    textColor: AppColor.white,
                  ),
                ),
              ),
              SizedBox(height: sizer.h(35)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSelectDropDetail(BuildContext context) {
    final sizer = AppSizer(context);
    return _baseContainer(
      Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          MyMontserratText(
            text: L10n.tr.dr_selectDeliveryAddress,
            fontSize: sizer.w(15.91),
            color: AppColor.greenText,
            fontWeight: FontWeight.w600,
          ),
          SizedBox(height: sizer.w(4.3)),
          MyMontserratText(
            text: L10n.tr.dr_selectAddressDesc,
            fontSize: sizer.w(13.76),
            color: AppColor.black,
            maxLines: 2,
            textAlign: TextAlign.center,
            fontWeight: FontWeight.w500,
          ),
          SizedBox(height: sizer.h(10)),
          Flexible(
            child: SingleChildScrollView(
              padding: EdgeInsets.only(bottom: sizer.h(15)),
              child: Obx(
                () => Column(
                  mainAxisSize: MainAxisSize.min,
                  children: List.generate(
                    controller.remainingDropPoints.length,
                    (index) {
                      final drop = controller.remainingDropPoints[index];
                      return GestureDetector(
                        onTap: () => controller.selectDrop(index),
                        child: Padding(
                          padding: EdgeInsets.only(top: sizer.h(8)),
                          child: ExpandableDeliveryCard(
                            title: L10n.tr.dropOff,
                            address: drop.address,
                            svgIconPath: AppSvg.dropOff,
                            isExpandable: false,
                            initiallyExpanded: true,
                            isSelected:
                                controller.selectedDropIndex.value == index,
                            receiverName: drop.name,
                            receiverNumber: drop.phone,
                            orderType: drop.orderType,
                            approximateWeight: drop.appxWeight,
                            dimensions: drop.lwh,
                            description: drop.description,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
          SafeArea(
            child: Obx(
              () => ReusableButton2(
                onTap: () => controller.nextStage(context),
                text: L10n.tr.dr_selectAndStartDelivery,
                textColor: AppColor.white,
                isEnable: controller.isDropSelected.value,
              ),
            ),
          ),
          SizedBox(height: sizer.h(35)),
        ],
      ),
    );
  }

  Widget _buildTripCompleted(BuildContext context) {
    final sizer = AppSizer(context);
    final UserPreferences prefs = UserPreferences();
    final String? role = prefs.getRoleSync();
    return _baseContainer(
      Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: sizer.w(40.85),
            height: sizer.w(40.85),
            child: SvgPicture.asset(AppSvg.snackBarIcon, fit: BoxFit.cover),
          ),
          SizedBox(height: sizer.h(18.64)),
          MyMontserratText(
            text: L10n.tr.dr_tripCompleted,
            fontSize: sizer.w(19.78),
            color: AppColor.greenText,
            fontWeight: FontWeight.bold,
            textAlign: TextAlign.center,
          ),
          SizedBox(height: sizer.w(4.3)),
          MyMontserratText(
            text: L10n.tr.dr_tripCompletedDesc,
            fontSize: sizer.w(13.76),
            color: AppColor.sheltenGrey,
            fontWeight: FontWeight.w400,
            textAlign: TextAlign.center,
            maxLines: 2,
          ),
          SizedBox(height: sizer.h(27.96)),
          SafeArea(
            child: ReusableButton2(
              width: sizer.w(365.5),
              onTap:
                  role == UserType.driver.name
                      ? () {
                        final homeController = Get.find<HomeController>();
                        final bookingController = Get.put(
                          SingleBookingsController(),
                        );
                        bookingController.getScheduleTrips(isRefresh: true);
                        homeController.hasShownNoBidSheet = false;
                        context.goNamed(RouteConstants.driverbottomBar);
                      }
                      : () {
                        final bookingController = Get.put(
                          CompanyBookingsController(),
                        );
                        bookingController.getScheduleTrips(isRefresh: true);
                        context.goNamed(RouteConstants.companybottomBar);
                      },
              text: L10n.tr.dr_returnToHome,
              textColor: AppColor.white,
              isEnable: true,
            ),
          ),
          SizedBox(height: sizer.h(35)),
        ],
      ),
    );
  }

  Widget _baseContainer(Widget child) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
      ),
      child: child,
    );
  }

  Widget _addImagePlaceholder(AppSizer sizer) {
    return Container(
      width: sizer.w(107.5),
      height: sizer.w(107.5),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade400),
        borderRadius: BorderRadius.circular(10),
      ),
      child: SvgPicture.asset(AppSvg.addIcon, fit: BoxFit.scaleDown),
    );
  }

  Widget _imageWithRemove(
    File image,
    int index,
    Function(int) onRemove,
    AppSizer sizer,
  ) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(sizer.w(17.2)),
          child: Image.file(
            image,
            width: sizer.w(107.5),
            height: sizer.w(107.5),
            fit: BoxFit.cover,
          ),
        ),
        Positioned(
          top: sizer.w(0.43),
          right: sizer.w(0.43),
          child: GestureDetector(
            onTap: () => onRemove(index),
            child: Container(
              decoration: BoxDecoration(
                color: AppColor.black.withAlpha((.5 * 255).round()),
                shape: BoxShape.circle,
              ),
              padding: const EdgeInsets.all(4),
              child: Icon(
                Icons.close,
                size: sizer.w(21.5),
                color: AppColor.white,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
