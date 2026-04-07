import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

class ChatTile extends StatelessWidget {
  final String name;
  final String message;
  final String time;
  final String imageUrl;
  final double? padding;
  final void Function() onTap;
  const ChatTile({
    super.key,
    required this.name,
    required this.message,
    required this.time,
    required this.imageUrl,
    required this.onTap,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: padding ?? sizer.w(9)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              contentPadding: EdgeInsets.zero,
              dense: true,
              minLeadingWidth: 0,
              horizontalTitleGap: sizer.w(4),
              leading: SizedBox(
                width: sizer.w(60),
                height: sizer.w(60),
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColor.chatContainer, width: 1),
                  ),
                  child: CircleAvatar(
                    backgroundImage:
                        imageUrl.isNotEmpty ? NetworkImage(imageUrl) : null,

                    child:
                        imageUrl.isEmpty
                            ? SvgPicture.asset(
                              AppSvg.profileCircle,
                              fit: BoxFit.cover,
                              colorFilter: ColorFilter.mode(
                                AppColor.primaryBlack,
                                BlendMode.srcIn,
                              ),
                            )
                            : null,
                  ),
                ),
              ),
              title: MyMontserratText(
                text: name,
                fontSize: sizer.w(18),
                color: AppColor.primaryBlack,
                fontWeight: FontWeight.w500,
                maxLines: 1,
              ),
              subtitle: MyMontserratText(
                text: message,
                fontSize: sizer.w(14),
                color: AppColor.primaryDarkGrey,
                fontWeight: FontWeight.w400,
                maxLines: 1,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              mainAxisSize: MainAxisSize.min,
              children: [
                MyMontserratText(
                  text: time,
                  fontSize: sizer.w(12),
                  color: AppColor.primaryBlack,
                  fontWeight: FontWeight.w400,
                  maxLines: 1,
                ),
                SizedBox(width: sizer.w(4)),
                SvgPicture.asset(
                  AppSvg.msgSeen,
                  height: sizer.h(11),
                  width: sizer.w(15),
                  fit: BoxFit.scaleDown,
                  colorFilter: ColorFilter.mode(
                    AppColor.primaryBlack,
                    BlendMode.srcIn,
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


