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
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class SellerRegistration4TaxScreen extends StatelessWidget {
  SellerRegistration4TaxScreen({super.key});
  final SellerReg4Controller controller = Get.put(SellerReg4Controller());

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    return Scaffold(
      appBar: SimpleAppbar(
        title: L10n.tr.sellerRegistration,
        leadingIcon: Icon(Icons.arrow_back),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: sizer.w(21)),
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
                labalheight: sizer.w(21),
                labalFontWeight: FontWeight.w600,
                labalText: L10n.tr.taxIdentificationNumber,
                hintText: L10n.tr.enterTaxIdentificationNumber,
                keyboardType: TextInputType.name,
                fillColor: AppColor.white,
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
                borderRadius: 6,
                onTap: () {
                  context.pushNamed(RouteConstants.sellerBottomBar);
                },
                height: sizer.h(56),
                width: sizer.w(387),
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
