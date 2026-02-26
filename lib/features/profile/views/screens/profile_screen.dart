import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/common/common_controllers/current_user_controller.dart';
import 'package:seer_app/features/profile/views/widget/profile_menu.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/routes/route_constant.dart';
import 'package:seer_app/features/profile/controller/logout_controller.dart';

class ProfileScreen extends StatelessWidget {
  final String? origin;
  const ProfileScreen({super.key, this.origin});

  @override
  Widget build(BuildContext context) {
    final LogoutController logoutController = Get.put(LogoutController());
    final CurrentUserController userController =
        Get.find<CurrentUserController>();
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
              child: Obx(() {
                final user = userController.userModel.value;
                return Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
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
                                )
                                : SvgPicture.asset(
                                  AppSvg.profileLogo,
                                  fit: BoxFit.scaleDown,
                                  height: sizer.h(40),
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
                              SizedBox(
                                // width: sizer.w(215),
                                child: MyMontserratText(
                                  text: user?.fullName ?? "",
                                  fontSize: sizer.w(20),
                                  fontWeight: FontWeight.w600,
                                  color: AppColor.textColor,
                                  maxLines: 2,
                                ),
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
            ),
            Padding(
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
                  ),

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
                          LogoutAlertPopup.showLogoutAlertPopup(
                            context: context,
                            title: L10n.tr.logout,
                            description: L10n.tr.areYouSureLogout,
                            isLoading: logoutController.isLoading,
                            onTap: () => logoutController.logout(context),
                          );
                        },
                      ),
                    ],
                    footer: GestureDetector(
                      onTap: () {
                        // DELETE ACCOUNT LOGIC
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
                  ),
                ],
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
  );
}

class LogoutAlertPopup {
  static void showLogoutAlertPopup({
    required BuildContext context,
    IconData? icon,
    String? title,
    String? description,
    String? onTapText,
    VoidCallback? onTap,
    bool isSingle = false,
    RxBool? isLoading,
  }) {
    final sizer = AppSizer(context);

    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (_) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(sizer.w(16)),
          ),
          child: Container(
            padding: EdgeInsets.all(sizer.w(24)),
            decoration: BoxDecoration(
              color: AppColor.white,
              borderRadius: BorderRadius.circular(sizer.w(16)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Icon
                Container(
                  padding: EdgeInsets.all(sizer.w(16)),
                  decoration: BoxDecoration(
                    color: AppColor.redIcon.withAlpha((0.1 * 255).round()),
                    borderRadius: BorderRadius.circular(sizer.w(50)),
                  ),
                  child: Icon(
                    icon ?? Icons.logout,
                    size: sizer.w(32),
                    color: AppColor.redIcon,
                  ),
                ),

                SizedBox(height: sizer.h(16)),

                // Title
                MyMontserratText(
                  text: title ?? "Alert",
                  fontWeight: FontWeight.w700,
                  color: AppColor.black,
                  fontSize: sizer.w(20),
                ),

                SizedBox(height: sizer.h(8)),

                // Description
                MyMontserratText(
                  text: description ?? "",
                  fontWeight: FontWeight.w400,
                  color: AppColor.textGreyColor,
                  fontSize: sizer.w(14),
                  textAlign: TextAlign.center,
                  maxLines: 5,
                ),

                SizedBox(height: sizer.h(24)),

                // Buttons
                Row(
                  children: [
                    isSingle
                        ? SizedBox.shrink()
                        : Expanded(
                          child: ReusableButton2(
                            text: L10n.tr.cancel,
                            buttonColor: AppColor.textGreyColor.withAlpha(
                              (0.1 * 255).round(),
                            ),
                            textColor: AppColor.textGreyColor,
                            fontSize: sizer.w(14),
                            fontWeight: FontWeight.w600,
                            borderRadius: sizer.w(8),
                            borderColor: AppColor.textGreyColor.withAlpha(
                              (0.3 * 255).round(),
                            ),
                            height: sizer.h(44),
                            onTap: () => context.pop(),
                          ),
                        ),
                    SizedBox(width: sizer.w(12)),
                    Expanded(
                      child: Obx(
                        () => ReusableButton2(
                          isLoading: isLoading?.value ?? false,
                          text: onTapText ?? L10n.tr.yes,
                          buttonColor: AppColor.primaryColor2,
                          textColor: AppColor.white,
                          fontSize: sizer.w(14),
                          fontWeight: FontWeight.w600,
                          borderRadius: sizer.w(8),
                          height: sizer.h(44),
                          onTap: onTap,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
