import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/explore_market_place/market_categories_section/controllers/market_category_controller.dart';
import 'package:seer_app/features/explore_market_place/market_categories_section/views/widgets/category_product_container.dart';
import 'package:seer_app/utils/components/appbar/transparent_app_bar.dart';
import 'package:seer_app/utils/components/shimmer/app_shimmer_effect.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/custom_text_field.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/routes/route_constant.dart';
import 'package:seer_app/utils/components/empty_state/empty_state_widget.dart';
import 'package:seer_app/features/explore_market_place/market_categories_section/views/widgets/see_all_category_container.dart';

class MarketCategoryScreen extends StatelessWidget {
  const MarketCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var controller = Get.put(MarketCategoryController());
    final sizer = AppSizer(context);
    return Scaffold(
      backgroundColor: AppColor.containerColor2.withAlpha((.001 * 255).round()),
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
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
              hintText: L10n.tr.findTheBestDeals,
              hintSize: sizer.w(14),
              hintWeight: FontWeight.w600,
              hintTextColor: AppColor.borderColor,
              borderRadius: sizer.w(9),
              prefixIcon: SvgPicture.asset(
                AppSvg.searchIcon,
                fit: BoxFit.scaleDown,
              ),
            ),

            SizedBox(height: sizer.h(18)),
            Expanded(
              child: RefreshIndicator(
                onRefresh: () async {
                  await controller.getCategoryGroups();
                },
                color: AppColor.greenText,
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: sizer.w(1)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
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
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(height: sizer.h(10)),
                                      AppShimerEffect.buildDefaultShimmer(
                                        width: sizer.w(130),
                                        height: sizer.h(15),
                                      ),
                                      SizedBox(height: sizer.h(18)),
                                      GridView.builder(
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
                              );
                            }

                            if (controller.categoryGroups.isEmpty) {
                              return EmptyStateWidget(
                                title: "No Categories Found",
                                description:
                                    "There are no categories available at the moment.",
                                iconPath: AppSvg.noProduct,
                                height: sizer.h(440),
                              );
                            }

                            return ListView.separated(
                              shrinkWrap: true,
                              physics: NeverScrollableScrollPhysics(),
                              itemCount: controller.categoryGroups.length,
                              separatorBuilder:
                                  (context, index) =>
                                      SizedBox(height: sizer.h(18)),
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
                                      GridView.builder(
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
                                        itemCount:
                                            (() {
                                              final total =
                                                  group.subCategories!.length;
                                              // Show at most 7 items + See All (total 8)
                                              return (total > 7 ? 7 : total) +
                                                  1;
                                            })(),
                                        itemBuilder: (context, subIndex) {
                                          final total =
                                              group.subCategories!.length;
                                          final currentItemCount =
                                              (total > 7 ? 7 : total) + 1;

                                          if (subIndex ==
                                              currentItemCount - 1) {
                                            return SeeAllCategoryContainer(
                                              onTap: () {
                                                context.push(
                                                  AppRoutes.marketSubCategory,
                                                  extra: {
                                                    'categoryId': group.Id,
                                                    'name': group.name,
                                                  },
                                                );
                                                print(
                                                  "categoryId++++++++++++++++++++++++:😁😁😀😋😏 ${group.Id}",
                                                );
                                                print(
                                                  "subCategoryId: ${group.subCategories![subIndex].sId}",
                                                );
                                              },
                                            );
                                          }

                                          final subCategory =
                                              group.subCategories![subIndex];
                                          return CategoryProductContainer(
                                            imageUrl: subCategory.icon ?? "",
                                            title:
                                                subCategory.name ?? "Unknown",
                                            onTap: () {
                                              context.pushNamed(
                                                RouteConstants
                                                    .marketProductList,
                                                extra: {
                                                  'categoryId': group.Id,
                                                  'subCategoryId':
                                                      subCategory.sId,
                                                  'name': subCategory.name,
                                                },
                                              );
                                              print(
                                                "navighate direct to product list: categoryId: ${group.Id}, subCategoryId: ${subCategory.sId}",
                                              );
                                            },
                                          );
                                        },
                                      )
                                    else
                                      Container(
                                        width: double.infinity,
                                        padding: EdgeInsets.symmetric(
                                          vertical: sizer.h(20),
                                        ),
                                        decoration: BoxDecoration(
                                          color: AppColor.grey.withValues(
                                            alpha: 0.05,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            sizer.w(10),
                                          ),
                                        ),
                                        child: Center(
                                          child: MyMontserratText(
                                            text:
                                                "No items in ${group.name ?? 'this category'}",
                                            fontSize: sizer.w(12),
                                            color: AppColor.grey,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ),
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
            ),
          ],
        ),
      ),
    );
  }
}
