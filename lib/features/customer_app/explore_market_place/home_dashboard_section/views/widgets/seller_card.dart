import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

class SellerCard extends StatelessWidget {
  final String subtitle;
  final String? imageUrl;
  final String name;
  final void Function()? onTap;
  const SellerCard({
    super.key,
    this.imageUrl,
    required this.name,
    this.onTap,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    return Row(
      children: [
        Container(
          alignment: Alignment.center,
          height: sizer.h(64),
          width: sizer.w(64),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppColor.containerColor2.withAlpha((.1 * 255).round()),
          ),
          clipBehavior: Clip.antiAlias,
          child:
              imageUrl != null
                  ? Image.network(
                    imageUrl.toString(),
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Padding(
                        padding: EdgeInsets.all(sizer.w(8)),
                        child: SvgPicture.asset(
                          AppSvg.profileLogo,
                          fit: BoxFit.scaleDown,
                        ),
                      );
                    },
                  )
                  : Padding(
                    padding: EdgeInsets.all(sizer.w(8)),
                    child: SvgPicture.asset(
                      AppSvg.profileLogo,
                      fit: BoxFit.scaleDown,
                    ),
                  ),
        ),
        SizedBox(width: sizer.w(9)),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              MyMontserratText(
                text: name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                color: AppColor.textColor,
                fontSize: sizer.w(14),
                fontWeight: FontWeight.w500,
              ),
              MyMontserratText(
                text: subtitle,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                color: AppColor.textGrey,
                fontSize: sizer.w(13),
                fontWeight: FontWeight.w500,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
