import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/explore_market_place/home_dashboard_section/controllers/market_dashboard_controller.dart';
import 'package:seer_app/features/explore_market_place/home_dashboard_section/controllers/market_product_detail_controller.dart';
import 'package:seer_app/features/explore_market_place/home_dashboard_section/views/widgets/categories_items.dart';
import 'package:seer_app/features/explore_market_place/home_dashboard_section/views/widgets/category_empty_state.dart';
import 'package:seer_app/features/explore_market_place/home_dashboard_section/views/widgets/image_sliding.dart';
import 'package:seer_app/features/explore_market_place/home_dashboard_section/views/widgets/product_card.dart';
import 'package:seer_app/utils/components/shimmer/app_shimmer_effect.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/custom_text_field.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_json.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

import '../../../../../utils/components/appbar/transparent_app_bar.dart';

class MarketDashboard extends StatelessWidget {
  const MarketDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final productController = Get.put(MarketDashboardController());
    final detailController = Get.put(MarketProductDetailController());
    final sizer = AppSizer(context);
    return Scaffold(
      backgroundColor: AppColor.containerColor2.withAlpha((.001 * 255).round()),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: TransparentAppBar(
          iconColor: AppColor.greenText,
          profileColor: AppColor.greenText,
          notificationIcon: false,
          profileTap: () {
            context.push(AppRoutes.profile);
          },
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: sizer.w(21)),
        child: Column(
          children: [
            CustomTextField(
              onTap: () {
                context.push(AppRoutes.searchProduct);
              },
              readOnly: true,
              textFieldColor: AppColor.textFieldColor4,
              cursorWidth: 1,
              cursorColor: AppColor.grey,
              cursorHeight: sizer.w(21),
              hintText: L10n.tr.findSearchProduct,
              hintWeight: FontWeight.w600,
              hintTextColor: AppColor.borderColor,
              hintSize: sizer.w(14),
              borderRadius: sizer.w(9),
              prefixIcon: SvgPicture.asset(
                AppSvg.searchIcon,
                fit: BoxFit.scaleDown,
              ),
            ),
            SizedBox(height: sizer.h(10)),
            Expanded(
              child: Obx(() {
                if (productController.isFirstLoad.value) {
                  return Center(
                    child: LottieBuilder.asset(
                      AppJson.trolleyLoading,
                      height: sizer.w(80),
                    ),
                  );
                }

                return RefreshIndicator(
                  color: AppColor.greenText,
                  onRefresh: productController.refreshDashboard,
                  child: SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: sizer.h(10),
                        ), // Added top spacing for scrolling content
                        MyMontserratText(
                          text: L10n.tr.categories,
                          fontSize: sizer.w(16),
                          color: AppColor.black,
                          fontWeight: FontWeight.w700,
                        ),
                        SizedBox(height: sizer.h(14)),
                        CategoryListView(),
                        SizedBox(height: sizer.h(205), child: ImageSliding()),
                        SizedBox(height: sizer.h(10)),
                        MyMontserratText(
                          text: L10n.tr.allProducts,
                          fontSize: sizer.w(16),
                          color: AppColor.black,
                          fontWeight: FontWeight.w700,
                        ),

                        SizedBox(height: sizer.h(10)),
                        SizedBox(
                          height: sizer.h(227),
                          child: Obx(() {
                            if (productController.isProductListLoading.value) {
                              return ListView.separated(
                                scrollDirection: Axis.horizontal,
                                separatorBuilder:
                                    (_, __) => SizedBox(width: sizer.w(21)),
                                itemCount: 3,
                                itemBuilder: (context, index) {
                                  return AppShimerEffect.buildProductListShimmer(
                                    context,
                                  );
                                },
                              );
                            }

                            if (productController.productList.isEmpty) {
                              return const CategoryEmptyState(
                                title: "There is no product",
                              );
                            }
                            return ListView.separated(
                              controller:
                                  productController.productListController,
                              scrollDirection: Axis.horizontal,
                              separatorBuilder:
                                  (_, __) => SizedBox(width: sizer.w(21)),
                              itemCount:
                                  productController.productList.length +
                                  (productController
                                          .isMoreProductListLoading
                                          .value
                                      ? 1
                                      : 0),
                              itemBuilder: (context, index) {
                                if (index ==
                                    productController.productList.length) {
                                  return Center(
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: CircularProgressIndicator(
                                        color: AppColor.greenText,
                                        strokeWidth: 3,
                                      ),
                                    ),
                                  );
                                }
                                final product =
                                    productController.productList[index];
                                return ProductCard(
                                  onTap:
                                      () => detailController.getProductDetail(
                                        context,
                                        product.sId ?? '',
                                      ),
                                  imageUrl:
                                      (product.images != null &&
                                              product.images!.isNotEmpty)
                                          ? product.images!.first
                                          : '',
                                  inStock: product.inStock ?? false,
                                  productName: product.name ?? '',
                                  price:
                                      product.price?.toStringAsFixed(2) ?? '',
                                );
                              },
                            );
                          }),
                        ),
                        SizedBox(height: sizer.h(28)),
                        Align(
                          alignment: Alignment.bottomCenter,
                          child: Padding(
                            padding: EdgeInsets.only(bottom: sizer.h(9)),
                            child: SvgPicture.asset(
                              AppSvg.transparentBg,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        SizedBox(height: sizer.h(28)),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
