import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:seer_app/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app/utils/components/buttons/textButton.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/customeTextField.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_strings.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class SellerRegistration4TaxScreen extends StatelessWidget {
  const SellerRegistration4TaxScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: SimpleAppbar(
        title: 'Seller registration',
        leadingIcon: Icon(Icons.arrow_back),
      ),
      body: Column(
        children: [
          MyMontserratText(
            textAlign: TextAlign.center,
            text: "Tax & Compliances",
            fontWeight: FontWeight.w600,
            color: AppColor.black,
            fontSize: width * 0.040,
          ),
          CustomTextField(
            labalText: "Tax Identification Number",
            // controller: controller.nameController,
            hintText: "Enter Business/Shop Name",
            keyboardType: TextInputType.name,

            // isPassword: controller.isObscure.value,
            fillColor: Colors.white,
            // validator: Validator.validateFullName,
          ),
          Expanded(
            child: GestureDetector(
              onTap: () {},
              child: RichText(
                textAlign: TextAlign.left,
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: AppStrings.agreeWith,
                      style: GoogleFonts.montserrat(
                        color: AppColor.textGreyColor,
                        fontSize: width * 0.035,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    TextSpan(
                      text: AppStrings.termsAndConditions,
                      style: GoogleFonts.montserrat(
                        color: AppColor.textBlackColor,
                        fontSize: width * 0.035,
                        fontWeight: FontWeight.w500,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.05,
            vertical: height * 0.02,
          ),
          child: ReusableButton(
            borderRadius: 6,
            onTap: () {
              context.go(AppRoutes.sellerBottomBar);
            },
            height: height * 0.06,
            width: width,
            text: "Next",
            backgroundColor: AppColor.primaryColor2,
            textColor: AppColor.primaryColor1,
          ),
        ),
      ),
    );
  }
}
