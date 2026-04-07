import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/company_driver/profile/controller/help_support_controller.dart';
import 'package:seer_app/utils/components/app_bar/simple_appbar.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/custom_textfield.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:flutter_svg/svg.dart';
import 'package:seer_app/utils/validators/validators.dart';

class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final HelpSupportController controller = Get.put(HelpSupportController());
    final formKey = GlobalKey<FormState>();
    final sizer = AppSizer(context);
    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) {
          controller.messageController.clear();
        }
      },
      child: Scaffold(
        appBar: SimpleAppbar(
          title: L10n.tr.dr_helpSupport,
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
                text: L10n.tr.dr_howCanWeHelpYou,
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
                      text: L10n.tr.dr_writeUs,
                      fontSize: sizer.w(21),
                      fontWeight: FontWeight.w700,
                      color: AppColor.textBlackColor,
                    ),
                    SizedBox(height: sizer.h(18)),
                    Form(
                      key: formKey,
                      child: CustomTextField(
                        controller: controller.messageController,
                        hintText: L10n.tr.dr_haveAnyQuery,
                        keyboardType: TextInputType.multiline,
                        isNotesField: true,
                        fillColor: Colors.white,
                        validator: Validator.helpSupport,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ).animate().fade(delay: 100.ms).moveX(begin: 10, end: 0),
        ),
        bottomNavigationBar: Padding(
          padding: EdgeInsets.all(sizer.w(15)),
          child: SafeArea(
            child: ReusableButton(
              onTap: () {
                if (formKey.currentState!.validate()) {
                  controller.submitHelpSupport(context);
                }
              },
              text: L10n.tr.dr_submit,
              backgroundColor: AppColor.primaryColor2,
              textColor: AppColor.primaryColor1,
            ).animate().fade(delay: 100.ms).moveX(begin: 10, end: 0),
          ),
        ),
      ),
    );
  }
}















