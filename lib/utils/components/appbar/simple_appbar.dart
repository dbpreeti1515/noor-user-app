import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';

class SimpleAppbar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final Widget? leadingIcon;
  final double? leadingWidth;
  final bool? centerTitle;
  const SimpleAppbar({
    super.key,
    required this.title,
    this.leadingIcon,
    this.leadingWidth,
    this.centerTitle,
  });

  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.of(context).size;

    return AppBar(
      leadingWidth: leadingWidth ?? mq.width * .03,
      toolbarHeight: mq.height * .09,
      automaticallyImplyLeading: false,
      centerTitle: centerTitle ?? false,
      title: Row(
        children: [
          leadingIcon != null
              ? InkWell(
                onTap: () {
                  context.pop();
                },
                child: leadingIcon,
              )
              : SizedBox.shrink(),
          SizedBox(width: mq.width * .03),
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
  // Size get preferredSize =>  Size.fromHeight(kToolbarHeight + 6);
  Size get preferredSize {
    final screenHeight =
        WidgetsBinding.instance.window.physicalSize.height /
        WidgetsBinding.instance.window.devicePixelRatio;
    return Size.fromHeight(screenHeight * 0.08);
  }
}
