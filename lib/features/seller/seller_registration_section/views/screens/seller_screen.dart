import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/utils/components/buttons/textButton.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class SellerScreen extends StatelessWidget {
  const SellerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      // backgroundColor: AppColor.primaryColor1,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SvgPicture.asset(
              AppSvg.signUpLogo,
              height: height * 0.03,
              width: width * 0.232,
            ),
            SizedBox(height: height * .03),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: width * .05),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  MyMontserratText(
                    text: 'Join our platform and\nstart selling today!',
                    textAlign: TextAlign.center,
                    fontSize: width * .06,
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
                          title: 'Access to a large customer base',
                          subtitle:
                              'Connect with millions of potential buyers.',
                        ),
                      ),
                      SizedBox(width: width * .03),
                      Expanded(
                        child: FeatureCard(
                          icon: AppSvg.simpleOrderIcon,
                          title: 'Real-time order tracking',
                          subtitle:
                              'Keep customers informed with live updates.',
                        ),
                      ),
                    ],
                  ),
                  Card(
                    elevation: 0.5,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    margin: EdgeInsets.symmetric(vertical: height * .01),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: width * .04,
                        vertical: height * .01,
                      ),
                      child: Expanded(
                        child: Row(
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SvgPicture.asset(
                                  AppSvg.simpleWalletIcon,
                                  height: height * .03,
                                  width: width * .03,
                                ),
                                SizedBox(height: height * .01),
                                MyMontserratText(
                                  text: 'Secure payment processing',
                                  fontSize: width * .035,
                                  fontWeight: FontWeight.w700,
                                  color: AppColor.textBlackColor,
                                ),
                                // SizedBox(height: height * .01),
                                MyMontserratText(
                                  text:
                                      'Ensure safe and reliable transactions.',
                                  fontSize: width * .03,
                                  fontWeight: FontWeight.w400,
                                  color: AppColor.textBlackColor,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: height * .19),
                  MyMontserratText(
                    text: 'Start Selling Today',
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
                    text: "Registration",
                    backgroundColor: AppColor.primaryColor2,
                    textColor: AppColor.primaryColor1,
                  ),
                  // SizedBox(height: height * .01),
                  TextButton(
                    onPressed: () {},
                    child: MyMontserratText(
                      text: 'FAQ',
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
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Card(
      elevation: 0.5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      margin: EdgeInsets.symmetric(vertical: height * .01),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: width * .04,
          vertical: height * .03,
        ),
        child: Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SvgPicture.asset(icon, height: height * .03, width: width * .03),
              SizedBox(height: height * .01),
              MyMontserratText(
                text: title,
                fontSize: width * .035,
                fontWeight: FontWeight.w700,
                color: AppColor.textBlackColor,
              ),
              // SizedBox(height: height * .01),
              MyMontserratText(
                text: subtitle,
                fontSize: width * .03,
                fontWeight: FontWeight.w400,
                color: AppColor.textBlackColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
