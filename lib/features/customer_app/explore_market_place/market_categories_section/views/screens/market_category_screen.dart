import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/customer_app/explore_market_place/market_categories_section/controllers/market_category_controller.dart';
import 'package:seer_app/features/customer_app/explore_market_place/market_categories_section/views/widgets/category_product_container.dart';
import 'package:seer_app/utils/components/app_bar/transparent_app_bar.dart';
import 'package:seer_app/utils/components/shimmer/app_shimmer_effect.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/animated_search_field.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_json.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/routes/route_constant.dart';
import 'package:seer_app/utils/components/empty_state/empty_state_widget.dart';
import 'package:seer_app/features/customer_app/explore_market_place/market_categories_section/views/widgets/see_all_category_container.dart';

class MarketCategoryScreen extends StatefulWidget {
  const MarketCategoryScreen({super.key});

  @override
  State<MarketCategoryScreen> createState() => _MarketCategoryScreenState();
}

class _MarketCategoryScreenState extends State<MarketCategoryScreen> {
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
    var controller = Get.put(MarketCategoryController());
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
          body: SmartRefresher(
            controller: _refreshController,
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
            onRefresh: () async {
              await controller.getCategoryGroups();
              _refreshController.refreshCompleted();
            },
            child: ListView(
              padding: EdgeInsets.symmetric(horizontal: sizer.w(21)),
              shrinkWrap: true,
              children: [
                SizedBox(height: sizer.h(18)),
                MyMontserratText(
                  text: L10n.tr.categories,
                  fontSize: sizer.w(20),
                  color: AppColor.black,
                  fontWeight: FontWeight.w700,
                ),
                SizedBox(height: sizer.h(5)),
                GetBuilder<MarketCategoryController>(
                  builder: (controller) {
                    if (controller.isLoading.value) {
                      return ListView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: 1,
                        itemBuilder: (context, index) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(height: sizer.h(10)),
                              AppShimerEffect.buildDefaultShimmer(
                                width: sizer.w(130),
                                height: sizer.h(15),
                              ),
                              SizedBox(height: sizer.h(18)),
                              GridView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                gridDelegate:
                                    SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 4,
                                      childAspectRatio:
                                          sizer.w(86) / sizer.w(129),
                                      crossAxisSpacing: sizer.w(17),
                                      mainAxisSpacing: sizer.w(17),
                                    ),
                                itemCount: 4,
                                itemBuilder: (context, index) {
                                  return Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      AppShimerEffect.buildDefaultShimmer(
                                        width: sizer.w(86),
                                        height: sizer.w(86),
                                        radius: sizer.w(13),
                                      ),
                                      SizedBox(height: sizer.h(8)),
                                      AppShimerEffect.buildDefaultShimmer(
                                        width: sizer.w(50),
                                        height: sizer.w(10),
                                      ),
                                      SizedBox(height: sizer.h(8)),
                                      AppShimerEffect.buildDefaultShimmer(
                                        width: sizer.w(60),
                                        height: sizer.w(10),
                                      ),
                                    ],
                                  );
                                },
                              ),
                              SizedBox(height: sizer.h(18)),
                              GridView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                gridDelegate:
                                    SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 4,
                                      childAspectRatio:
                                          sizer.w(86) / sizer.w(129),
                                      crossAxisSpacing: sizer.w(17),
                                      mainAxisSpacing: sizer.w(17),
                                    ),
                                itemCount: 4,
                                itemBuilder: (context, index) {
                                  return Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      AppShimerEffect.buildDefaultShimmer(
                                        width: sizer.w(86),
                                        height: sizer.w(86),
                                        radius: sizer.w(13),
                                      ),
                                      SizedBox(height: sizer.h(8)),
                                      AppShimerEffect.buildDefaultShimmer(
                                        width: sizer.w(50),
                                        height: sizer.w(10),
                                      ),
                                      SizedBox(height: sizer.h(8)),
                                      AppShimerEffect.buildDefaultShimmer(
                                        width: sizer.w(60),
                                        height: sizer.w(10),
                                      ),
                                    ],
                                  );
                                },
                              ),
                            ],
                          );
                        },
                      ).animate().fade().slideX(begin: 0.1);
                    }

                    if (controller.categoryGroups.isEmpty) {
                      return EmptyStateWidget(
                        title: L10n.tr.noCategoriesFound,
                        description:
                            L10n.tr.therearenocategoriesavailableatthemoment,
                        iconPath: AppSvg.noProduct,
                        height: sizer.h(440),
                      ).animate().fade().slideX(begin: 0.1);
                    }

                    return ListView.separated(
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: controller.categoryGroups.length,
                      separatorBuilder:
                          (context, index) => SizedBox(height: sizer.h(20)),
                      itemBuilder: (context, index) {
                        final group = controller.categoryGroups[index];
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            MyMontserratText(
                              text: group.name ?? "Unnamed Category",
                              fontSize: sizer.w(14),
                              color: AppColor.black,
                              fontWeight: FontWeight.w600,
                            ),
                            SizedBox(height: sizer.h(18)),
                            if (group.subCategories != null &&
                                group.subCategories!.isNotEmpty)
                              Builder(
                                builder: (context) {
                                  final subCategories =
                                      group.subCategories ?? [];
                                  final total = subCategories.length;

                                  /// ✅ SHOW "SEE ALL" ONLY IF MORE THAN 7
                                  final showSeeAll = total > 7;

                                  /// ✅ TOTAL ITEMS TO DISPLAY
                                  final displayCount = showSeeAll ? 8 : total;

                                  return GridView.builder(
                                    shrinkWrap: true,
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    gridDelegate:
                                        SliverGridDelegateWithFixedCrossAxisCount(
                                          crossAxisCount: 4,
                                          childAspectRatio:
                                              sizer.w(86) / sizer.w(129),
                                          crossAxisSpacing: sizer.w(17),
                                          mainAxisSpacing: sizer.w(17),
                                        ),
                                    itemCount: displayCount,
                                    itemBuilder: (context, subIndex) {
                                      /// ✅ SEE ALL BUTTON
                                      if (showSeeAll && subIndex == 7) {
                                        return SeeAllCategoryContainer(
                                          onTap: () {
                                            context.pushNamed(
                                              RouteConstants.marketSubCategory,
                                              extra: {
                                                'categoryId': group.id,
                                                'name': group.name,
                                                'image': group.icon,
                                              },
                                            );
                                          },
                                        ).animate().fade().slideX(begin: 0.1);
                                      }

                                      /// ✅ SAFE INDEX CHECK (VERY IMPORTANT)
                                      if (subIndex >= subCategories.length) {
                                        return const SizedBox();
                                      }

                                      final subCategory =
                                          subCategories[subIndex];

                                      return CategoryProductContainer(
                                        imageUrl: subCategory.icon ?? "",
                                        title: subCategory.name ?? "Unknown",
                                        onTap: () {
                                          context.pushNamed(
                                            RouteConstants.marketProductList,
                                            extra: {
                                              'categoryId': group.id,
                                              'subCategoryId': subCategory.sId,
                                              'name': subCategory.name,
                                            },
                                          );
                                          log(
                                            "navigate: categoryId: ${group.id}, subCategoryId: ${subCategory.sId}",
                                          );
                                        },
                                      ).animate().fade().slideX(begin: 0.1);
                                    },
                                  );
                                },
                              )
                            //old code
                            // GridView.builder(
                            //   shrinkWrap: true,
                            //   physics: const NeverScrollableScrollPhysics(),
                            //   gridDelegate:
                            //       SliverGridDelegateWithFixedCrossAxisCount(
                            //         crossAxisCount: 4,
                            //         childAspectRatio:
                            //             sizer.w(86) / sizer.w(129),
                            //         crossAxisSpacing: sizer.w(17),
                            //         mainAxisSpacing: sizer.w(17),
                            //       ),
                            //   itemCount:
                            //       (() {
                            //         final total = group.subCategories!.length;
                            //         // Show at most 7 items + See All (total 8)
                            //         return (total > 7 ? 7 : total) + 1;
                            //       })(),
                            //   itemBuilder: (context, subIndex) {
                            //     final total = group.subCategories!.length;
                            //     /// ✅ SHOW SEE ALL ONLY IF > 7
                            //     if (total > 7 && subIndex == 7) {
                            //       return SeeAllCategoryContainer(
                            //         onTap: () {
                            //           context.pushNamed(
                            //             RouteConstants.marketSubCategory,
                            //             extra: {
                            //               'categoryId': group.id,
                            //               'name': group.name,
                            //               'image': group.icon,
                            //             },
                            //           );
                            //         },
                            //       ).animate().fade().slideX(begin: 0.1);
                            //     }
                            //     // final currentItemCount =
                            //     //     (total > 7 ? 7 : total) + 1;
                            //     // if (subIndex == currentItemCount - 1) {
                            //     //   return SeeAllCategoryContainer(
                            //     //     onTap: () {
                            //     //       context.pushNamed(
                            //     //         RouteConstants.marketSubCategory,
                            //     //         extra: {
                            //     //           'categoryId': group.id,
                            //     //           'name': group.name,
                            //     //           'image': group.icon,
                            //     //         },
                            //     //       );
                            //     //     },
                            //     //   ).animate().fade().slideX(begin: 0.1);
                            //     // }
                            //     final subCategory =
                            //         group.subCategories![subIndex];
                            //     return CategoryProductContainer(
                            //       imageUrl: subCategory.icon ?? "",
                            //       title: subCategory.name ?? "Unknown",
                            //       onTap: () {
                            //         context.pushNamed(
                            //           RouteConstants.marketProductList,
                            //           extra: {
                            //             'categoryId': group.id,
                            //             'subCategoryId': subCategory.sId,
                            //             'name': subCategory.name,
                            //           },
                            //         );
                            //         log(
                            //           "navighate direct to product list: categoryId: ${group.id}, subCategoryId: ${subCategory.sId}",
                            //         );
                            //       },
                            //     ).animate().fade().slideX(begin: 0.1);
                            //   },
                            // )
                            else
                              Container(
                                width: double.infinity,
                                padding: EdgeInsets.symmetric(
                                  vertical: sizer.h(20),
                                ),
                                decoration: BoxDecoration(
                                  color: AppColor.grey.withValues(alpha: 0.05),
                                  borderRadius: BorderRadius.circular(
                                    sizer.w(10),
                                  ),
                                ),
                                child: Center(
                                  child: MyMontserratText(
                                    text:
                                        "${L10n.tr.noItemsIn} ${group.name} ?? ${L10n.tr.thisCategory}",
                                    fontSize: sizer.w(12),
                                    color: AppColor.grey,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ).animate().fade().slideX(begin: 0.1),
                          ],
                        );
                      },
                    );
                  },
                ),
              ],
            ),
          ),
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
