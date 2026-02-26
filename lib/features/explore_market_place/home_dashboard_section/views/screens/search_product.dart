import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/explore_market_place/home_dashboard_section/controllers/market_product_detail_controller.dart';
import 'package:seer_app/features/explore_market_place/home_dashboard_section/controllers/search_controller.dart';
import 'package:seer_app/features/explore_market_place/home_dashboard_section/views/widgets/product_card.dart';
import 'package:seer_app/utils/components/empty_state/empty_state_widget.dart';
import 'package:seer_app/utils/components/shimmer/app_shimmer_effect.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/custom_text_field.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

class SearchProduct extends StatelessWidget {
  const SearchProduct({super.key});

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    final controller = Get.put(MarketSearchProductController());
    final detailController = Get.put(MarketProductDetailController());

    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(sizer.w(21)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.max,
          children: [
            SizedBox(height: sizer.w(43)),
            Row(
              children: [
                InkWell(
                  onTap: () {
                    context.pop();
                    controller.clearSearch();
                  },
                  child: SvgPicture.asset(AppSvg.backIcon),
                ),
                SizedBox(width: sizer.w(11)),
                Expanded(
                  child: CustomTextField(
                    controller: controller.searchController,
                    autofocus: true,
                    textFieldColor: AppColor.textFieldColor4,
                    cursorWidth: 1,
                    cursorColor: AppColor.grey,
                    cursorHeight: sizer.w(21),
                    hintText: L10n.tr.findTheBestDeals,
                    hintSize: sizer.w(14),
                    hintWeight: FontWeight.w600,
                    hintTextColor: AppColor.borderColor,
                    borderRadius: sizer.w(9),
                    prefixIcon: SvgPicture.asset(
                      AppSvg.searchIcon,
                      fit: BoxFit.scaleDown,
                    ),
                    // suffixIcon: SvgPicture.asset(
                    //   AppSvg.filter,
                    //   fit: BoxFit.scaleDown,
                    // ),
                  ),
                ),
              ],
            ),
            SizedBox(height: sizer.h(15)),
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value) {
                  return GridView.builder(
                    padding: EdgeInsets.symmetric(vertical: sizer.w(21)),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: sizer.w(86) / sizer.w(100),
                      crossAxisSpacing: sizer.w(17),
                      mainAxisSpacing: sizer.w(17),
                    ),
                    itemCount: 6,
                    itemBuilder: (context, index) {
                      return AppShimerEffect.buildProductListShimmer(context);
                    },
                  );
                }

                if (controller.productList.isEmpty &&
                    controller.searchController.text.isNotEmpty) {
                  return EmptyStateWidget(
                    title: L10n.tr.thereisnoprod,
                    description: "",
                    iconPath: AppSvg.noProduct,
                  );
                }

                if (controller.productList.isEmpty) {
                  return Center(
                    child: MyMontserratText(
                      text: L10n.tr.searchforproducts,
                      fontSize: sizer.w(16),
                      color: AppColor.grey,
                      fontWeight: FontWeight.w500,
                    ),
                  );
                }

                return GridView.builder(
                  controller: controller.scrollController,
                  padding: EdgeInsets.symmetric(vertical: sizer.w(21)),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: sizer.w(95) / sizer.w(110),
                    crossAxisSpacing: sizer.w(20),
                    mainAxisSpacing: sizer.w(20),
                  ),
                  itemCount:
                      controller.productList.length +
                      (controller.isMoreLoading.value ? 1 : 0),
                  itemBuilder: (context, index) {
                    if (index == controller.productList.length) {
                      return Center(
                        child: CircularProgressIndicator(
                          color: AppColor.primaryColor1,
                        ),
                      );
                    }
                    final product = controller.productList[index];
                    return ProductCard(
                      onTap:
                          () => detailController.getProductDetail(
                            context,
                            product.sId ?? '',
                          ),
                      imageUrl: product.images?.first ?? '',
                      inStock: product.inStock ?? false,
                      productName: product.name ?? '',
                      price: product.price?.toStringAsFixed(2) ?? '',
                    );
                    // FilterProductCard(
                    //   imageUrl:
                    //       (product.images != null && product.images!.isNotEmpty)
                    //           ? product.images!.first
                    //           : null,
                    //   productName: product.name ?? '',
                    //   price: product.price?.toString() ?? '',
                    //   onTap: () {
                    //     // detailController.getProductDetail(
                    //     //   context,
                    //     //   product.sId ?? '',
                    //     // );
                    //   },
                    // );
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
