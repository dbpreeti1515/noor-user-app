import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/customer_app/explore_market_place/market_categories_section/controllers/subcategory_controller.dart';
import 'package:seer_app/utils/components/app_bar/simple_appbar.dart';
import 'package:seer_app/utils/components/empty_state/empty_state_widget.dart';
import 'package:seer_app/utils/components/shimmer/app_shimmer_effect.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class SubcategoryScreen extends StatelessWidget {
  final String categoryId;
  final String categoryName;
  final String categoryImage;
  const SubcategoryScreen({
    super.key,
    required this.categoryId,
    required this.categoryName,
    required this.categoryImage,
  });

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    final controller = Get.put(SubcategoryController());

    // Set category context
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.getSubCategories(categoryId);
    });

    return Scaffold(
      backgroundColor: AppColor.white,
      appBar: SimpleAppbar(
        title: L10n.tr.subcategory,
        leadingIcon: Icon(Icons.arrow_back),
        leadingTap: () {
          context.pop();
        },
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: sizer.w(21)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: sizer.h(20)),
              MyMontserratText(
                text: categoryName,
                fontSize: sizer.w(18),
                color: AppColor.greenText,
                fontWeight: FontWeight.w700,
              ).animate().fade().slideX(begin: -0.1),
              SizedBox(height: sizer.h(10)),
              Obx(() {
                if (controller.isSubCategoryLoading.value) {
                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: sizer.w(12),
                      mainAxisSpacing: sizer.h(12),
                      childAspectRatio: 2.8,
                    ),
                    itemCount: 20,
                    itemBuilder: (context, index) {
                      return Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: sizer.w(12),
                          vertical: sizer.h(10),
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: AppColor.grey.withValues(alpha: 0.15),
                          ),
                        ),
                        child: Row(
                          children: [
                            AppShimerEffect.buildDefaultShimmer(
                              width: sizer.h(40),
                              height: sizer.h(40),
                              radius: 12,
                            ),

                            SizedBox(width: sizer.w(10)),
                            Expanded(
                              child: AppShimerEffect.buildDefaultShimmer(
                                width: sizer.w(80),
                                height: sizer.h(12),
                                radius: 6,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ).animate().fade().slideY(begin: 0.1);
                }

                if (controller.subCategoryList.isEmpty) {
                  return EmptyStateWidget(
                    title: L10n.tr.noSubCategoriesFound,
                    description:
                        L10n.tr.therearenoSubCategoriesavailableatthemoment,
                    iconPath: AppSvg.noProduct,
                    height: sizer.h(600),
                  ).animate().fade().slideY(begin: 0.1);
                }

                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: sizer.w(12),
                    mainAxisSpacing: sizer.h(12),
                    childAspectRatio: 2.8,
                  ),
                  itemCount: controller.subCategoryList.length,
                  itemBuilder: (context, index) {
                    final subCategory = controller.subCategoryList[index];

                    return InkWell(
                      borderRadius: BorderRadius.circular(16),
                      onTap: () {
                        context.pushNamed(
                          RouteConstants.marketProductList,
                          extra: {
                            'categoryId': controller.categoryId,
                            'subCategoryId': subCategory.sId,
                            'name': subCategory.name,
                          },
                        );
                      },
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: sizer.w(12),
                          vertical: sizer.h(10),
                        ),
                        decoration: BoxDecoration(
                          color: AppColor.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: AppColor.grey.withValues(alpha: 0.15),
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              height: sizer.h(40),
                              width: sizer.h(40),
                              decoration: BoxDecoration(
                                color: AppColor.greenText.withValues(
                                  alpha: 0.08,
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              padding: const EdgeInsets.all(8),
                              child: Image.network(
                                subCategory.icon ?? "",
                                fit: BoxFit.contain,
                                errorBuilder:
                                    (_, __, ___) => const Icon(Icons.category),
                                loadingBuilder: (
                                  context,
                                  child,
                                  loadingProgress,
                                ) {
                                  if (loadingProgress == null) {
                                    return child;
                                  }

                                  return Center(
                                    child: Container(
                                      width: sizer.w(52),
                                      height: sizer.w(52),
                                      decoration: BoxDecoration(
                                        color: Colors.transparent,
                                        borderRadius: BorderRadius.circular(
                                          100,
                                        ),
                                      ),
                                      child: CircularProgressIndicator(
                                        strokeWidth: 1.5,
                                        color: AppColor.containerColor2,
                                        value:
                                            loadingProgress
                                                        .expectedTotalBytes !=
                                                    null
                                                ? loadingProgress
                                                        .cumulativeBytesLoaded /
                                                    loadingProgress
                                                        .expectedTotalBytes!
                                                : null,
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),

                            SizedBox(width: sizer.w(10)),

                            Expanded(
                              child: MyMontserratText(
                                text: subCategory.name ?? "",
                                fontSize: sizer.w(13),
                                fontWeight: FontWeight.w600,
                                color: AppColor.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
