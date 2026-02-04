// ignore_for_file: must_be_immutable
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/join_as_a_seller/seller_registration_section/views/widgets/seller_registration_appbar.dart';
import 'package:seer_app/features/profile/controller/edit_business_info_controller.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/custom_text_field.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class SellerRegistration3VerifyScreen extends StatelessWidget {
  const SellerRegistration3VerifyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    final controller = Get.find<EditBusinessInfoController>();
    return Scaffold(
      backgroundColor: AppColor.bgColor,
      appBar: const SellerRegistrationAppbar(currentIndex: 2),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: sizer.w(21)),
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
                hintText:
                    L10n
                        .tr
                        .enterYourName, // Or L10n.tr.enterNationalId if added
                fillColor: Colors.white,
                keyboardType: TextInputType.text,
              ),

              SizedBox(height: sizer.h(28)),

              /// Upload Image label
              MyMontserratText(
                text: L10n.tr.uploadImage,
                fontWeight: FontWeight.w600,
                color: AppColor.black,
                fontSize: sizer.w(17),
              ),
              const SizedBox(height: 10),

              /// Image Picker / Preview
              Obx(
                () =>
                    controller.images.isEmpty
                        ? GestureDetector(
                          onTap: controller.pickImage,
                          child: Container(
                            width: sizer.w(99),
                            height: sizer.w(99),
                            decoration: BoxDecoration(
                              color: AppColor.white,
                              border: Border.all(
                                color: AppColor.textfieldColor,
                              ),
                              borderRadius: BorderRadius.circular(sizer.w(17)),
                            ),
                            child: SvgPicture.asset(
                              AppSvg.addIcon,
                              fit: BoxFit.scaleDown,
                            ),
                          ),
                        )
                        : Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: List.generate(
                            controller.images.length,
                            (index) => Stack(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(
                                    sizer.w(17),
                                  ),
                                  child: Image.file(
                                    controller.images[index],
                                    width: sizer.w(107),
                                    height: sizer.w(107),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                Positioned(
                                  top: sizer.w(1),
                                  right: sizer.w(1),
                                  child: GestureDetector(
                                    onTap: () => controller.removeImage(index),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: AppColor.black.withAlpha(
                                          (.5 * 255).round(),
                                        ),
                                        shape: BoxShape.circle,
                                      ),
                                      padding: const EdgeInsets.all(4),
                                      child: Icon(
                                        Icons.close,
                                        size: sizer.w(21),
                                        color: AppColor.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          )..add(
                            GestureDetector(
                              onTap: controller.pickImage,
                              child: Container(
                                width: sizer.w(107),
                                height: sizer.w(107),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  border: Border.all(
                                    color: Colors.grey.shade400,
                                  ),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: SvgPicture.asset(
                                  AppSvg.addIcon,
                                  fit: BoxFit.scaleDown,
                                ),
                              ),
                            ),
                          ),
                        ),
              ),
              SizedBox(height: sizer.h(46)),

              ReusableButton(
                onTap: () {
                  context.pushNamed(RouteConstants.sellerregistration4);
                },

                text: L10n.tr.next,
                backgroundColor: AppColor.primaryColor2,
                textColor: AppColor.primaryColor1,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
