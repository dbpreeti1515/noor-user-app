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
              leading: CircleAvatar(
                radius: sizer.w(39),
                child: Container(
                  decoration: BoxDecoration(shape: BoxShape.circle),
                  clipBehavior: Clip.antiAlias,
                  child: Image.network(
                    imageUrl,
                    fit: BoxFit.cover,
                    height: sizer.w(65),
                    errorBuilder: (context, error, stackTrace) {
                      return SvgPicture.asset(
                        AppSvg.profileCircle,
                        height: sizer.w(65),
                        width: sizer.w(65),
                        colorFilter: ColorFilter.mode(
                          AppColor.primaryBlack,
                          BlendMode.srcIn,
                        ),
                      );
                    },
                    loadingBuilder: (context, child, loadingProgress) {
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
                            borderRadius: BorderRadius.circular(100),
                            border: Border.all(
                              color: AppColor.border2,
                              width: 1,
                            ),
                          ),
                          child: CircularProgressIndicator(
                            strokeWidth: 1.5,
                            color: AppColor.containerColor2,
                            value:
                                loadingProgress.expectedTotalBytes != null
                                    ? loadingProgress.cumulativeBytesLoaded /
                                        loadingProgress.expectedTotalBytes!
                                    : null,
                          ),
                        ),
                      );
                    },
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
