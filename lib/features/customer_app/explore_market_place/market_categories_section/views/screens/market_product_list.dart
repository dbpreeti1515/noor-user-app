import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/customer_app/explore_market_place/home_dashboard_section/controllers/market_product_detail_controller.dart';
import 'package:seer_app/features/customer_app/explore_market_place/market_categories_section/controllers/subcategory_controller.dart';
import 'package:seer_app/features/customer_app/explore_market_place/home_dashboard_section/views/widgets/product_card.dart';
import 'package:seer_app/utils/components/app_bar/simple_appbar.dart';
import 'package:seer_app/utils/components/empty_state/empty_state_widget.dart';
import 'package:seer_app/utils/components/shimmer/app_shimmer_effect.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

class MarketProductList extends StatelessWidget {
  final String? subCategoryId;
  final String? subCategoryName;
  final String? categoryId;

  const MarketProductList({
    super.key,
    this.subCategoryId,
    this.subCategoryName,
    this.categoryId,
  });

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    final controller = Get.put(SubcategoryController());
    final detailController = Get.put(MarketProductDetailController());

    // Set subcategory and fetch products
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.setCategory(categoryId, subCategoryId, subCategoryName);
      controller.getProductList(isInitial: true);
    });

    return Scaffold(
      backgroundColor: AppColor.white,
      appBar: SimpleAppbar(
        title: subCategoryName ?? L10n.tr.noCategoryName,
        leadingIcon: Icon(Icons.arrow_back),
        leadingTap: () {
          context.pop();
        },
      ),
      body: Padding(
        padding: EdgeInsets.all(sizer.w(21)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.max,
          children: [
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
                  ).animate().fade().slideY(begin: 0.1);
                }

                if (controller.productList.isEmpty) {
                  return EmptyStateWidget(
                    title: L10n.tr.thereisnoprod,
                    description: L10n.tr.thereisnoprodDesc,
                    iconPath: AppSvg.noProduct,
                  ).animate().fade().slideY(begin: 0.1);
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
                      imageUrl:
                          (product.images != null && product.images!.isNotEmpty)
                              ? product.images!.first
                              : '',
                      inStock: product.inStock ?? false,
                      productName: product.name ?? '',
                      price: product.price?.toStringAsFixed(2) ?? '',
                    ).animate().fade(delay: (index * 2).ms).slideX(begin: 0.1);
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
