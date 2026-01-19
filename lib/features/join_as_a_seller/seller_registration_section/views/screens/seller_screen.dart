import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class SellerScreen extends StatelessWidget {
  const SellerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    final sizer = AppSizer(context);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: sizer.w(16)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  AppSvg.appLogo,
                  height: sizer.h(30),
                  width: sizer.w(107),
                ),
                SizedBox(height: sizer.w(45)),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: width * .05),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      MyMontserratText(
                        text: L10n.tr.joinOurPlatform,
                        textAlign: TextAlign.center,
                        fontSize: sizer.w(24),
                        fontWeight: FontWeight.w600,
                        color: AppColor.textBlackColor,
                      ),
                      SizedBox(height: height * .02),

                      // Feature cards
                      Row(
                        children: [
                          Expanded(
                            child: FeatureCard(
                              icon: AppSvg.customerIcon,
                              title: L10n.tr.accessLargeCustomerBase,
                              subtitle: L10n.tr.connectMillionsBuyers,
                            ),
                          ),
                          SizedBox(width: width * .03),
                          Expanded(
                            child: FeatureCard(
                              icon: AppSvg.simpleOrderIcon,
                              title: L10n.tr.realTimeOrderTracking,
                              subtitle: L10n.tr.keepCustomersInformed,
                            ),
                          ),
                        ],
                      ),

                      // Third FeatureCard
                      Card(
                        elevation: 0.5,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        margin: EdgeInsets.symmetric(vertical: height * .01),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: width * .04,
                            vertical: height * .03,
                          ),
                          child: SizedBox(
                            width: width * .9,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SvgPicture.asset(
                                  AppSvg.simpleWalletIcon,
                                  height: height * .03,
                                  width: width * .03,
                                ),
                                SizedBox(height: height * .01),
                                MyMontserratText(
                                  text: L10n.tr.securePaymentProcessing,
                                  fontSize: width * .035,
                                  fontWeight: FontWeight.w700,
                                  color: AppColor.textBlackColor,
                                ),
                                MyMontserratText(
                                  text: L10n.tr.ensureSafeTransactions,
                                  fontSize: width * .03,
                                  fontWeight: FontWeight.w400,
                                  color: AppColor.textBlackColor,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: height * .2),
                      MyMontserratText(
                        text: L10n.tr.startSellingToday,
                        fontSize: width * .05,
                        fontWeight: FontWeight.w600,
                        color: AppColor.textBlackColor,
                      ),
                      SizedBox(height: height * .01),

                      ReusableButton(
                        borderRadius: 10.0,
                        onTap: () {
                          context.pushNamed(RouteConstants.sellerregistration1);
                        },
                        height: height * 0.05,
                        width: width,
                        text: L10n.tr.registration,
                        backgroundColor: AppColor.primaryColor2,
                        textColor: AppColor.primaryColor1,
                      ),

                      TextButton(
                        onPressed: () {},
                        child: MyMontserratText(
                          text: L10n.tr.faq,
                          fontSize: width * .04,
                          fontWeight: FontWeight.w500,
                          color: AppColor.textGrey,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class FeatureCard extends StatelessWidget {
  final String icon;
  final String title;
  final String subtitle;

  const FeatureCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final AppSizer sizer = AppSizer(context);
    return Card(
      elevation: 0.5,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(sizer.w(8)),
      ),
      margin: EdgeInsets.symmetric(vertical: sizer.h(8)),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: sizer.w(16),
          vertical: sizer.h(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SvgPicture.asset(icon, height: sizer.h(24), width: sizer.w(24)),
            SizedBox(height: sizer.h(8)),
            MyMontserratText(
              text: title,
              fontSize: sizer.w(16),
              fontWeight: FontWeight.w700,
              color: AppColor.textBlackColor,
            ),
            MyMontserratText(
              text: subtitle,
              fontSize: sizer.w(14),
              fontWeight: FontWeight.w400,
              color: AppColor.textBlackColor,
              maxLines: 3,
            ),
          ],
        ),
      ),
    );
  }
}
