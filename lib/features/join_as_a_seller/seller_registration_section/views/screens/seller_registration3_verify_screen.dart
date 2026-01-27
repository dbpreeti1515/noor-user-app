// ignore_for_file: must_be_immutable

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/custom_text_field.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class SellerRegistration3VerifyScreen extends StatelessWidget {
  SellerRegistration3VerifyScreen({super.key});

  final images = <File>[].obs;

  Future<void> pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      images.add(File(pickedFile.path));
    }
  }

  void removeImage(int index) {
    images.removeAt(index);
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: AppColor.bgColor,
      appBar: SimpleAppbar(
        title: L10n.tr.sellerRegistration,
        leadingIcon: const Icon(Icons.arrow_back),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.05),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: height * 0.02),
              MyMontserratText(
                text: L10n.tr.identityVerification,
                fontWeight: FontWeight.w700,
                color: AppColor.textBlackColor,
                fontSize: width * 0.05,
              ),
              SizedBox(height: height * 0.03),

              /// National ID Field
              CustomTextField(
                labalText: L10n.tr.nationalId,
                hintText:
                    L10n
                        .tr
                        .enterYourName, // Or L10n.tr.enterNationalId if added
                fillColor: Colors.white,
                keyboardType: TextInputType.text,
              ),

              SizedBox(height: height * 0.03),

              /// Upload Image label
              MyMontserratText(
                text: L10n.tr.uploadImage,
                fontWeight: FontWeight.w600,
                color: AppColor.black,
                fontSize: width * 0.040,
              ),
              const SizedBox(height: 10),

              /// Image Picker / Preview
              Obx(
                () =>
                    images.isEmpty
                        ? GestureDetector(
                          onTap: pickImage,
                          child: Container(
                            width: width * 0.23,
                            height: width * 0.23,
                            decoration: BoxDecoration(
                              color: AppColor.white,
                              border: Border.all(
                                color: AppColor.textfieldColor,
                              ),
                              borderRadius: BorderRadius.circular(width * .04),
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
                            images.length,
                            (index) => Stack(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(
                                    width * .04,
                                  ),
                                  child: Image.file(
                                    images[index],
                                    width: width * 0.25,
                                    height: width * 0.25,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                Positioned(
                                  top: width * .001,
                                  right: width * .001,
                                  child: GestureDetector(
                                    onTap: () => removeImage(index),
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
                                        size: width * .05,
                                        color: AppColor.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          )..add(
                            GestureDetector(
                              onTap: pickImage,
                              child: Container(
                                width: width * 0.25,
                                height: width * 0.25,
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
              SizedBox(height: height * 0.05),

              ReusableButton(
                borderRadius: 6,
                onTap: () {
                  context.pushNamed(RouteConstants.sellerregistration4);
                },
                height: height * 0.06,
                width: width * .9,
                text: L10n.tr.next,
                backgroundColor: AppColor.primaryColor2,
                textColor: AppColor.primaryColor1,
              ),
            ],
          ),
        ),
      ),
      // bottomNavigationBar: SafeArea(
      //   child: Padding(
      //     padding: EdgeInsets.symmetric(
      //       horizontal: width * 0.05,
      //       vertical: height * 0.02,
      //     ),
      //     child: ReusableButton(
      //       borderRadius: 6,
      //       onTap: () {
      //         context.pushNamed(RouteConstants.sellerregistration4);
      //       },
      //       height: height * 0.06,
      //       width: width,
      //       text: "Next",
      //       backgroundColor: AppColor.primaryColor2,
      //       textColor: AppColor.primaryColor1,
      //     ),
      //   ),
      // ),
    );
  }
}
