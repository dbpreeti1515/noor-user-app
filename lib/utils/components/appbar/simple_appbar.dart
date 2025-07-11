import 'package:flutter/material.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';

class SimpleAppbar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final Widget? leadingIcon;
  final double? leadingWidth;
  final void Function()? onTap;
  const SimpleAppbar({
    super.key,
    required this.title,
    this.leadingIcon,
    this.leadingWidth,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.of(context).size;

    return AppBar(
      leadingWidth: leadingWidth ?? mq.width * .03,
      automaticallyImplyLeading: false,
      title: Row(
        children: [
          leadingIcon != null
              ? InkWell(onTap: onTap, child: leadingIcon)
              : SizedBox.shrink(),
          SizedBox(width: mq.width * .02),
          MyMontserratText(
            text: title.toString(),
            color: AppColor.textBlackColor,
            fontSize: mq.width * .047,
            fontWeight: FontWeight.w600,
          ),
        ],
      ),
      elevation: 1,

      shadowColor: AppColor.borderColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(mq.width * .04),
          bottomRight: Radius.circular(mq.width * .04),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 3);
}
