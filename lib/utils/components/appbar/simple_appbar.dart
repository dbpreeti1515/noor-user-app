import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';

class SimpleAppbar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final Widget? leadingIcon;
  final Widget? profileIcon;
  final Widget? trailingIcon;
  final double? leadingWidth;
  final bool? centerTitle;
  final bool? automaticallyImplyLeading;
  final Function()? profileTap;
  final Function()? trailingTap;

  const SimpleAppbar({
    super.key,
    required this.title,
    this.leadingIcon,
    this.leadingWidth,
    this.centerTitle,
    this.automaticallyImplyLeading,
    this.profileIcon,
    this.profileTap,
    this.trailingIcon,
    this.trailingTap,
  });

  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.of(context).size;

    return AppBar(
      leadingWidth: leadingWidth ?? mq.width * .03,
      toolbarHeight: mq.height * .09,
      automaticallyImplyLeading: automaticallyImplyLeading ?? false,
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
          profileIcon != null
              ? InkWell(onTap: profileTap, child: profileIcon)
              : SizedBox.shrink(),
          SizedBox(width: mq.width * .03),
          MyMontserratText(
            text: title.toString(),
            color: AppColor.textBlackColor,
            fontSize: mq.width * .046,
            fontWeight: FontWeight.w600,
          ),
        ],
      ),
      elevation: 1,
      actions: [
        trailingIcon != null
            ? Padding(
              padding: EdgeInsets.all(mq.width * .05),
              child: InkWell(onTap: trailingTap, child: trailingIcon),
            )
            : SizedBox.shrink(),
      ],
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
