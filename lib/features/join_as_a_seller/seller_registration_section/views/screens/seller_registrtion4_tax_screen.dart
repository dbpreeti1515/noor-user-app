import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/join_as_a_seller/seller_registration_section/views/widgets/seller_registration_appbar.dart';
import 'package:seer_app/features/join_as_a_seller/seller_registration_section/controller/edit_business_info_controller.dart';
import 'package:seer_app/features/join_as_a_seller/seller_registration_section/controller/seller_reg1_controller.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/custom_text_field.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/validators/validators.dart';

class SellerRegistration4TaxScreen extends StatefulWidget {
  const SellerRegistration4TaxScreen({super.key});

  @override
  State<SellerRegistration4TaxScreen> createState() =>
      _SellerRegistration4TaxScreenState();
}

class _SellerRegistration4TaxScreenState
    extends State<SellerRegistration4TaxScreen> {
  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    final sizer = AppSizer(context);
    final controller = Get.find<EditBusinessInfoController>();
    final reg1Controller = Get.find<SellerReg1Controller>();
    return Scaffold(
      appBar: const SellerRegistrationAppbar(currentIndex: 2),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: sizer.w(21)),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: sizer.h(18)),
                MyMontserratText(
                  textAlign: TextAlign.center,
                  text: L10n.tr.taxAndCompliances,
                  fontWeight: FontWeight.w600,
                  color: AppColor.black,
                  fontSize: sizer.w(20),
                ),
                SizedBox(height: sizer.w(30)),

                CustomTextField(
                  controller: controller.taxIdentificationNumberController,
                  labalheight: sizer.w(21),
                  labalFontWeight: FontWeight.w600,
                  labalText: L10n.tr.taxIdentificationNumber,
                  hintText: L10n.tr.enterTaxIdentificationNumber,
                  keyboardType: TextInputType.name,
                  fillColor: AppColor.white,
                  validator: Validator.validateTaxId,
                ),
                SizedBox(height: sizer.h(18)),
                Row(
                  children: [
                    Obx(() {
                      return GestureDetector(
                        onTap: controller.toggleCheckbox,
                        child: SvgPicture.asset(
                          controller.isChecked.value
                              ? AppSvg.checkboxclick
                              : AppSvg.checkboxempty,
                          height: sizer.h(28),
                          width: sizer.h(28),
                        ),
                      );
                    }),
                    SizedBox(width: sizer.w(9)),
                    MyMontserratText(
                      text: L10n.tr.agreeWith,
                      color: AppColor.textGreyColor,
                      fontSize: sizer.w(15),
                      fontWeight: FontWeight.w500,
                    ),
                    SizedBox(width: sizer.w(4)),
                    MyMontserratText(
                      text: L10n.tr.termsAndConditions,
                      color: AppColor.textColor,
                      fontSize: sizer.w(15),
                      fontWeight: FontWeight.w500,
                      textDecoration: TextDecoration.underline,
                    ),
                  ],
                ),
                SizedBox(height: sizer.w(21)),
                ReusableButton(
                  onTap: () {
                    if (formKey.currentState!.validate()) {
                      if (controller.isChecked.value == true) {
                        reg1Controller.submitSellerRegistration(context);
                      } else {
                        Fluttertoast.showToast(msg: L10n.tr.acceptTerms);
                      }
                    }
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
