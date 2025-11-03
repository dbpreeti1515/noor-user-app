import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_images.dart';
import 'package:seer_app/utils/constants/app_strings.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final height = MediaQuery.sizeOf(context).height;
    return Scaffold(
      backgroundColor: AppColor.primaryColor1,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: width * 0.05,
                    vertical: height * 0.03,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(width * 0.05),
                      bottomRight: Radius.circular(width * 0.05),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 6,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: height * 0.05),
                      Row(
                        children: [
                          GestureDetector(
                            onTap: () => context.pop(),
                            child: Icon(
                              Icons.arrow_back,
                              color: Colors.black,
                              size: width * 0.06,
                            ),
                          ),
                          SizedBox(width: width * 0.04),
                          MyMontserratText(
                            text: AppStrings.profile,
                            fontSize: width * 0.05,
                            fontWeight: FontWeight.w600,
                            color: AppColor.textBlackColor,
                          ),
                        ],
                      ),
                      SizedBox(height: height * 0.03),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CircleAvatar(
                            radius: width * 0.06,
                            backgroundImage: AssetImage(AppImages.profileDummy),
                          ),
                          SizedBox(width: width * 0.04),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    MyMontserratText(
                                      text: 'Abdullah Noor',
                                      fontSize: width * 0.045,
                                      fontWeight: FontWeight.w700,
                                      color: AppColor.textBlackColor,
                                    ),
                                    SizedBox(width: width * 0.04),
                                    GestureDetector(
                                      onTap: () {
                                        context.pushNamed(
                                          RouteConstants.myProfile,
                                        );
                                      },
                                      child: MyMontserratText(
                                        decorationColor: AppColor.primaryColor2,
                                        textDecoration:
                                            TextDecoration.underline,
                                        text: 'Edit Profile',
                                        fontSize: width * 0.035,
                                        fontWeight: FontWeight.w600,
                                        color: AppColor.primaryColor2,
                                      ),
                                    ),
                                  ],
                                ),
                                MyMontserratText(
                                  text: 'abdullahnoor@gmail.com',
                                  fontSize: width * 0.035,
                                  fontWeight: FontWeight.w400,
                                  color: AppColor.textGreyColor,
                                ),
                                MyMontserratText(
                                  text: '9991239992',
                                  fontSize: width * 0.035,
                                  fontWeight: FontWeight.w500,
                                  color: AppColor.textBlackColor,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: width * 0.06),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: height * 0.03),
                      buildMenuTile(
                        context,
                        'Save Addresses',
                        svg: AppSvg.locationIcon,
                        onTap: () {},
                      ),
                      buildSectionDivider('Support & Legal', width),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: width * 0.01,
                          vertical: height * 0.01,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.all(
                            Radius.circular(width * 0.02),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 3,
                              offset: Offset(0, 1),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            GestureDetector(
                              onTap: () {
                                context.pushNamed(
                                  RouteConstants.changePassword,
                                );
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: width * 0.06,
                                  vertical: height * 0.01,
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        SvgPicture.asset(
                                          AppSvg.lockIcon,
                                          height: width * 0.05,
                                          width: width * 0.05,
                                        ),
                                        SizedBox(width: width * 0.03),
                                        MyMontserratText(
                                          text: 'Change Passwords',
                                          fontSize: width * 0.038,
                                          fontWeight: FontWeight.w500,
                                          color: AppColor.black,
                                        ),
                                      ],
                                    ),
                                    SvgPicture.asset(AppSvg.arrowRight),
                                  ],
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                context.pushNamed(
                                  RouteConstants.termsAndCondition,
                                );
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: width * 0.06,
                                  vertical: height * 0.01,
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        SvgPicture.asset(
                                          AppSvg.termsConditionIcon,
                                          height: width * 0.05,
                                          width: width * 0.05,
                                        ),
                                        SizedBox(width: width * 0.03),
                                        MyMontserratText(
                                          text: 'Terms and Conditions',
                                          fontSize: width * 0.038,
                                          fontWeight: FontWeight.w500,
                                          color: AppColor.black,
                                        ),
                                      ],
                                    ),
                                    SvgPicture.asset(AppSvg.arrowRight),
                                  ],
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                context.pushNamed(RouteConstants.privacyPolicy);
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: width * 0.06,
                                  vertical: height * 0.01,
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        SvgPicture.asset(
                                          AppSvg.privacyPolicyIcon,
                                          height: width * 0.05,
                                          width: width * 0.05,
                                        ),
                                        SizedBox(width: width * 0.03),
                                        MyMontserratText(
                                          text: 'Privacy Policy',
                                          fontSize: width * 0.038,
                                          fontWeight: FontWeight.w500,
                                          color: AppColor.black,
                                        ),
                                      ],
                                    ),
                                    SvgPicture.asset(AppSvg.arrowRight),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      buildSectionDivider('Help & Feedback', width),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: width * 0.01,
                          vertical: height * 0.01,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.all(
                            Radius.circular(width * 0.02),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 3,
                              offset: Offset(0, 1),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            GestureDetector(
                              onTap: () {
                                context.pushNamed(RouteConstants.helpSupport);
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: width * 0.06,
                                  vertical: height * 0.01,
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        SvgPicture.asset(
                                          AppSvg.helpSupportIcon,
                                          height: width * 0.05,
                                          width: width * 0.05,
                                        ),
                                        SizedBox(width: width * 0.03),
                                        MyMontserratText(
                                          text: 'Help Support',
                                          fontSize: width * 0.038,
                                          fontWeight: FontWeight.w500,
                                          color: AppColor.black,
                                        ),
                                      ],
                                    ),
                                    SvgPicture.asset(AppSvg.arrowRight),
                                  ],
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                context.pushNamed(RouteConstants.feedback);
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: width * 0.06,
                                  vertical: height * 0.01,
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        SvgPicture.asset(
                                          AppSvg.feedbackIcon,
                                          height: width * 0.05,
                                          width: width * 0.05,
                                        ),
                                        SizedBox(width: width * 0.03),
                                        MyMontserratText(
                                          text: 'Feedback',
                                          fontSize: width * 0.038,
                                          fontWeight: FontWeight.w500,
                                          color: AppColor.black,
                                        ),
                                      ],
                                    ),
                                    SvgPicture.asset(AppSvg.arrowRight),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      buildSectionDivider('Setting', width),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: width * 0.01,
                          vertical: height * 0.01,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.all(
                            Radius.circular(width * 0.02),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12,
                              blurRadius: 3,
                              offset: Offset(0, 1),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            GestureDetector(
                              onTap: () {
                                context.pushNamed(RouteConstants.notification);
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: width * 0.06,
                                  vertical: height * 0.01,
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        SvgPicture.asset(
                                          AppSvg.notificationIcon,
                                          height: width * 0.05,
                                          width: width * 0.05,
                                        ),
                                        SizedBox(width: width * 0.03),
                                        MyMontserratText(
                                          text: 'Notification',
                                          fontSize: width * 0.038,
                                          fontWeight: FontWeight.w500,
                                          color: AppColor.black,
                                        ),
                                      ],
                                    ),
                                    SvgPicture.asset(AppSvg.arrowRight),
                                  ],
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () {
                                // context.pushNamed(RouteConstants.logout);
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: width * 0.06,
                                  vertical: height * 0.01,
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        SvgPicture.asset(
                                          AppSvg.logout,
                                          height: width * 0.05,
                                          width: width * 0.05,
                                        ),
                                        SizedBox(width: width * 0.03),
                                        MyMontserratText(
                                          text: 'Log Out',
                                          fontSize: width * 0.038,
                                          fontWeight: FontWeight.w500,
                                          color: AppColor.black,
                                        ),
                                      ],
                                    ),
                                    SvgPicture.asset(AppSvg.arrowRight),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: height * 0.04),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

Widget buildSectionDivider(String title, double width) {
  return Padding(
    padding: EdgeInsets.only(top: width * 0.06, bottom: width * 0.02),
    child: MyMontserratText(
      text: title,
      fontSize: width * 0.035,
      fontWeight: FontWeight.w700,
      color: AppColor.textBlackColor,
    ),
  );
}

Widget buildMenuTile(
  BuildContext context,
  String title, {
  required String svg,
  Function()? onTap,
}) {
  final width = MediaQuery.sizeOf(context).width;
  final height = MediaQuery.sizeOf(context).height;
  return GestureDetector(
    onTap: onTap,
    child: Container(
      width: width * 0.9,
      padding: EdgeInsets.symmetric(
        horizontal: width * 0.06,
        vertical: height * 0.02,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.all(Radius.circular(width * 0.02)),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 3, offset: Offset(0, 1)),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              SvgPicture.asset(svg, height: width * 0.05, width: width * 0.05),
              SizedBox(width: width * 0.03),
              MyMontserratText(
                text: title,
                fontSize: width * 0.038,
                fontWeight: FontWeight.w500,
                color: AppColor.black,
              ),
            ],
          ),
          SvgPicture.asset(AppSvg.arrowRight),
        ],
      ),
    ),
  );
}
