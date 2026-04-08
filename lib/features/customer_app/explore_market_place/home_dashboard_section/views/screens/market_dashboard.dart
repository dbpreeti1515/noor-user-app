import 'package:seer_app/utils/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/customer_app/explore_market_place/home_dashboard_section/controllers/market_dashboard_controller.dart';
import 'package:seer_app/features/customer_app/explore_market_place/home_dashboard_section/controllers/market_product_detail_controller.dart';
import 'package:seer_app/features/common/banner_section/controllers/banner_controller.dart';
import 'package:seer_app/features/customer_app/explore_market_place/home_dashboard_section/views/widgets/categories_items.dart';
import 'package:seer_app/features/customer_app/explore_market_place/home_dashboard_section/views/widgets/category_empty_state.dart';
import 'package:seer_app/features/common/banner_section/screen/image_sliding.dart';
import 'package:seer_app/features/customer_app/explore_market_place/home_dashboard_section/views/widgets/product_card.dart';
import 'package:seer_app/utils/components/shimmer/app_shimmer_effect.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/animated_search_field.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_json.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

import 'package:seer_app/utils/components/app_bar/transparent_app_bar.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class MarketDashboard extends StatefulWidget {
  const MarketDashboard({super.key});

  @override
  State<MarketDashboard> createState() => _MarketDashboardState();
}

class _MarketDashboardState extends State<MarketDashboard> {
  final RefreshController _refreshController = RefreshController(
    initialRefresh: false,
  );

  @override
  void dispose() {
    _refreshController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Get.find<BannerController>().getBanners();
    final productController = Get.put(MarketDashboardController());
    final detailController = Get.put(MarketProductDetailController());
    final sizer = AppSizer(context);
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColor.containerColor2.withAlpha(
          (.001 * 255).round(),
        ),
        body: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) {
            return [
              SliverToBoxAdapter(child: SizedBox(height: sizer.h(10))),
              SliverAppBar(
                floating: true,
                snap: true,
                elevation: 0,
                backgroundColor: Colors.transparent,
                automaticallyImplyLeading: false,
                toolbarHeight: kToolbarHeight,
                flexibleSpace: TransparentAppBar(
                  iconColor: AppColor.greenText,
                  profileColor: AppColor.greenText,
                  notificationIcon: false,
                  profileTap: () {
                    context.pushNamed(RouteConstants.profile);
                  },
                ),
              ),
              SliverToBoxAdapter(child: SizedBox(height: sizer.h(10))),
              SliverPersistentHeader(
                pinned: true,
                delegate: _SliverSearchDelegate(
                  child: Container(
                    color: AppColor.white,
                    padding: EdgeInsets.symmetric(
                      horizontal: sizer.w(21),
                      vertical: sizer.h(1),
                    ),

                    child: AnimatedSearchField(
                      onTap: () {
                        context.pushNamed(RouteConstants.searchProduct);
                      },
                      hintTexts: [
                        L10n.tr.findSearchProduct,
                        "${L10n.tr.searchFor} \"${L10n.tr.oilRage}\"",
                        "${L10n.tr.searchFor} \"${L10n.tr.engineAndTransmit}\"",
                        "${L10n.tr.searchFor} \"${L10n.tr.newSolvent}\"",
                        "${L10n.tr.searchFor} \"${L10n.tr.recycledOil}\"",
                      ],
                      fillColor: AppColor.white,
                      hintWeight: FontWeight.w600,
                      hintTextColor: AppColor.borderColor,
                      hintSize: sizer.w(14),
                      borderRadius: sizer.w(9),
                      prefixIcon: SvgPicture.asset(
                        AppSvg.searchIcon,
                        fit: BoxFit.scaleDown,
                      ),
                    ),
                  ),
                  maxHeight: sizer.h(55),
                  minHeight: sizer.h(55),
                ),
              ),
            ];
          },
          body: Obx(() {
            if (productController.isFirstLoad.value) {
              return Center(
                child: LottieBuilder.asset(
                  AppJson.trolleyLoading,
                  height: sizer.w(80),
                ),
              );
            }

            return SmartRefresher(
              enablePullDown: true,
              enablePullUp: false,
              header: CustomHeader(
                height: 90,
                builder: (_, __) {
                  return Center(
                    child: Lottie.asset(AppJson.refreshTruck, height: 70),
                  );
                },
              ),
              controller: _refreshController,
              onRefresh: () async {
                bool success = await productController.refreshDashboard();
                if (success) {
                  _refreshController.refreshCompleted();
                } else {
                  _refreshController.refreshFailed();
                }
              },
              child: ListView(
                padding: EdgeInsets.symmetric(horizontal: sizer.w(21)),
                physics: const AlwaysScrollableScrollPhysics(),
                shrinkWrap: true,
                children: [
                  SizedBox(height: sizer.h(10)),
                  MyMontserratText(
                    text: L10n.tr.categories,
                    fontSize: sizer.w(16),
                    color: AppColor.black,
                    fontWeight: FontWeight.w700,
                  ).animate().fade().slideX(begin: -0.1),
                  SizedBox(height: sizer.h(14)),
                  CategoryListView()
                      .animate()
                      .fade(delay: 100.ms)
                      .slideX(begin: 0.1),
                  SizedBox(
                    height: sizer.h(205),
                    child: ImageSliding(),
                  ).animate().fade(delay: 200.ms).slideY(begin: 0.1),
                  SizedBox(height: sizer.h(10)),
                  MyMontserratText(
                    text: L10n.tr.allProducts,
                    fontSize: sizer.w(16),
                    color: AppColor.black,
                    fontWeight: FontWeight.w700,
                  ).animate().fade(delay: 300.ms).slideX(begin: -0.1),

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
                        return CategoryEmptyState(title: L10n.tr.thereisnoprod);
                      }
                      return ListView.separated(
                        controller: productController.productListController,
                        scrollDirection: Axis.horizontal,
                        separatorBuilder:
                            (_, __) => SizedBox(width: sizer.w(21)),
                        itemCount:
                            productController.productList.length +
                            (productController.isMoreProductListLoading.value
                                ? 1
                                : 0),
                        itemBuilder: (context, index) {
                          if (index == productController.productList.length) {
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
                          final product = productController.productList[index];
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
                            price: product.price?.toStringAsFixed(2) ?? '',
                          );
                        },
                      );
                    }),
                  ).animate().fade(delay: 300.ms).slideX(begin: 0.1),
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
            );
          }),
        ),
      ),
    );
  }
}

class _SliverSearchDelegate extends SliverPersistentHeaderDelegate {
  final Widget child;
  final double minHeight;
  final double maxHeight;

  _SliverSearchDelegate({
    required this.child,
    required this.minHeight,
    required this.maxHeight,
  });

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return SizedBox.expand(child: child);
  }

  @override
  double get maxExtent => maxHeight;

  @override
  double get minExtent => minHeight;

  @override
  bool shouldRebuild(_SliverSearchDelegate oldDelegate) {
    return maxHeight != oldDelegate.maxHeight ||
        minHeight != oldDelegate.minHeight ||
        child != oldDelegate.child;
  }
}
