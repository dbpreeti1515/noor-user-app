import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/data/datasources/local/user_preference.dart';
import 'package:seer_app/features/common/common_controllers/current_user_controller.dart';
import 'package:seer_app/features/common/profile_section/views/widget/profile_menu.dart';
import 'package:seer_app/utils/components/alert_dialog/custom_alert_dialog.dart';
import 'package:seer_app/utils/components/app_bar/simple_appbar.dart';
import 'package:seer_app/utils/components/image/full_screen_image_viewer.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/constants/enum.dart';
import 'package:seer_app/utils/routes/route_constant.dart';
import 'package:seer_app/features/common/profile_section/controller/common_logout_controller.dart';

class CommonProfileScreen extends StatelessWidget {
  final String? origin;
  const CommonProfileScreen({super.key, this.origin});

  @override
  Widget build(BuildContext context) {
    final CommonLogoutController logoutController = Get.put(
      CommonLogoutController(),
    );
    final CurrentUserController userController =
        Get.find<CurrentUserController>();
    final AppSizer sizer = AppSizer(context);
    final UserPreferences prefs = UserPreferences();
    final String? role = prefs.getRoleSync();
    return Scaffold(
      backgroundColor: AppColor.primaryColor1,
      appBar: SimpleAppbar(
        title: L10n.tr.profile,
        withoutBorder: true,
        leadingIcon:
            role == UserType.customer.name ? Icon(Icons.arrow_back) : null,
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
              child: Obx(() {
                final user = userController.userModel.value;
                return Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: () {
                        ImageView.showImageView(
                          context: context,
                          image: user?.profilePicture ?? "",
                        );
                      },
                      child: Container(
                        width: sizer.w(52),
                        height: sizer.w(52),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            width: 1,
                            color: AppColor.borderColor,
                          ),
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: ClipOval(
                          child:
                              user?.profilePicture != null
                                  ? Image.network(
                                    user?.profilePicture ?? '',
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return SvgPicture.asset(
                                        AppSvg.profileLogo,
                                        fit: BoxFit.scaleDown,
                                        height: sizer.h(40),
                                      );
                                    },
                                    loadingBuilder: (
                                      context,
                                      child,
                                      loadingProgress,
                                    ) {
                                      if (loadingProgress == null) {
                                        return child;
                                      }

                                      return Center(
                                        child: Container(
                                          width: sizer.w(52),
                                          height: sizer.w(52),
                                          padding: EdgeInsets.all(sizer.w(10)),
                                          decoration: BoxDecoration(
                                            color: Colors.transparent,
                                            borderRadius: BorderRadius.circular(
                                              100,
                                            ),
                                          ),
                                          child: CircularProgressIndicator(
                                            strokeWidth: 1.5,
                                            color: AppColor.containerColor2,
                                            value:
                                                loadingProgress
                                                            .expectedTotalBytes !=
                                                        null
                                                    ? loadingProgress
                                                            .cumulativeBytesLoaded /
                                                        loadingProgress
                                                            .expectedTotalBytes!
                                                    : null,
                                          ),
                                        ),
                                      );
                                    },
                                  )
                                  : SvgPicture.asset(
                                    AppSvg.profileLogo,
                                    fit: BoxFit.scaleDown,
                                    height: sizer.h(40),
                                  ),
                        ),
                      ),
                    ),
                    SizedBox(width: sizer.w(10)),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                flex: 2,
                                child: MyMontserratText(
                                  text: user?.fullName ?? "",
                                  fontSize: sizer.w(20),
                                  fontWeight: FontWeight.w600,
                                  color: AppColor.textColor,
                                  maxLines: 2,
                                ),
                              ),
                              // SizedBox(width: sizer.w(2)),
                              Flexible(
                                child: GestureDetector(
                                  onTap: () {
                                    context.pushNamed(
                                      RouteConstants.editProfile,
                                    );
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
                              ),
                            ],
                          ),
                          SizedBox(height: sizer.h(5)),
                          MyMontserratText(
                            text: user?.email ?? "",
                            fontSize: sizer.w(17),
                            fontWeight: FontWeight.w500,
                            color: AppColor.textGreyColor,
                          ),
                          SizedBox(height: sizer.h(5)),
                          MyMontserratText(
                            text: user?.phoneNumber ?? "",
                            fontSize: sizer.w(17),
                            fontWeight: FontWeight.w500,
                            color: AppColor.black,
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              }),
            ).animate().fade(delay: 100.ms).moveX(begin: 5, end: 0),
            SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: sizer.w(15),
                  vertical: sizer.h(10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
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
                        if (origin == "seller")
                          ProfileMenuItem(
                            title: L10n.tr.businessInformation,
                            icon: AppSvg.businessInformation,

                            onTap: () {
                              context.pushNamed(
                                RouteConstants.editBusinessInformation,
                              );
                            },
                          ),
                      ],
                    ).animate().fade(delay: 100.ms).moveX(begin: 5, end: 0),
                    buildSectionDivider(L10n.tr.helpSupport, sizer),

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
                      ],
                    ).animate().fade(delay: 100.ms).moveX(begin: 5, end: 0),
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
                            CustomAlertPopup.showCustomAlertPopup(
                              context: context,
                              title: L10n.tr.logout,
                              icon: Icons.logout,
                              description: L10n.tr.areYouSureLogout,
                              isLoading: logoutController.isLoading,
                              onTap: () => logoutController.logout(context),
                            );
                          },
                        ),
                      ],
                      footer: GestureDetector(
                        onTap: () {
                          CustomAlertPopup.showCustomAlertPopup(
                            context: context,
                            title: L10n.tr.deleteAccount,
                            icon: Icons.delete,
                            description: L10n.tr.deleteAccountDescription,
                            isLoading: logoutController.isLoading,
                            onTap:
                                () => logoutController.deleteAccount(context),
                          );
                        },
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical: sizer.h(8)),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.delete_outline,
                                color: AppColor.redIcon,
                                size: sizer.w(24),
                              ),
                              SizedBox(width: sizer.w(10)),
                              MyMontserratText(
                                text: L10n.tr.deleteAccount,
                                fontSize: sizer.w(14),
                                fontWeight: FontWeight.w500,
                                color: AppColor.redIcon,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ).animate().fade(delay: 100.ms).moveX(begin: 5, end: 0),
                  ],
                ),
              ),
            ),
            SizedBox(height: sizer.h(30)),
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
  ).animate().fade(delay: 100.ms).moveX(begin: 5, end: 0);
}
