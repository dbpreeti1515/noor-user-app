import 'package:seer_app/utils/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/customer_app/join_as_a_seller/seller_product_section/controllers/seller_product_controller.dart';
import 'package:seer_app/features/customer_app/join_as_a_seller/seller_product_section/models/seller_product_model.dart';
import 'package:seer_app/utils/components/container/status_container.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/components/image/app_cache_image.dart';

class ProductViewListtile extends StatelessWidget {
  final SellerProductModel product;
  const ProductViewListtile({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    return SizedBox(
      height: sizer.w(69),
      width: sizer.w(43),
      child: ListTile(
        leading: Container(
          width: sizer.w(56),
          height: sizer.w(56),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(sizer.w(11)),
          ),
          clipBehavior: Clip.hardEdge,
          child:
              (product.images != null && product.images!.isNotEmpty)
                  ? AppCacheImage(
                    image: product.images![0],
                    isNetworkImage: true,
                    width: sizer.w(56),
                    height: sizer.w(56),
                    fit: BoxFit.cover,
                  )
                  : Container(
                    color: AppColor.grey.withAlpha((0.1 * 255).round()),
                    child: Center(
                      child: SvgPicture.asset(
                        AppSvg.emptyProduct,
                        width: sizer.w(30),
                        height: sizer.w(30),
                      ),
                    ),
                  ),
        ),
        title: MyMontserratText(
          text: product.name ?? '',
          fontSize: sizer.w(16),
          fontWeight: FontWeight.w700,
          color: AppColor.black,
        ),
        subtitle: MyMontserratText(
          text: 'ï·¼ ${product.price ?? '0'}',
          fontSize: sizer.w(14),
          fontWeight: FontWeight.w400,
          color: AppColor.greenText,
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            InkWell(
              onTap: () async {
                final result = await context.push(
                  AppRouter.addProduct,
                  extra: product,
                );
                if (result != null) {
                  final controller = Get.find<SellerProductController>();
                  controller.onRefresh();
                }
              },
              child: Container(
                padding: EdgeInsets.all(sizer.w(5)),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColor.buttonColor.withAlpha((0.1 * 255).round()),
                ),
                child: Icon(
                  Icons.edit,
                  color: AppColor.buttonColor,
                  size: sizer.w(20),
                ),
              ),
            ),
            SizedBox(width: sizer.w(10)),
            StatusContainer(
              containerColor:
                  product.inStock == true
                      ? AppColor.greenText.withAlpha((0.1 * 255).round())
                      : AppColor.redIcon.withAlpha((0.1 * 255).round()),
              textColor:
                  product.inStock == true
                      ? AppColor.greenText
                      : AppColor.redIcon,
              title:
                  product.inStock == true
                      ? L10n.tr.inStock
                      : L10n.tr.outOfStock,
            ),
          ],
        ),
      ),
    );
  }
}
