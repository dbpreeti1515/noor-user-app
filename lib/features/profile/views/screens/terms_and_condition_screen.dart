import 'package:flutter/material.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';

class TermsAndConditionScreen extends StatelessWidget {
  const TermsAndConditionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;
    return Scaffold(
      backgroundColor: AppColor.primaryColor1,
      appBar: SimpleAppbar(
        title: L10n.tr.termsAndConditions,

        leadingIcon: Icon(Icons.arrow_back),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(height: height * 0.03),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: width * 0.06,
                vertical: height * 0.01,
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MyMontserratText(
                      text: L10n.tr.loremIpsumTitle,
                      fontSize: width * 0.04,
                      fontWeight: FontWeight.w600,
                      color: AppColor.textBlackColor,
                    ),
                    SizedBox(height: height * 0.03),
                    MyMontserratText(
                      maxLines: 20,
                      text: L10n.tr.loremIpsumContent,
                      fontSize: width * 0.03,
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
