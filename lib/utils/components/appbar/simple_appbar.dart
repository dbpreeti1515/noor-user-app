import 'package:flutter/material.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';

class SimpleAppbar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  const SimpleAppbar({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.of(context).size;
    return AppBar(
      title: MyMontserratText(
        text: title.toString(),
        color: AppColor.textBlackColor,
        fontSize: mq.width * .055,
        fontWeight: FontWeight.w600,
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
