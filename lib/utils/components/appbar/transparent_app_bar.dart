import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class TransparentAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? currentLocation;
  final bool walletIcon;
  final VoidCallback? onBackTap;
  final VoidCallback? onCartTap;
  final bool notificationIcon;
  final Color? containerColor;
  final bool profileIcon;
  final Color? iconColor;
  final Color? profileColor;
  final String title;
  final void Function()? notificationTap;
  final void Function()? profileTap;
  final void Function()? walletTap;
  final bool showLocationIcon;
  final Color? textColor;
  final void Function()? onTap;

  const TransparentAppBar({
    super.key,
    this.currentLocation,
    this.onBackTap,
    this.onCartTap,
    this.notificationTap,
    this.profileTap,
    this.notificationIcon = true,
    this.iconColor,
    this.profileIcon = true,
    this.showLocationIcon = true,
    this.title = 'Your Location',
    this.textColor,
    this.onTap,
    this.walletIcon = false,
    this.walletTap,
    this.profileColor,
    this.containerColor,
  });

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark, // Black icons
      child: Container(
        color: Colors.transparent,
        padding: EdgeInsets.symmetric(horizontal: sizer.w(21)),
        child: SafeArea(
          bottom: false,
          child: SizedBox(
            height: kToolbarHeight,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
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
                    : Container(
                      width: sizer.w(52),
                      height: sizer.w(52),
                      decoration: const BoxDecoration(shape: BoxShape.circle),
                      clipBehavior: Clip.antiAlias,
                      child: Image.network(
                        'https://static.vecteezy.com/system/resources/thumbnails/037/098/807/small/ai-generated-a-happy-smiling-professional-man-light-blurry-office-background-closeup-view-photo.jpg',
                        fit: BoxFit.cover,
                      ),
                    ),
                SizedBox(width: sizer.w(9)),
                Expanded(
                  child: InkWell(
                    onTap: onTap,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            MyMontserratText(
                              text: title,
                              color: textColor ?? AppColor.textColor,
                              fontSize: sizer.w(14),
                            ),
                            SizedBox(width: sizer.w(4)),
                            SvgPicture.asset(
                              AppSvg.arrowDown,
                              height: sizer.h(9),
                              width: sizer.w(4),
                              colorFilter: ColorFilter.mode(
                                iconColor ?? AppColor.white,
                                BlendMode.srcIn,
                              ),
                            ),
                          ],
                        ),
                        MyMontserratText(
                          text: currentLocation ?? 'Location Not Found',
                          color: textColor ?? AppColor.borderColor,
                          fontSize: sizer.w(13),
                          fontWeight: FontWeight.w500,
                        ),
                      ],
                    ),
                  ),
                ),
                Row(
                  children: [
                    if (walletIcon)
                      InkWell(
                        onTap: walletTap,
                        child: Container(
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

                    SizedBox(width: sizer.w(4)),
                    profileIcon
                        ? InkWell(
                          onTap: profileTap,
                          child: Container(
                            height: sizer.w(52),
                            width: sizer.w(52),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(sizer.w(43)),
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
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
