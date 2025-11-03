import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/features/authentication/controller/forgot_password_controller.dart';
import 'package:seer_app/utils/components/buttons/textbutton.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/customeTextField.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/routes/route_constant.dart';
import 'package:seer_app/utils/validators/validators.dart';

class ForgotPassScreen extends StatelessWidget {
  ForgotPassScreen({super.key});
  final ForgotPasswordController controller = Get.put(
    ForgotPasswordController(),
  );
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;
    return Scaffold(
      backgroundColor: AppColor.primaryColor1,
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.05,
          vertical: height * 0.01,
        ),
        child: SingleChildScrollView(
          child: Form(
            key: controller.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: height * 0.08),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: () {
                        context.pop();
                      },
                      child: SvgPicture.asset(
                        AppSvg.backbutton,
                        height: height * 0.013,
                        width: width * 0.014,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: height * 0.02),
                MyMontserratText(
                  text: "Forgot Your Password?",
                  fontSize: width * 0.065,
                  fontWeight: FontWeight.w700,
                  color: AppColor.primaryColor2,
                ),
                SizedBox(height: height * 0.005),
                MyMontserratText(
                  text:
                      "We've got you covered. Enter your registered email to reset your password. We will send an OTP code to your email for the next steps.",
                  fontSize: width * 0.035,
                  maxLines: 5,
                  fontWeight: FontWeight.w500,
                  color: AppColor.textGreyColor,
                ),
                SizedBox(height: height * 0.02),
                MyMontserratText(
                  textAlign: TextAlign.center,
                  text: "Contact Phone Number",
                  fontWeight: FontWeight.w600,
                  color: AppColor.textBlackColor,
                  fontSize: width * 0.037,
                ),
                // SizedBox(height: height * 0.01),
                CustomTextField(
                  validator: Validator.validateContactNo,
                  textFieldHeight: width * .14,
                  borderRadius: width * .03,
                  controller: controller.phoneController,
                  hintText: "Enter user full name",
                  keyboardType: TextInputType.phone,
                  prefixIcon: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: width * 0.02,
                      vertical: height * 0.02,
                    ),
                    child: SvgPicture.asset(
                      AppSvg.call,
                      height: height * 0.03,
                      width: width * 0.01,
                    ),
                  ),
                  fillColor: Colors.white,
                ),
                SizedBox(height: height * 0.45),
                ReusableButton(
                  borderRadius: 10.0,
                  onTap: () {
                    // if (controller.formKey.currentState!.validate()) {
                    //   context.pushNamed(RouteConstants.forgetOtpVerification);
                    // }
                    context.pushNamed(RouteConstants.forgetOtpVerification);
                  },
                  height: height * 0.05,
                  width: width,
                  text: "Get OTP",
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
