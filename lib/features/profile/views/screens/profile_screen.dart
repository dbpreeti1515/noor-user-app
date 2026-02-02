import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/profile/views/widget/profile_menu.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_images.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final AppSizer sizer = AppSizer(context);
    return Scaffold(
      backgroundColor: AppColor.primaryColor1,
      appBar: AppBar(
        title: MyMontserratText(
          text: L10n.tr.profile,
          fontSize: sizer.w(20),
          fontWeight: FontWeight.w600,
          color: AppColor.textColor,
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: sizer.w(21),
                vertical: sizer.h(14),
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(sizer.w(21)),
                  bottomRight: Radius.circular(sizer.w(21)),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 6,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: sizer.w(28),
                    backgroundImage: AssetImage(AppImages.profileDummy),
                  ),
                  SizedBox(width: sizer.w(26)),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            MyMontserratText(
                              text: 'Abdullah Noor',
                              fontSize: sizer.w(20),
                              fontWeight: FontWeight.w600,
                              color: AppColor.textColor,
                            ),
                            SizedBox(width: sizer.w(21)),
                            GestureDetector(
                              onTap: () {
                                context.pushNamed(RouteConstants.myProfile);
                              },
                              child: MyMontserratText(
                                decorationColor: AppColor.primaryColor2,
                                textDecoration: TextDecoration.underline,
                                text: L10n.tr.editProfile,
                                fontSize: sizer.w(15),
                                fontWeight: FontWeight.w500,
                                color: AppColor.primaryColor2,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: sizer.h(5)),
                        MyMontserratText(
                          text: 'abdullahnoor@gmail.com',
                          fontSize: sizer.w(17),
                          fontWeight: FontWeight.w500,
                          color: AppColor.textGreyColor,
                        ),
                        SizedBox(height: sizer.h(5)),
                        MyMontserratText(
                          text: '9991239992',
                          fontSize: sizer.w(17),
                          fontWeight: FontWeight.w500,
                          color: AppColor.black,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                horizontal: sizer.w(15),
                vertical: sizer.h(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: sizer.h(3)),

                  ProfileMenuCard(
                    sizer: sizer,
                    items: [
                      ProfileMenuItem(
                        title: L10n.tr.saveAddresses,
                        icon: AppSvg.locationIcon,
                        onTap: () {},
                      ),
                    ],
                  ),
                  buildSectionDivider(L10n.tr.supportLegal, sizer),
                  ProfileMenuCard(
                    sizer: sizer,
                    items: [
                      ProfileMenuItem(
                        title: L10n.tr.changePassword,
                        icon: AppSvg.lockIcon,
                        onTap: () {
                          context.pushNamed(RouteConstants.changePassword);
                        },
                      ),
                      ProfileMenuItem(
                        title: L10n.tr.termsAndConditions,
                        icon: AppSvg.termsConditionIcon,
                        onTap: () {
                          context.pushNamed(RouteConstants.termsAndCondition);
                        },
                      ),
                      ProfileMenuItem(
                        title: L10n.tr.privacyPolicy,
                        icon: AppSvg.privacyPolicyIcon,
                        onTap: () {
                          context.pushNamed(RouteConstants.privacyPolicy);
                        },
                      ),
                    ],
                  ),

                  buildSectionDivider(L10n.tr.helpFeedback, sizer),

                  ProfileMenuCard(
                    sizer: sizer,
                    items: [
                      ProfileMenuItem(
                        title: L10n.tr.helpSupport,
                        icon: AppSvg.helpSupportIcon,
                        onTap: () {
                          context.pushNamed(RouteConstants.helpSupport);
                        },
                      ),
                      ProfileMenuItem(
                        title: L10n.tr.feedback,
                        icon: AppSvg.feedbackIcon,
                        onTap: () {
                          context.pushNamed(RouteConstants.feedback);
                        },
                      ),
                    ],
                  ),

                  buildSectionDivider(L10n.tr.setting, sizer),

                  ProfileMenuCard(
                    sizer: sizer,
                    items: [
                      ProfileMenuItem(
                        title: L10n.tr.notification,
                        icon: AppSvg.notificationIcon,
                        onTap: () {
                          context.pushNamed(RouteConstants.notification);
                        },
                      ),
                      ProfileMenuItem(
                        title: L10n.tr.language,
                        icon: AppSvg.languageIcon,
                        onTap: () {
                          context.pushNamed(RouteConstants.changeLanguage);
                        },
                      ),
                      ProfileMenuItem(
                        title: L10n.tr.logout,
                        icon: AppSvg.logout,
                        onTap: () {
                          context.pushNamed(RouteConstants.login);
                        },
                      ),
                    ],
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

Widget buildSectionDivider(String title, AppSizer sizer) {
  return Padding(
    padding: EdgeInsets.only(top: sizer.w(20), bottom: sizer.w(10)),
    child: MyMontserratText(
      text: title,
      fontSize: sizer.w(14),
      fontWeight: FontWeight.w600,
      color: AppColor.black,
    ),
  );
}
