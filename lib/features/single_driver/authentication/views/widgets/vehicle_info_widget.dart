import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get_state_manager/get_state_manager.dart';
import 'package:image_picker/image_picker.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/single_driver/authentication/controller/vehicle_info_controller.dart';
import 'package:seer_app/utils/components/bottom_sheet/app_bottom_sheet.dart';
import 'package:seer_app/utils/components/dropdown/custom_dropdown.dart';
import 'package:seer_app/utils/components/image/single_image_picker_component.dart';
import 'package:seer_app/utils/components/textfields/custom_textfield.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/validators/validators.dart';

class VehicleInfoWidget extends StatelessWidget {
  final VehicleInfoController controller;
  final AppSizer sizer;

  const VehicleInfoWidget({
    super.key,
    required this.controller,
    required this.sizer,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(sizer.w(12.9)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomExpandedDropdown(buttonWidth: sizer.w(343), 
              title: L10n.tr.sd_vehicleType,
              controller: controller.vehicleTypeController,
              
              buttonHeight: sizer.h(50),
              listOfItems: controller.vehicleTypeList,
              validator: (value) {
                return Validator.nullValidator(
                  value,
                  message: L10n.tr.sd_vtrVehicleTypeRequired,
                );
              },
            ),
            SizedBox(height: sizer.h(12)),
            Obx(() {
              return controller.vehicleTypeController.valueSelected.value == ""
                  ? SizedBox.shrink()
                  : CustomExpandedDropdown(buttonWidth: sizer.w(343), 
                    title: L10n.tr.sd_subVehicleType,
                    controller: controller.subVehicleTypeController,
                    
                    buttonHeight: sizer.h(50),
                    listOfItems: controller.subVehicleTypeList,
                    validator: (value) {
                      return Validator.nullValidator(
                        value,
                        message: L10n.tr.sd_vtrSubVehicleTypeRequired,
                      );
                    },
                  );
            }),

            Obx(() {
              return controller.vehicleTypeController.valueSelected.value == ""
                  ? SizedBox.shrink()
                  : SizedBox(height: sizer.h(12));
            }),
            CustomTextField(
              labalText: L10n.tr.sd_vehicleNumber,
              controller: controller.vehicleNumberController,
              hintText: L10n.tr.sd_enterVehicleNumber,
              keyboardType: TextInputType.text,
              prefixIcon: SvgPicture.asset(
                AppSvg.truck,
                height: sizer.h(27.96),
                
                fit: BoxFit.scaleDown,
              ),
              fillColor: Colors.white,
              borderRadius: sizer.w(12.9),
              validator: (value) {
                return Validator.nullValidator(
                  value,
                  message: L10n.tr.sd_vtrVehicleNumberRequired,
                );
              },
            ),
            SizedBox(height: sizer.h(12)),

            CustomTextField(
              labalText: L10n.tr.sd_vehicleRegistrationNumber,
              controller: controller.vehicleRegistrationNumberController,
              hintText: L10n.tr.sd_enterVehicleRegistrationNumber,
              keyboardType: TextInputType.text,
              prefixIcon: SvgPicture.asset(
                AppSvg.orderIcon,
                height: sizer.h(27.96),
                
                fit: BoxFit.scaleDown,
              ),
              fillColor: Colors.white,
              borderRadius: sizer.w(12.9),
              validator: (value) {
                return Validator.nullValidator(
                  value,
                  message: L10n.tr.sd_vtrVehicleRegNumberRequired,
                );
              },
            ),
            SizedBox(height: sizer.h(12)),

            CustomTextField(
              labalText: L10n.tr.sd_drivingLicenseNumber,
              controller: controller.drivingLicenseNumberController,
              hintText: L10n.tr.sd_enterDrivingLicenseNumber,
              keyboardType: TextInputType.text,
              prefixIcon: SvgPicture.asset(
                AppSvg.emptyBid,
                height: sizer.h(27.96),
                
                fit: BoxFit.scaleDown,
              ),
              fillColor: Colors.white,
              borderRadius: sizer.w(12.9),
              validator: (value) {
                return Validator.nullValidator(
                  value,
                  message: L10n.tr.sd_vtrDrivingLicenseRequired,
                );
              },
            ),
            SizedBox(height: sizer.h(12)),

            CustomTextField(
              labalText: L10n.tr.sd_vehicleInsuranceNumber,
              controller: controller.vehicleInsuranceNumberController,
              hintText: L10n.tr.sd_enterVehicleInsuranceNumber,
              keyboardType: TextInputType.text,
              prefixIcon: SvgPicture.asset(
                AppSvg.lockIcon,
                height: sizer.h(27.96),
                
                fit: BoxFit.scaleDown,
              ),
              fillColor: Colors.white,
              borderRadius: sizer.w(12.9),
              validator: (value) {
                return Validator.nullValidator(
                  value,
                  message: L10n.tr.sd_vtrVehicleInsuranceRequired,
                );
              },
            ),
            SizedBox(height: sizer.h(20)),
            MyMontserratText(
              text: L10n.tr.sd_vehiclePhotos,
              fontSize: sizer.w(16),
              fontWeight: FontWeight.w700,
              color: AppColor.primaryColor2,
            ),
            // Vehicle Photos Section
            SingleImagePickerFormField(
              image: controller.vehiclePhotos,
              imageUrl: controller.vehiclePhotosUrl.value,
              onPickImage: () async {
                await AppBottomSheet.showImageSourceBottomSheet(
                  context,
                  cameraTap: () {
                    controller.pickvehiclePhotos(ImageSource.camera);
                  },
                  galleryTap: () {
                    controller.pickvehiclePhotos(ImageSource.gallery);
                  },
                );
              },
              onRemoveImage: controller.removeVehiclePhoto,
              validator: (image) {
                if (image == null) {
                  return '';
                }
                return null;
              },
            ),

            // License Photos Section
            MyMontserratText(
              text: L10n.tr.sd_uploadLicensePhoto,
              fontSize: sizer.w(16),
              fontWeight: FontWeight.w700,
              color: AppColor.primaryColor2,
            ),
            SizedBox(height: sizer.h(5)),

            Row(
              children: [
                Expanded(
                  child: SingleImagePickerFormField(
                    labalText: L10n.tr.sd_licensePhotoFront,
                    image: controller.licensePhotoFront,
                    onPickImage: () async {
                      await AppBottomSheet.showImageSourceBottomSheet(
                        context,
                        cameraTap: () {
                          controller.pickLicensePhotoFront(ImageSource.camera);
                        },
                        galleryTap: () {
                          controller.pickLicensePhotoFront(ImageSource.gallery);
                        },
                      );
                    },
                    onRemoveImage: controller.removeLicensePhotoFront,
                    
                    validator: (image) {
                      if (image == null) {
                        return '';
                      }
                      return null;
                    },
                  ),
                ),
                SizedBox(width: sizer.w(10)),
                Expanded(
                  child: SingleImagePickerFormField(
                    labalText: L10n.tr.sd_licensePhotoBack,
                    image: controller.licensePhotoBack,
                    onPickImage: () async {
                      await AppBottomSheet.showImageSourceBottomSheet(
                        context,
                        cameraTap: () {
                          controller.pickLicensePhotoBack(ImageSource.camera);
                        },
                        galleryTap: () {
                          controller.pickLicensePhotoBack(ImageSource.gallery);
                        },
                      );
                    },
                    onRemoveImage: controller.removeLicensePhotoBack,
                    
                    validator: (image) {
                      if (image == null) {
                        return '';
                      }
                      return null;
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}






















