import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/explore_market_place/market_categories_section/controllers/subcategory_controller.dart';
import 'package:seer_app/utils/components/appbar/simple_appbar.dart';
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

  const SubcategoryScreen({
    super.key,
    required this.categoryId,
    required this.categoryName,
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
                  return ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: 10,
                    separatorBuilder:
                        (context, index) => Divider(
                          color: AppColor.grey.withValues(alpha: 0.2),
                          height: sizer.h(1),
                        ),
                    itemBuilder: (context, index) {
                      return ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: AppShimerEffect.buildDefaultShimmer(
                          width: sizer.w(150),
                          height: sizer.h(15),
                        ),
                        trailing: AppShimerEffect.buildDefaultShimmer(
                          width: sizer.w(20),
                          height: sizer.w(20),
                          radius: 5,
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
                    height: sizer.h(440),
                  ).animate().fade().slideY(begin: 0.1);
                }

                return ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount:
                      controller.subCategoryList.length +
                      (controller.isMoreLoading.value ? 1 : 0),
                  separatorBuilder:
                      (context, index) => Divider(
                        color: AppColor.grey.withValues(alpha: 0.2),
                        height: sizer.h(1),
                      ),
                  itemBuilder: (context, index) {
                    if (index == controller.subCategoryList.length) {
                      return Padding(
                        padding: EdgeInsets.symmetric(vertical: sizer.h(10)),
                        child: const Center(
                          child: CircularProgressIndicator(
                            color: AppColor.greenText,
                          ),
                        ),
                      );
                    }
                    final subCategory = controller.subCategoryList[index];
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: MyMontserratText(
                        text: subCategory.name ?? "",
                        fontSize: sizer.w(14),
                        color: AppColor.black,
                        fontWeight: FontWeight.w500,
                      ),
                      trailing: const Icon(
                        Icons.arrow_forward_ios,
                        size: 16,
                        color: AppColor.black,
                      ),
                      onTap: () {
                        // Navigate to product list for this subcategory
                        context.pushNamed(
                          RouteConstants.marketProductList,
                          extra: {
                            'categoryId': controller.categoryId,
                            'subCategoryId':
                                controller.subCategoryList[index].sId,
                            'name': controller.subCategoryList[index].name,
                          },
                        );
                        print(
                          "navighate------------++++++++++++++++++++++++:😋 ${controller.categoryId}",
                        );
                        print(
                          "subCategoryId: ${controller.subCategoryList[index].sId}",
                        );
                        print(
                          "name: ${controller.subCategoryList[index].name}",
                        );
                      },
                    ).animate().fade(delay: (index * 2).ms).slideX(begin: 0.1);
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
