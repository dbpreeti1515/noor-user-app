import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class TransparentAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? currentLocation;
  final String? walletIcon;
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
    this.walletIcon,
    this.walletTap,
    this.profileColor,
    this.containerColor,
  });

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context).size;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark, // Black icons
      child: Container(
        color: Colors.transparent,
        padding: EdgeInsets.symmetric(horizontal: mq.width * 0.05),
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
                      height: mq.height * 0.04,
                      width: mq.width * 0.04,
                      colorFilter: ColorFilter.mode(
                        iconColor ?? AppColor.textColor,
                        BlendMode.srcIn,
                      ),
                    )
                    : Container(
                      width: mq.width * 0.12,
                      height: mq.width * 0.12,
                      decoration: const BoxDecoration(shape: BoxShape.circle),
                      clipBehavior: Clip.antiAlias,
                      child: Image.network(
                        'https://static.vecteezy.com/system/resources/thumbnails/037/098/807/small/ai-generated-a-happy-smiling-professional-man-light-blurry-office-background-closeup-view-photo.jpg',
                        fit: BoxFit.cover,
                      ),
                    ),
                SizedBox(width: mq.width * 0.02),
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
                              fontSize: mq.width * .033,
                            ),
                            SizedBox(width: mq.width * 0.01),
                            SvgPicture.asset(
                              AppSvg.arrowDown,
                              height: mq.height * 0.01,
                              width: mq.width * 0.01,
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
                          fontSize: mq.width * .03,
                          fontWeight: FontWeight.w500,
                        ),
                      ],
                    ),
                  ),
                ),
                Row(
                  children: [
                    notificationIcon
                        ? InkWell(
                          onTap:
                              notificationTap ??
                              () {
                                context.pushNamed(
                                  RouteConstants.emptyNotifications,
                                );
                              },
                          child: Container(
                            height: mq.width * 0.12,
                            width: mq.width * 0.12,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(
                                mq.width * .1,
                              ),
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
                        )
                        : walletIcon != null
                        ? InkWell(
                          onTap: walletTap,
                          child: SvgPicture.asset(
                            walletIcon.toString(),
                            height: mq.width * 0.08,
                            width: mq.width * 0.08,
                          ),
                        )
                        : const SizedBox.shrink(),
                    SizedBox(width: mq.width * .01),
                    profileIcon
                        ? InkWell(
                          onTap: profileTap,
                          child: Container(
                            height: mq.width * 0.12,
                            width: mq.width * 0.12,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(
                                mq.width * .1,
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
