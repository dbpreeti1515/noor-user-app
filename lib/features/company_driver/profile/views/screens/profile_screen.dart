import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/features/company_driver/common/common_controllers/current_user_controller.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/company_driver/profile/controller/log_out_controller.dart';
import 'package:seer_app/features/company_driver/profile/views/widgets/profile_menu.dart';
import 'package:seer_app/utils/components/alert_dialog/custom_alert_dialog.dart';
import 'package:seer_app/utils/components/image/full_screen_image_viewer.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class DriverProfileScreen extends StatelessWidget {
  const DriverProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final CurrentUserController profileController = Get.put(
      CurrentUserController(),
    );

    final AppSizer sizer = AppSizer(context);
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColor.white,
        title: MyMontserratText(
          text: L10n.tr.dr_profile,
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
                horizontal: sizer.w(20),
                vertical: sizer.w(15),
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(sizer.w(20)),
                  bottomRight: Radius.circular(sizer.w(20)),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: sizer.w(6),
                    offset: Offset(0, sizer.h(2)),
                  ),
                ],
              ),
              child: Obx(() {
                final user = profileController.userModel.value;
                return Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () {
                        ImageView.showImageView(
                          context: context,
                          image: user?.profilePicture ?? "",
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            width: 1,
                            color: AppColor.borderColor,
                          ),
                        ),
                        height: sizer.w(60),
                        width: sizer.w(60),
                        child: ClipOval(
                          child:
                              (user?.profilePicture ?? '').isNotEmpty
                                  ? Image.network(
                                    user!.profilePicture!,
                                    fit: BoxFit.cover,
                                    width: sizer.w(60),
                                    height: sizer.w(60),
                                    errorBuilder: (context, error, stackTrace) {
                                      return SvgPicture.asset(
                                        AppSvg.profileLogo,
                                        fit: BoxFit.scaleDown,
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
                                  ),
                        ),
                      ),
                    ),
                    SizedBox(width: sizer.w(24)),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width: sizer.w(200),
                                child: MyMontserratText(
                                  text: user?.fullName ?? '',
                                  fontSize: sizer.w(20),
                                  fontWeight: FontWeight.w600,
                                  color: AppColor.textColor,
                                  maxLines: 2,
                                ),
                              ),
                              SizedBox(width: sizer.w(24)),
                              GestureDetector(
                                onTap: () {
                                  context.pushNamed(AppRoutes.myProfile);
                                },
                                child: MyMontserratText(
                                  textDecoration: TextDecoration.underline,
                                  text: L10n.tr.dr_editProfile,
                                  fontSize: sizer.w(14),
                                  fontWeight: FontWeight.w500,
                                  color: AppColor.primaryColor2,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: sizer.w(5)),
                          MyMontserratText(
                            text: user?.email ?? '',
                            fontSize: sizer.w(16),
                            fontWeight: FontWeight.w500,
                            color: AppColor.textGreyColor,
                          ),
                          SizedBox(height: sizer.w(5)),
                          MyMontserratText(
                            text: user?.phoneNumber ?? '',
                            fontSize: sizer.w(16),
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
                vertical: sizer.h(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ProfileMenuCard(
                  //   sizer: sizer,
                  //   items: [
                  //     ProfileMenuItem(
                  //       title: L10n.tr.dr_saveAddresses,
                  //       icon: AppSvg.locationIcon,
                  //       onTap: () {
                  //         context.pushNamed(RouteConstants.vehicleInfo);
                  //       },
                  //     ),
                  //   ],
                  // ),
                  buildSectionDivider(L10n.tr.dr_supportAndLegal, sizer),
                  ProfileMenuCard(
                    sizer: sizer,
                    items: [
                      ProfileMenuItem(
                        title: L10n.tr.dr_changePassword,
                        icon: AppSvg.lockIcon,
                        onTap: () {
                          context.pushNamed(AppRoutes.changePassword);
                        },
                      ),
                      ProfileMenuItem(
                        title: L10n.tr.dr_termsAndCondition,
                        icon: AppSvg.termsConditionIcon,
                        onTap: () {
                          context.pushNamed(AppRoutes.termsAndCondition);
                        },
                      ),
                      ProfileMenuItem(
                        title: L10n.tr.dr_privacyPolicy,
                        icon: AppSvg.privacyPolicyIcon,
                        onTap: () {
                          context.pushNamed(AppRoutes.privacyPolicy);
                        },
                      ),
                    ],
                  ),

                  buildSectionDivider(L10n.tr.dr_helpSupport, sizer),

                  ProfileMenuCard(
                    sizer: sizer,
                    items: [
                      ProfileMenuItem(
                        title: L10n.tr.dr_helpSupport,
                        icon: AppSvg.helpSupportIcon,
                        onTap: () {
                          context.pushNamed(AppRoutes.helpSupport);
                        },
                      ),
                    ],
                  ),

                  buildSectionDivider(L10n.tr.dr_setting, sizer),

                  ProfileMenuCard(
                    sizer: sizer,
                    items: [
                      ProfileMenuItem(
                        title: L10n.tr.dr_notification,
                        icon: AppSvg.notificationIcon,
                        onTap: () {
                          context.pushNamed(AppRoutes.notification);
                        },
                      ),
                      ProfileMenuItem(
                        title: L10n.tr.dr_language,
                        icon: AppSvg.languageIcon,
                        onTap: () {
                          context.pushNamed(AppRoutes.changeLanguage);
                        },
                      ),
                      ProfileMenuItem(
                        title: L10n.tr.dr_logout,
                        icon: AppSvg.logout,
                        onTap: () {
                          final LogoutController logoutController = Get.put(
                            LogoutController(),
                          );

                          CustomAlertPopup.showCustomAlertPopup(
                            context: context,
                            title: L10n.tr.dr_logout,
                            icon: Icons.logout,
                            description: L10n.tr.dr_confirmLogout,
                            isLoading: logoutController.isLoading,
                            onTap: () => logoutController.logout(context),
                          );
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ).animate().fade(delay: 100.ms).moveX(begin: 10, end: 0),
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
