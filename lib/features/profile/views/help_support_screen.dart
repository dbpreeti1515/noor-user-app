import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/utils/components/appbar/custom_app_bar.dart';
import 'package:seer_app/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app/utils/components/buttons/textButton.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/customeTextField.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_strings.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;
    return Scaffold(
      appBar: SimpleAppbar(
        title: AppStrings.helpSupport,
        onTap: () {
          context.pop();
        },
        leadingIcon: Icon(Icons.arrow_back),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: height * 0.02),
            SvgPicture.asset(
              AppSvg.helpSupportImage,
              height: height * 0.382,
              width: width * 0.83,
            ),
            SizedBox(height: height * 0.02),
            MyMontserratText(
              text: AppStrings.howCanWeHelpYou,
              fontSize: width * 0.05,
              fontWeight: FontWeight.w700,
              color: AppColor.textBlackColor,
            ),
            SizedBox(height: height * 0.02),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: width * 0.05),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      SvgPicture.asset(
                        AppSvg.mailGreenIcon,
                        height: width * 0.07,
                        width: width * 0.05,
                      ),
                      SizedBox(width: width * 0.02),
                      MyMontserratText(
                        text: "support@gastaire.com",
                        fontSize: width * 0.04,
                        fontWeight: FontWeight.w500,
                        color: AppColor.textGreyColor,
                      ),
                    ],
                  ),
                  SizedBox(height: height * 0.02),
                  MyMontserratText(
                    text: "Write Us:",
                    fontSize: width * 0.05,
                    fontWeight: FontWeight.w700,
                    color: AppColor.textBlackColor,
                  ),
                  SizedBox(height: height * 0.02),
                  CustomTextField(
                    hintText: "Have any query?",
                    maxLines: 5,
                    keyboardType: TextInputType.multiline,
                    isNotesField: true,
                    fillColor: Colors.white,
                  ),
                  SizedBox(height: height * 0.02),

                  ReusableButton(
                    borderRadius: 5,
                    onTap: () {},
                    height: height * 0.06,
                    width: width,
                    text: AppStrings.submit,
                    backgroundColor: AppColor.primaryColor2,
                    textColor: AppColor.primaryColor1,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
