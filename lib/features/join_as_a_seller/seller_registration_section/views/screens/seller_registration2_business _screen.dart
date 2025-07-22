import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app/utils/components/buttons/textButton.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/customeTextField.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class SellerRegistration2BusinessScreen extends StatelessWidget {
  const SellerRegistration2BusinessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: AppColor.bgColor,
      appBar: SimpleAppbar(
        title: 'Seller registration',
        onTap: () => context.pop(),
        leadingIcon: const Icon(Icons.arrow_back),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.05),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: height * 0.03),

                MyMontserratText(
                  text: "Business Information",
                  fontSize: width * 0.05,
                  fontWeight: FontWeight.w700,
                  color: AppColor.textBlackColor,
                ),

                SizedBox(height: height * 0.03),

                // Business Name
                MyMontserratText(
                  text: "Business/Shop Name",
                  fontWeight: FontWeight.w600,
                  color: AppColor.black,
                  fontSize: width * 0.040,
                ),
                CustomTextField(
                  hintText: "Enter your name",
                  keyboardType: TextInputType.name,
                  fillColor: Colors.white,
                ),

                SizedBox(height: height * 0.015),

                // Business Type
                MyMontserratText(
                  text: "Business Type",
                  fontWeight: FontWeight.w600,
                  color: AppColor.black,
                  fontSize: width * 0.040,
                ),
                CustomTextField(
                  hintText: "Enter Business Type",
                  keyboardType: TextInputType.name,
                  fillColor: Colors.white,
                ),

                SizedBox(height: height * 0.015),

                // VAT Number
                MyMontserratText(
                  text: "Enter your 15-digit VAT registration number",
                  fontWeight: FontWeight.w600,
                  color: AppColor.black,
                  fontSize: width * 0.040,
                ),
                CustomTextField(
                  hintText: "VAT registration number",
                  keyboardType: TextInputType.number,
                  fillColor: Colors.white,
                ),

                SizedBox(height: height * 0.015),

                // City and Street
                Row(
                  children: [
                    Expanded(
                      child: CustomTextField(
                        labalText: "City",
                        hintText: "Enter City",
                        keyboardType: TextInputType.name,
                        fillColor: Colors.white,
                      ),
                    ),
                    SizedBox(width: width * 0.03),
                    Expanded(
                      child: CustomTextField(
                        labalText: "Street",
                        hintText: "Enter Street",
                        keyboardType: TextInputType.name,
                        fillColor: Colors.white,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: height * 0.015),

                // Post Code
                CustomTextField(
                  labalText: "Post Code",
                  hintText: "Enter Post Code",
                  keyboardType: TextInputType.text,
                  fillColor: Colors.white,
                ),

                SizedBox(height: height * 0.015),

                // Business Phone Number
                CustomTextField(
                  labalText: "Business Phone Number",
                  hintText: "Enter Business Phone Number",
                  keyboardType: TextInputType.phone,
                  fillColor: Colors.white,
                ),

                SizedBox(height: height * 0.02),
              ],
            ),
          ),
        ),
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
              context.pushNamed(RouteConstants.sellerregistration3);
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
