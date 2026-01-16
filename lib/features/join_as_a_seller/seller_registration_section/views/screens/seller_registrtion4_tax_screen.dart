import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/join_as_a_seller/seller_registration_section/controller/seller_reg4_controller.dart';
import 'package:seer_app/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/custom_text_field.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class SellerRegistration4TaxScreen extends StatelessWidget {
  SellerRegistration4TaxScreen({super.key});
  final SellerReg4Controller controller = Get.put(SellerReg4Controller());

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: SimpleAppbar(
        title: L10n.tr.sellerRegistration,
        leadingIcon: Icon(Icons.arrow_back),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: width * 0.05),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: height * 0.02),
              MyMontserratText(
                textAlign: TextAlign.center,
                text: L10n.tr.taxAndCompliances,
                fontWeight: FontWeight.w600,
                color: AppColor.black,
                fontSize: width * 0.046,
              ),
              SizedBox(height: width * 0.07),

              CustomTextField(
                
                labalheight: width * .05,
                labalFontWeight: FontWeight.w600,
                labalText: L10n.tr.taxIdentificationNumber,
                hintText: L10n.tr.enterTaxIdentificationNumber,
                keyboardType: TextInputType.name,
                fillColor: AppColor.white,
              ),
              SizedBox(height: height * 0.02),
              Row(
                children: [
                  Obx(() {
                    return GestureDetector(
                      onTap: controller.toggleCheckbox,
                      child: SvgPicture.asset(
                        controller.isChecked.value
                            ? AppSvg.checkboxclick
                            : AppSvg.checkboxempty,
                        height: height * 0.03,
                        width: height * 0.03,
                      ),
                    );
                  }),
                  SizedBox(width: width * .02),
                  MyMontserratText(
                    text: L10n.tr.agreeWith,
                    color: AppColor.textGreyColor,
                    fontSize: width * 0.035,
                    fontWeight: FontWeight.w500,
                  ),
                  SizedBox(width: width * .01),
                  MyMontserratText(
                    text: L10n.tr.termsAndConditions,
                    color: AppColor.textColor,
                    fontSize: width * 0.035,
                    fontWeight: FontWeight.w500,
                    textDecoration: TextDecoration.underline,
                  ),
                ],
              ),
              SizedBox(height: width * 0.05),
              ReusableButton(
                borderRadius: 6,
                onTap: () {
                  context.pushNamed(RouteConstants.sellerBottomBar);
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
      //         context.go(AppRoutes.sellerBottomBar);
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
