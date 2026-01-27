import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/join_as_a_seller/seller_registration_section/controller/seller_reg2_controller.dart';
import 'package:seer_app/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/custom_dropdown.dart';
import 'package:seer_app/utils/components/textfields/custom_text_field.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class SellerRegistration2BusinessScreen extends StatelessWidget {
  SellerRegistration2BusinessScreen({super.key});
  final SellerReg2Controller controller = Get.put(SellerReg2Controller());
  final ExpandedDropdownController dropdownController = Get.put(
    ExpandedDropdownController(),
  );

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);

    return Scaffold(
      backgroundColor: AppColor.bgColor,
      appBar: SimpleAppbar(
        title: L10n.tr.sellerRegistration,
        leadingIcon: const Icon(Icons.arrow_back),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: sizer.w(21)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: sizer.h(28)),

                MyMontserratText(
                  text: L10n.tr.businessInformation,
                  fontSize: sizer.w(21),
                  fontWeight: FontWeight.w700,
                  color: AppColor.textBlackColor,
                ),

                SizedBox(height: sizer.h(28)),

                CustomTextField(
                  labalText: L10n.tr.businessShopName,
                  hintText: L10n.tr.enterYourName,
                  keyboardType: TextInputType.name,
                  fillColor: AppColor.white,
                ),

                SizedBox(height: sizer.h(14)),

                CustomExpandedDropdown(
                  // validator: (value) {
                  //   return null;
                  // },
                  title: L10n.tr.businessType,
                  controller: dropdownController,
                  buttonWidth: sizer.w(387),
                  buttonHeight: sizer.h(56),
                  listOfItems: controller.businessTypeOptions,
                ),

                SizedBox(height: sizer.h(14)),

                CustomTextField(
                  labalText: L10n.tr.enterVatRegistrationNumber,
                  hintText: L10n.tr.vatRegistrationNumber,
                  keyboardType: TextInputType.number,
                  fillColor: Colors.white,
                ),

                SizedBox(height: sizer.h(14)),

                Row(
                  children: [
                    Expanded(
                      child: CustomTextField(
                        labalText: L10n.tr.city,
                        hintText: L10n.tr.enterCity,
                        keyboardType: TextInputType.name,
                        fillColor: Colors.white,
                      ),
                    ),
                    SizedBox(width: sizer.w(13)),
                    Expanded(
                      child: CustomTextField(
                        labalText: L10n.tr.street,
                        hintText: L10n.tr.enterStreet,
                        keyboardType: TextInputType.name,
                        fillColor: Colors.white,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: sizer.h(14)),

                CustomTextField(
                  labalText: L10n.tr.postCode,
                  hintText: L10n.tr.enterPostCode,
                  keyboardType: TextInputType.text,
                  fillColor: Colors.white,
                ),

                SizedBox(height: sizer.h(14)),

                CustomTextField(
                  labalText: L10n.tr.businessPhoneNumber,
                  hintText: L10n.tr.enterBusinessPhoneNumber,
                  keyboardType: TextInputType.phone,
                  fillColor: Colors.white,
                ),

                SizedBox(height: sizer.h(18)),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: sizer.w(21),
            vertical: sizer.h(18),
          ),
          child: ReusableButton(
            borderRadius: 6,
            onTap: () {
              context.pushNamed(RouteConstants.sellerregistration3);
            },
            height: sizer.h(56),
            width: AppSizer.width,
            text: L10n.tr.next,
            backgroundColor: AppColor.primaryColor2,
            textColor: AppColor.primaryColor1,
          ),
        ),
      ),
    );
  }
}
