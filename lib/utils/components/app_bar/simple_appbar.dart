import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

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
  final Function()? leadingTap;
  final Widget? trailingWidget;
  final bool withoutBorder;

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
    this.leadingTap,
    this.trailingWidget,
    this.withoutBorder = false,
  });

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);

    return AppBar(
      leadingWidth: leadingWidth ?? sizer.w(13),
      toolbarHeight: withoutBorder == true ? sizer.h(90) : sizer.h(84),
      automaticallyImplyLeading: automaticallyImplyLeading ?? false,
      centerTitle: centerTitle ?? false,
      title: Row(
        children: [
          leadingIcon != null
              ? InkWell(
                splashColor: Colors.transparent,
                highlightColor: Colors.transparent,
                onTap:
                    leadingTap ??
                    () {
                      context.pop();
                    },
                child: Padding(
                  padding: EdgeInsets.all(sizer.w(10)),
                  child: leadingIcon,
                ),
              )
              : SizedBox.shrink(),
          profileIcon != null
              ? SizedBox(width: sizer.w(13))
              : SizedBox.shrink(),
          profileIcon != null
              ? InkWell(onTap: profileTap, child: profileIcon)
              : SizedBox.shrink(),
          SizedBox(width: sizer.w(13)),
          Expanded(
            child: MyMontserratText(
              text: title.toString(),
              color: AppColor.textBlackColor,
              fontSize: sizer.w(20),
              fontWeight: FontWeight.w600,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
      elevation: 1,
      actions: [
        trailingIcon != null
            ? Padding(
              padding: EdgeInsets.all(sizer.w(21)),
              child: InkWell(onTap: trailingTap, child: trailingIcon),
            )
            : trailingWidget ?? SizedBox.shrink(),
      ],
      shadowColor:
          withoutBorder == true ? Colors.transparent : AppColor.borderColor,
      shape:
          withoutBorder == true
              ? null
              : RoundedRectangleBorder(
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(sizer.w(17)),
                  bottomRight: Radius.circular(sizer.w(17)),
                ),
              ),
    );
  }

  @override
  Size get preferredSize {
    final view = WidgetsBinding.instance.platformDispatcher.views.first;
    final screenHeight = view.physicalSize.height / view.devicePixelRatio;

    return Size.fromHeight(screenHeight * 0.085);
  }
}
