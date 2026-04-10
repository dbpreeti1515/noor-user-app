import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/customer_app/join_as_a_seller/seller_registration_section/views/widgets/seller_registration_appbar.dart';
import 'package:seer_app/features/customer_app/join_as_a_seller/seller_registration_section/controller/business_info_controller.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/image/single_image_picker_component.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/custom_textfield.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/routes/route_constant.dart';
import 'package:seer_app/utils/validators/validators.dart';

class SellerRegistration3VerifyScreen extends StatefulWidget {
  const SellerRegistration3VerifyScreen({super.key});

  @override
  State<SellerRegistration3VerifyScreen> createState() =>
      _SellerRegistration3VerifyScreenState();
}

class _SellerRegistration3VerifyScreenState
    extends State<SellerRegistration3VerifyScreen> {
  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    final sizer = AppSizer(context);
    final controller = Get.find<BusinessInfoController>();
    return Scaffold(
      backgroundColor: AppColor.bgColor,
      appBar: const SellerRegistrationAppbar(currentIndex: 1),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: sizer.w(21)),
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: sizer.h(18)),
                MyMontserratText(
                  text: L10n.tr.identityVerification,
                  color: AppColor.textBlackColor,
                  fontSize: sizer.w(20),
                  fontWeight: FontWeight.w600,
                ),
                SizedBox(height: sizer.h(28)),

                /// National ID Field
                CustomTextField(
                  controller: controller.nationalIdController,
                  labalText: L10n.tr.nationalId,
                  hintText: L10n.tr.enterYourName,
                  fillColor: Colors.white,
                  keyboardType: TextInputType.number,
                  validator: Validator.validateNationalId,
                ),

                SizedBox(height: sizer.h(28)),

                /// Upload Image Label
                MyMontserratText(
                  text: L10n.tr.uploadImage,
                  fontWeight: FontWeight.w600,
                  color: AppColor.black,
                  fontSize: sizer.w(17),
                ),

                SizedBox(height: sizer.h(10)),

                /// Image Picker with Validation
                // MultiImagePickerFormField(
                //   images: controller.identityImages,
                //   onPickImage: controller.pickImage,
                //   onRemoveImage: controller.removeImage,
                //   validator: (images) {
                //     if (images == null || images.isEmpty) {
                //       return L10n.tr.vtrUploadOneImage;
                //     }
                //     return null;
                //   },
                // ),
                SingleImagePickerFormField(
                  image: controller.identityImages,
                  onPickImage: controller.pickImage,
                  onRemoveImage: controller.removeImage,
                  validator: (image) {
                    if (image == null) {
                      return L10n.tr.pleaseUploadBusinessLogo;
                    }
                    return null;
                  },
                ),
                SizedBox(height: sizer.h(46)),

                ReusableButton(
                  onTap: () {
                    if (formKey.currentState!.validate()) {
                      context.pushNamed(RouteConstants.sellerregistration4);
                    }

                    // context.pushNamed(RouteConstants.sellerregistration4);
                  },

                  text: L10n.tr.next,
                  backgroundColor: AppColor.primaryColor2,
                  textColor: AppColor.primaryColor1,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
