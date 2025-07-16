import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

class TransparentAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String? currentLocation;
  final VoidCallback? onBackTap;
  final VoidCallback? onCartTap;
  final bool notificationIcon;
  final bool profileIcon;
  final Color? iconColor;
  final String title;
  final void Function()? notificationTap;
  final void Function()? profileTap;
  final bool showLocationIcon;
  final Color? textColor;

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
  });

  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.of(context).size;
    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      automaticallyImplyLeading: false, // Prevent default back button
      flexibleSpace: Padding(
        padding: EdgeInsets.symmetric(horizontal: mq.width * .05),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: mq.height * 0.06),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                showLocationIcon
                    ? SvgPicture.asset(
                      AppSvg.locationBlackIcon,
                      height: mq.height * 0.04,
                      width: mq.width * 0.04,
                      color: iconColor ?? AppColor.textColor,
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

                SizedBox(width: mq.width * 0.01),
                Expanded(
                  child: InkWell(
                    onTap: () {
                      // Change location logic here
                    },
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
                              color: AppColor.white,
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
                            width: mq.width * 0.1,
                            height: mq.width * 0.1,
                            //
                            child:
                                profileIcon
                                    ? SvgPicture.asset(AppSvg.notification)
                                    : SvgPicture.asset(AppSvg.notification2),
                          ),
                        )
                        : SizedBox(),
                    profileIcon
                        ? InkWell(
                          onTap: profileTap,
                          child: SvgPicture.asset(
                            AppSvg.profileCircle,
                            height: mq.width * 0.1,
                            width: mq.width * 0.1,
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