import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

class TransparentAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? currentLocation;
  final String? walletIcon;
  final VoidCallback? onBackTap;
  final VoidCallback? onCartTap;
  final bool notificationIcon;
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
  });

  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.of(context).size;
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      automaticallyImplyLeading: false,
      flexibleSpace: Padding(
        padding: EdgeInsets.symmetric(horizontal: mq.width * .05),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: mq.height * 0.05),
            Row(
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
                      decoration: BoxDecoration(shape: BoxShape.circle),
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
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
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
                  spacing: 5,
                  children: [
                    notificationIcon
                        ? InkWell(
                          onTap: notificationTap,
                          child: SizedBox(
                            width: mq.width * 0.12,
                            height: mq.width * 0.12,
                            //
                            child:
                                notificationIcon
                                    ? SvgPicture.asset(AppSvg.notification)
                                    : SvgPicture.asset(AppSvg.notification2),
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
                        : SizedBox.shrink(),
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
                        : SizedBox(),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}






// Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             SizedBox(height: mq.height * 0.06),
//             Row(
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 SvgPicture.asset(
//                   AppSvg.locationBlackIcon,
//                   height: mq.height * 0.04,
//                   width: mq.width * 0.04,
//                 ),
//                 SizedBox(width: mq.width * 0.02),
//                 Expanded(
//                   child: InkWell(
//                     onTap: () {
//                       // Change location logic here
//                     },
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       mainAxisAlignment: MainAxisAlignment.spaceAround,
//                       children: [
//                         MyMontserratText(
//                           text: title,
//                           color: textColor ?? AppColor.textColor,
//                           fontSize: mq.width * .035,
//                         ),
//                         MyMontserratText(
//                           text: currentLocation ?? 'Location Not Found',
//                           color: textColor ?? AppColor.borderColor,
//                           fontSize: mq.width * .032,
//                           fontWeight: FontWeight.w500,
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//                 Row(
//                   spacing: 5,
//                   children: [
//                     notificationIcon
//                         ? InkWell(
//                           onTap: notificationTap,
//                           child: Container(
//                             width: mq.width * 0.08,
//                             height: mq.width * 0.08,
//                             child:
//                                 profileIcon
//                                     ? SvgPicture.asset(AppSvg.notification)
//                                     : SvgPicture.asset(AppSvg.notification2),
//                           ),
//                         )
//                         : SizedBox(),
//                     profileIcon
//                         ? InkWell(
//                           onTap: profileTap,
//                           child: Container(
//                             width: mq.width * 0.08,
//                             height: mq.width * 0.08,
//                             decoration: BoxDecoration(
//                               shape: BoxShape.circle,
//                               border: Border.all(
//                                 width: 1,
//                                 color: Colors.grey.shade400,
//                               ),
//                             ),
//                             child: SvgPicture.asset(AppSvg.profileCircle),
//                           ),
//                         )
//                         : SizedBox(),
//                   ],
//                 ),
//               ],
//             ),
//           ],
//         ),