import 'package:flutter/material.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

class TermsAndConditionScreen extends StatelessWidget {
  const TermsAndConditionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    return Scaffold(
      backgroundColor: AppColor.primaryColor1,
      appBar: SimpleAppbar(
        title: L10n.tr.termsAndConditions,

        leadingIcon: Icon(Icons.arrow_back),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: sizer.h(28)),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: sizer.w(26),
                vertical: sizer.h(9),
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MyMontserratText(
                      text: L10n.tr.loremIpsumTitle,
                      fontSize: sizer.w(17),
                      fontWeight: FontWeight.w600,
                      color: AppColor.textBlackColor,
                    ),
                    SizedBox(height: sizer.h(28)),
                    MyMontserratText(
                      maxLines: 20,
                      text: L10n.tr.loremIpsumContent,
                      fontSize: sizer.w(13),
                      fontWeight: FontWeight.w600,
                      color: AppColor.textGreyColor,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
