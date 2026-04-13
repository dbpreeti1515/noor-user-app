import 'package:flutter/material.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

class SeeAllCategoryContainer extends StatelessWidget {
  final VoidCallback onTap;

  const SeeAllCategoryContainer({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        height: sizer.w(129),
        width: sizer.w(90),
        child: Column(
          children: [
            Container(
              width: sizer.w(90),
              height: sizer.w(85),
              decoration: BoxDecoration(
                color: AppColor.greenText.withAlpha((.05 * 255).round()),
                borderRadius: BorderRadius.circular(sizer.w(13)),
                border: Border.all(
                  color: AppColor.greenText.withValues(alpha: 0.3),
                  width: 1,
                ),
              ),
              child: Center(
                child: Icon(
                  Icons.arrow_forward_rounded,
                  color: AppColor.greenText,
                  size: sizer.w(24),
                ),
              ),
            ),
            SizedBox(height: sizer.h(2)),
            MyMontserratText(
              text: L10n.tr.seeAll,
              fontSize: sizer.w(13),
              color: AppColor.greenText,
              fontWeight: FontWeight.w600,
              textAlign: TextAlign.center,
              maxLines: 2,
            ),
          ],
        ),
      ),
    );
  }
}
