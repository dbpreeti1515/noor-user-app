import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

class ProfileMenuItem {
  final String title;
  final String icon;
  final Function()? onTap;

  ProfileMenuItem({
    required this.title,
    required this.icon,
    required this.onTap,
  });
}

class ProfileMenuCard extends StatelessWidget {
  final List<ProfileMenuItem> items;
  final AppSizer sizer;
  final Widget? footer;

  const ProfileMenuCard({
    super.key,
    required this.items,
    required this.sizer,
    this.footer,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: sizer.w(20),
        vertical: sizer.h(10),
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(sizer.w(6)),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 3, offset: Offset(0, 1)),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ...items.map((item) => _MenuTile(item: item, sizer: sizer)),
          if (footer != null) ...[SizedBox(height: sizer.h(10)), footer!],
        ],
      ),
    );
  }
}

class _MenuTile extends StatelessWidget {
  final ProfileMenuItem item;
  final AppSizer sizer;

  const _MenuTile({required this.item, required this.sizer});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: item.onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: sizer.h(8)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                SvgPicture.asset(
                  item.icon,
                  height: sizer.w(24),
                  width: sizer.w(24),
                ),
                SizedBox(width: sizer.w(10)),
                MyMontserratText(
                  text: item.title,
                  fontSize: sizer.w(14),
                  fontWeight: FontWeight.w500,
                  color: AppColor.black,
                ),
              ],
            ),
            SvgPicture.asset(AppSvg.arrowRight),
          ],
        ),
      ),
    );
  }
}






