import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:seer_app/utils/components/image/app_cache_image.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

class CategoryProductContainer extends StatelessWidget {
  final String imageUrl;
  final String? title;
  final VoidCallback? onTap;
  const CategoryProductContainer({
    super.key,
    required this.imageUrl,
    this.title,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        // height: sizer.w(129),
        // width: sizer.w(90),
        child: Column(
          children: [
            Container(
              width: sizer.w(95),
              height: sizer.h(80),
              decoration: BoxDecoration(
                color: AppColor.greenText.withAlpha((.05 * 255).round()),
                borderRadius: BorderRadius.circular(sizer.w(13)),
              ),
              child: Padding(
                padding: EdgeInsets.all(sizer.w(6)),
                child: AppCacheImage(
                  image: imageUrl,
                  isNetworkImage: true,
                  width: sizer.w(95),
                  height: sizer.w(90),
                  fit: BoxFit.contain,
                  errorWidget: SvgPicture.asset(
                    AppSvg.noProduct,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
            SizedBox(height: sizer.h(1)),
            MyMontserratText(
              text: title ?? '',
              fontSize: sizer.w(12),
              color: AppColor.textColor,
              fontWeight: FontWeight.w500,
              textAlign: TextAlign.center,
              maxLines: 2,
            ),
          ],
        ),
      ),
    );
  }
}
