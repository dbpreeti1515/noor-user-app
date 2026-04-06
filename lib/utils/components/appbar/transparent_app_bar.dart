import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart' show Get, Inst, Obx;
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/common/common_controllers/location_controller.dart';
import 'package:seer_app/utils/components/loader/text_loading.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class TransparentAppBar extends StatelessWidget {
  final bool walletIcon;
  final VoidCallback? onBackTap;
  final VoidCallback? onCartTap;
  final bool notificationIcon;
  final Color? containerColor;
  final bool profileIcon;
  final Color? iconColor;
  final Color? profileColor;
  final String? title;
  final void Function()? notificationTap;
  final void Function()? profileTap;
  final void Function()? walletTap;
  final bool showLocationIcon;
  final Color? textColor;
  final void Function()? onTap;
  final String? profilePic;

  const TransparentAppBar({
    super.key,
    this.onBackTap,
    this.onCartTap,
    this.notificationTap,
    this.profileTap,
    this.notificationIcon = true,
    this.iconColor,
    this.profileIcon = true,
    this.showLocationIcon = true,
    this.title,
    this.textColor,
    this.onTap,
    this.walletIcon = false,
    this.walletTap,
    this.profileColor,
    this.containerColor,
    this.profilePic,
  });

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    final controller = Get.put(LocationController());

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Container(
        color: Colors.transparent,
        padding: EdgeInsets.symmetric(horizontal: sizer.w(21)),
        child: SafeArea(
          bottom: false,
          child: SizedBox(
            height: kToolbarHeight,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                showLocationIcon
                    ? SvgPicture.asset(
                      AppSvg.locationBlackIcon,
                      height: sizer.h(37),
                      width: sizer.w(17),
                      colorFilter: ColorFilter.mode(
                        iconColor ?? AppColor.textColor,
                        BlendMode.srcIn,
                      ),
                    )
                    : GestureDetector(
                      onTap: () {
                        context.pushNamed(RouteConstants.profile);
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
                              profilePic != null
                                  ? Image.network(
                                    profilePic ?? '',
                                    fit: BoxFit.cover,
                                    errorBuilder: (context, error, stackTrace) {
                                      return Padding(
                                        padding: EdgeInsets.all(sizer.w(8)),
                                        child: SvgPicture.asset(
                                          AppSvg.profileLogo,
                                          colorFilter: ColorFilter.mode(
                                            profileColor ??
                                                AppColor.borderColor,
                                            BlendMode.srcIn,
                                          ),
                                        ),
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
                // SizedBox(width: sizer.w(9)),
                Expanded(
                  flex: 2,
                  child: InkWell(
                    onTap: onTap,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        InkWell(
                          onTap:
                              showLocationIcon
                                  ? () {
                                    controller.fetchLocation();
                                  }
                                  : null,
                          child: Row(
                            children: [
                              Expanded(
                                child: MyMontserratText(
                                  text: title ?? L10n.tr.yourLocation,
                                  color: textColor ?? AppColor.textColor,
                                  fontSize: sizer.w(14),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              SizedBox(width: sizer.w(4)),
                              showLocationIcon
                                  ? SvgPicture.asset(
                                    AppSvg.arrowDown,
                                    height: sizer.h(9),
                                    width: sizer.w(4),
                                    colorFilter: ColorFilter.mode(
                                      iconColor ?? AppColor.white,
                                      BlendMode.srcIn,
                                    ),
                                  )
                                  : SizedBox.shrink(),
                            ],
                          ),
                        ),
                        Obx(() {
                          if (controller.isLoading.value) {
                            return LoadingDots();
                          }

                          if (controller.address.value.isEmpty) {
                            return MyMontserratText(
                              text: L10n.tr.locationNotFound,
                              color: textColor ?? AppColor.textColor,
                              fontSize: sizer.w(14),
                              fontWeight: FontWeight.w500,
                            );
                          }

                          return Row(
                            children: [
                              Expanded(
                                child: MyMontserratText(
                                  text: controller.address.value,
                                  color: textColor ?? AppColor.textColor,
                                  fontSize: sizer.w(12),
                                  fontWeight: FontWeight.w500,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          );
                        }),
                      ],
                    ),
                  ),
                ),
                Flexible(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (walletIcon)
                        InkWell(
                          onTap: walletTap,
                          child: SizedBox(
                            height: sizer.h(44),
                            width: sizer.w(44),
                            child: SvgPicture.asset(
                              AppSvg.walletIconn,
                              fit: BoxFit.scaleDown,
                              colorFilter: ColorFilter.mode(
                                iconColor ?? AppColor.black,
                                BlendMode.srcIn,
                              ),
                            ),
                          ),
                        ),
                      SizedBox(width: sizer.w(8)),
                      if (notificationIcon)
                        InkWell(
                          onTap:
                              notificationTap ??
                              () {
                                context.pushNamed(
                                  RouteConstants.emptyNotifications,
                                );
                              },
                          child: Container(
                            height: sizer.h(44),
                            width: sizer.w(44),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(sizer.w(43)),
                              color:
                                  containerColor ??
                                  AppColor.dividerColor.withAlpha(
                                    (.1 * 255).round(),
                                  ),
                            ),
                            child: SvgPicture.asset(
                              AppSvg.notification,
                              fit: BoxFit.scaleDown,
                              colorFilter: ColorFilter.mode(
                                iconColor ?? AppColor.black,
                                BlendMode.srcIn,
                              ),
                            ),
                          ),
                        ),

                      SizedBox(width: sizer.w(11)),
                      profileIcon
                          ? InkWell(
                            onTap: profileTap,
                            child: Container(
                              height: sizer.w(44),
                              width: sizer.w(44),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(
                                  sizer.w(43),
                                ),
                                color: AppColor.dividerColor.withAlpha(
                                  (.1 * 255).round(),
                                ),
                              ),
                              child: SvgPicture.asset(
                                AppSvg.profileCircle,
                                fit: BoxFit.scaleDown,
                                colorFilter: ColorFilter.mode(
                                  profileColor ?? AppColor.black,
                                  BlendMode.srcIn,
                                ),
                              ),
                            ),
                          )
                          : const SizedBox(),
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
