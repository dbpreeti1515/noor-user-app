import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

class CategoryEmptyState extends StatelessWidget {
  final String? iconPath;
  final String? title;
  final String? description;
  final String? buttonText;
  final VoidCallback? onButtonTap;

  const CategoryEmptyState({
    super.key,
    this.iconPath,
    this.title,
    this.description,
    this.buttonText,
    this.onButtonTap,
  });

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    return Row(
      children: [
        SvgPicture.asset(
          iconPath ?? AppSvg.noProduct,
          width: sizer.w(110),
          height: sizer.h(110),
        ),
        SizedBox(width: sizer.w(10)),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              MyMontserratText(
                text: title ?? L10n.tr.oopsWeCouldntFindAnyCategories,
                fontSize: sizer.w(17),
                fontWeight: FontWeight.w700,
                color: AppColor.black,
              ),
              SizedBox(height: sizer.h(2)),
              MyMontserratText(
                text:
                    description ?? L10n.tr.pleaseTryAgainLaterOrBrowseAllItems,
                fontSize: sizer.w(13),
                fontWeight: FontWeight.w400,
                color: AppColor.black,
              ),
              if (buttonText != null) ...[
                SizedBox(height: sizer.h(10)),
                ReusableButton(
                  onTap: onButtonTap ?? () {},
                  text: buttonText!,
                  backgroundColor: AppColor.greenText,
                  textColor: AppColor.white,
                  borderRadius: sizer.w(25),
                  height: sizer.h(35),
                  width: sizer.w(200),
                  textStyle: TextStyle(
                    fontSize: sizer.w(14),
                    fontWeight: FontWeight.w600,
                    color: AppColor.white,
                  ),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}







