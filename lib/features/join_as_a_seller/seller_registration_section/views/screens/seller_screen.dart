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
                  padding: EdgeInsets.symmetric(horizontal: sizer.w(21)),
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
                      SizedBox(height: sizer.h(18)),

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
                          SizedBox(width: sizer.w(13)),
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
                        margin: EdgeInsets.symmetric(vertical: sizer.h(9)),
                        child: Padding(
                          padding: EdgeInsets.symmetric(
                            horizontal: sizer.w(17),
                            vertical: sizer.h(28),
                          ),
                          child: SizedBox(
                            width: sizer.w(387),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SvgPicture.asset(
                                  AppSvg.simpleWalletIcon,
                                  height: sizer.h(28),
                                  width: sizer.w(13),
                                ),
                                SizedBox(height: sizer.h(9)),
                                MyMontserratText(
                                  text: L10n.tr.securePaymentProcessing,
                                  fontSize: sizer.w(15),
                                  fontWeight: FontWeight.w700,
                                  color: AppColor.textBlackColor,
                                ),
                                MyMontserratText(
                                  text: L10n.tr.ensureSafeTransactions,
                                  fontSize: sizer.w(13),
                                  fontWeight: FontWeight.w400,
                                  color: AppColor.textBlackColor,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: sizer.h(186)),
                      MyMontserratText(
                        text: L10n.tr.startSellingToday,
                        fontSize: sizer.w(21),
                        fontWeight: FontWeight.w600,
                        color: AppColor.textBlackColor,
                      ),
                      SizedBox(height: sizer.h(9)),

                      ReusableButton(
                        borderRadius: 10.0,
                        onTap: () {
                          context.pushNamed(RouteConstants.sellerregistration1);
                        },
                        height: sizer.h(46),
                        width: AppSizer.width,
                        text: L10n.tr.registration,
                        backgroundColor: AppColor.primaryColor2,
                        textColor: AppColor.primaryColor1,
                      ),

                      TextButton(
                        onPressed: () {},
                        child: MyMontserratText(
                          text: L10n.tr.faq,
                          fontSize: sizer.w(17),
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
