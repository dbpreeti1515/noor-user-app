import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/shimmer/app_shimmer_effect.dart';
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
        width: sizer.w(150),
        padding: EdgeInsets.all(sizer.w(10)),

        /// IMPORTANT: Give FIXED HEIGHT
        // height: sizer.h(100),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(sizer.w(16)),
          border: Border.all(width: 1, color: AppColor.border2),
          color: AppColor.white,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// IMAGE
            Container(
              height: sizer.h(90),
              alignment: Alignment.center,
              child:
                  imageUrl != null && imageUrl!.isNotEmpty
                      ? CachedNetworkImage(
                        imageUrl: imageUrl!,
                        fit: BoxFit.contain,
                        width: double.infinity,
                        placeholder:
                            (context, url) =>
                                AppShimerEffect.buildDefaultShimmer(
                                  width: double.infinity,
                                  height: sizer.h(100),
                                  radius: 10,
                                ),
                        errorWidget:
                            (context, url, error) => SvgPicture.asset(
                              AppSvg.emptyProduct,
                              height: sizer.h(80),
                            ),
                      )
                      : SvgPicture.asset(
                        AppSvg.emptyProduct,
                        height: sizer.h(80),
                      ),
            ),

            SizedBox(height: sizer.h(4)),

            /// PRODUCT NAME (Flexible)
            MyMontserratText(
              text: productName,
              fontSize: sizer.w(14),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              color: AppColor.naturalBlack,
              fontWeight: FontWeight.w600,
            ),

            // SizedBox(height: sizer.h(3)),

            /// STOCK
            MyMontserratText(
              text: inStock == true ? L10n.tr.available : L10n.tr.outOfStock,
              fontSize: sizer.w(11),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              color: inStock == true ? AppColor.greenText : AppColor.redIcon,
              fontWeight: FontWeight.w500,
            ),

            const Spacer(),

            /// PRICE + BUTTON
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: MyMontserratText(
                    text: "$price ﷼",
                    fontSize: sizer.w(12),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    color: AppColor.naturalBlack,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                // SizedBox(width: sizer.w(4)),
                Flexible(
                  child: ReusableButton2(
                    isEnable: true,
                    onTap: onTap,
                    height: sizer.w(24),
                    width: sizer.w(50),
                    text: L10n.tr.buy,
                    textColor: AppColor.white,
                    borderRadius: sizer.w(8),
                    fontSize: sizer.w(11),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
// class ProductCard extends StatelessWidget {
//   final String? imageUrl;
//   final bool? inStock;
//   final String productName;
//   final String price;
//   final void Function()? onTap;
//   const ProductCard({
//     super.key,
//     this.imageUrl,
//     this.inStock,
//     required this.productName,
//     required this.price,
//     this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final sizer = AppSizer(context);
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         // color: AppColor.redAlert,
//         width: sizer.w(150),
//         padding: EdgeInsets.all(sizer.w(11)),
//         // decoration: BoxDecoration(
//         //   borderRadius: BorderRadius.circular(sizer.w(16)),
//         //   border: Border.all(width: 1, color: AppColor.border2),
//         //   color: AppColor.white,
//         // ),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.start,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Container(
//               alignment: Alignment.center,
//               height: sizer.h(120),
//               padding: EdgeInsets.all(sizer.w(9)),
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(sizer.w(13)),
//               ),
//               child:
//                   imageUrl != null && imageUrl!.isNotEmpty
//                       ? CachedNetworkImage(
//                         imageUrl: imageUrl!,
//                         fit: BoxFit.cover,
//                         height: sizer.h(140),
//                         width: double.infinity,
//                         memCacheHeight: (sizer.h(100) * 4).toInt(),
//                         placeholder:
//                             (context, url) =>
//                                 AppShimerEffect.buildDefaultShimmer(
//                                   width: double.infinity,
//                                   height: sizer.h(120),
//                                   radius: 10,
//                                 ),
//                         errorWidget:
//                             (context, url, error) => Center(
//                               child: SvgPicture.asset(
//                                 AppSvg.emptyProduct,
//                                 fit: BoxFit.contain,
//                                 height: sizer.h(90),
//                                 width: sizer.w(116),
//                               ),
//                             ),
//                       )
//                       : Center(
//                         child: SvgPicture.asset(
//                           AppSvg.emptyProduct,
//                           fit: BoxFit.contain,
//                           height: sizer.h(90),
//                           width: sizer.w(116),
//                         ),
//                       ),
//             ),

//             SizedBox(height: sizer.h(4)),

//             MyMontserratText(
//               text: productName,
//               fontSize: sizer.w(14),
//               maxLines: 2,
//               color: AppColor.naturalBlack,
//               fontWeight: FontWeight.w600,
//             ),
//             SizedBox(height: sizer.h(3)),

//             MyMontserratText(
//               text: inStock == true ? L10n.tr.available : L10n.tr.outOfStock,
//               fontSize: sizer.w(12),
//               maxLines: 2,
//               color: inStock == true ? AppColor.greenText : AppColor.redIcon,
//               fontWeight: FontWeight.w500,
//             ),
//             SizedBox(height: sizer.h(3)),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 SizedBox(
//                   width: sizer.w(60),
//                   child: MyMontserratText(
//                     text: "$price ﷼",
//                     fontSize: sizer.w(12),
//                     maxLines: 2,
//                     color: AppColor.naturalBlack,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//                 ReusableButton2(
//                   isEnable: true,
//                   onTap: onTap,
//                   height: sizer.w(25),
//                   width: sizer.w(54),
//                   text: L10n.tr.buy,
//                   textColor: AppColor.white,
//                   borderRadius: sizer.w(9),
//                   fontSize: sizer.w(12),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
