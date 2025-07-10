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
              ? InkWell(
                onTap: onTap,
                child: SizedBox(child: Icon(Icons.arrow_back)),
              )
              : SizedBox.shrink(),
          SizedBox(width: mq.width * .02),
          MyMontserratText(
            text: title.toString(),
            color: AppColor.textBlackColor,
            fontSize: mq.width * .055,
            fontWeight: FontWeight.w600,
          ),
        ],
      ),
      elevation: 1,

      shadowColor: AppColor.borderColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(20),
          bottomRight: Radius.circular(20),
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
