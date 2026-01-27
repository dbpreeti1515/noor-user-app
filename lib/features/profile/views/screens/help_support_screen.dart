import 'package:flutter/material.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/custom_text_field.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:flutter_svg/svg.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    return Scaffold(
      appBar: SimpleAppbar(
        title: L10n.tr.helpSupport,
        leadingIcon: Icon(Icons.arrow_back),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: sizer.h(18)),
            SvgPicture.asset(
              AppSvg.helpSupportImage,
              height: sizer.h(356),
              width: sizer.w(356),
            ),
            SizedBox(height: sizer.h(18)),
            MyMontserratText(
              text: L10n.tr.howCanWeHelpYou,
              fontSize: sizer.w(21),
              fontWeight: FontWeight.w700,
              color: AppColor.textBlackColor,
            ),
            SizedBox(height: sizer.h(18)),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: sizer.w(21)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      SvgPicture.asset(
                        AppSvg.mailGreenIcon,
                        height: sizer.w(30),
                        width: sizer.w(21),
                      ),
                      SizedBox(width: sizer.w(9)),
                      MyMontserratText(
                        text: "support@gastaire.com",
                        fontSize: sizer.w(17),
                        fontWeight: FontWeight.w500,
                        color: AppColor.textGreyColor,
                      ),
                    ],
                  ),
                  SizedBox(height: sizer.h(18)),
                  MyMontserratText(
                    text: L10n.tr.writeUs,
                    fontSize: sizer.w(21),
                    fontWeight: FontWeight.w700,
                    color: AppColor.textBlackColor,
                  ),
                  SizedBox(height: sizer.h(18)),
                  CustomTextField(
                    controller: TextEditingController(),
                    hintText: L10n.tr.haveAnyQuery,
                    maxLines: 4,
                    keyboardType: TextInputType.multiline,
                    isNotesField: true,
                    fillColor: Colors.white,
                  ),
                  SizedBox(height: sizer.h(18)),

                  ReusableButton(
                    borderRadius: 5,
                    onTap: () {},
                    height: sizer.h(56),
                    width: double.infinity,
                    text: L10n.tr.submit,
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
