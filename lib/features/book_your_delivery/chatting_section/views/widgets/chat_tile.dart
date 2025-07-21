import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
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
    var mq = MediaQuery.of(context).size;
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: padding ?? mq.width * .02),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              contentPadding: EdgeInsets.zero,
              dense: true,
              minLeadingWidth: 0,
              horizontalTitleGap: mq.width * .01,
              leading: CircleAvatar(
                radius: mq.width * .09,
                child: Container(
                  decoration: BoxDecoration(shape: BoxShape.circle),
                  clipBehavior: Clip.antiAlias,
                  child: Image.network(
                    imageUrl,
                    fit: BoxFit.cover,
                    height: mq.width * 0.15,
                  ),
                ),
              ),
              title: MyMontserratText(
                text: name,
                fontSize: mq.width * .041,
                color: AppColor.primaryBlack,
                fontWeight: FontWeight.w600,
                maxLines: 1,
              ),
              subtitle: MyMontserratText(
                text: message,
                fontSize: mq.width * .032,
                color: AppColor.primaryDarkGrey,
                fontWeight: FontWeight.w400,
                maxLines: 1,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                MyMontserratText(
                  text: time,
                  fontSize: mq.width * .027,
                  color: AppColor.primaryBlack,
                  fontWeight: FontWeight.w400,
                  maxLines: 1,
                ),
                SizedBox(width: mq.width * .01),
                SvgPicture.asset(
                  AppSvg.msgSeen,
                  height: mq.height * .012,
                  width: mq.width * .035,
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
