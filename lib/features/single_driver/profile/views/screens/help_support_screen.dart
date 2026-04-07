import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:seer_app/features/single_driver/profile/controller/help_support_controller.dart';
import 'package:seer_app/utils/components/app_bar/simple_appbar.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/custom_textfield.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/validators/validators.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(HelpSupportController());
    final formKey = GlobalKey<FormState>();
    final sizer = AppSizer(context);
    return Scaffold(
      appBar: SimpleAppbar(
        title: L10n.tr.sd_helpSupport,
        leadingIcon: Icon(Icons.arrow_back),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: sizer.h(18.64)),
            SvgPicture.asset(
              AppSvg.helpSupportImage,
              height: sizer.h(356),
              width: sizer.w(357),
            ),
            SizedBox(height: sizer.h(18.64)),
            MyMontserratText(
              text: L10n.tr.sd_howCanWeHelpYou,
              fontSize: sizer.w(17.63),
              fontWeight: FontWeight.w700,
              color: AppColor.black,
              
            ),
            SizedBox(height: sizer.h(18.64)),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: sizer.w(21.5)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      SvgPicture.asset(
                        AppSvg.mailGreenIcon,
                        height: sizer.w(30.1),
                        width: sizer.w(21.5),
                      ),
                      SizedBox(width: sizer.w(8.6)),
                      MyMontserratText(
                        text: "support@gastaire.com",
                        fontSize: sizer.w(17.2),
                        fontWeight: FontWeight.w500,
                        color: AppColor.mainBlack,
                      ),
                    ],
                  ),
                  SizedBox(height: sizer.h(18.64)),
                  MyMontserratText(
                    text: L10n.tr.sd_writeUs,
                    fontSize: sizer.w(19.78),
                    fontWeight: FontWeight.w700,
                    color: AppColor.textBlackColor,
                  ),
                  SizedBox(height: sizer.h(9.32)),
                  Form(
                    key: formKey,
                    child: CustomTextField(
                      validator: Validator.nullValidator,
                      controller: controller.messageController,
                      hintText: L10n.tr.sd_haveAnyQuery,
                      maxLines: 3,
                      minLines: 3,
                      keyboardType: TextInputType.multiline,
                      fillColor: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ).animate().fade(delay: 100.ms).moveX(begin: 10, end: 0),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(sizer.w(21.5)),
          child: ReusableButton(
            borderRadius: 8,
            onTap: () {
              if (formKey.currentState!.validate()) {
                controller.submitHelpSupport(context);
              }
            },
            text: L10n.tr.sd_submit,
            backgroundColor: AppColor.primaryColor2,
            textColor: AppColor.primaryColor1,
          ).animate().fade(delay: 100.ms).moveX(begin: 10, end: 0),
        ),
      ),
    );
  }
}















