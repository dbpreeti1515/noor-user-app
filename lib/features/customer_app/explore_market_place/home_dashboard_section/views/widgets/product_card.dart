import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

class ProductCard extends StatelessWidget {
  final String? imageUrl;
  final bool? inStock;
  final String productName;
  final String price;
  final void Function()? onTap;
  const ProductCard({
    super.key,
    this.imageUrl,
    this.inStock,
    required this.productName,
    required this.price,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: sizer.w(140),
        padding: EdgeInsets.all(sizer.w(11)),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(sizer.w(16)),
          border: Border.all(width: 1, color: AppColor.border2),
          color: AppColor.white,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              alignment: Alignment.center,
              // width: sizer.w(116),
              height: sizer.h(75),
              padding: EdgeInsets.all(sizer.w(9)),
              decoration: BoxDecoration(
                // color: AppColor.containerColor2.withAlpha((.05 * 255).round()),
                borderRadius: BorderRadius.circular(sizer.w(13)),
              ),
              child:
                  imageUrl != null
                      ? Image.network(
                        imageUrl!,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) {
                          return Center(
                            child: SvgPicture.asset(
                              AppSvg.emptyProduct,
                              fit: BoxFit.contain,
                              alignment: Alignment.center,
                              height: sizer.h(100),
                              width: sizer.w(116),
                            ),
                          );
                        },
                      )
                      : Center(
                        child: SvgPicture.asset(
                          AppSvg.emptyProduct,
                          fit: BoxFit.contain,
                          height: sizer.h(100),
                          width: sizer.w(116),
                        ),
                      ),
            ),

            SizedBox(height: sizer.h(4)),

            MyMontserratText(
              text: productName,
              fontSize: sizer.w(14),
              maxLines: 2,
              color: AppColor.naturalBlack,
              fontWeight: FontWeight.w600,
            ),
            SizedBox(height: sizer.h(3)),

            MyMontserratText(
              text: inStock == true ? L10n.tr.available : L10n.tr.outOfStock,
              fontSize: sizer.w(12),
              maxLines: 2,
              color: inStock == true ? AppColor.greenText : AppColor.redIcon,
              fontWeight: FontWeight.w500,
            ),
            SizedBox(height: sizer.h(3)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: sizer.w(60),
                  child: MyMontserratText(
                    text: "$price ﷼",
                    fontSize: sizer.w(12),
                    maxLines: 2,
                    color: AppColor.naturalBlack,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                ReusableButton2(
                  isEnable: true,
                  onTap: onTap,
                  height: sizer.w(25),
                  width: sizer.w(54),
                  text: L10n.tr.buy,
                  textColor: AppColor.white,
                  borderRadius: sizer.w(9),
                  fontSize: sizer.w(12),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}







