import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/explore_market_place/home_dashboard_section/controllers/market_product_detail_controller.dart';
import 'package:seer_app/features/explore_market_place/market_categories_section/controllers/subcategory_controller.dart';
import 'package:seer_app/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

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
    final detailController = Get.put(MarketProductDetailController());

    // Set category context
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.setCategory(categoryId, categoryName);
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

      body: Padding(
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
            ),
            SizedBox(height: sizer.h(10)),
            Expanded(
              child: Obx(() {
                if (controller.isLoading.value &&
                    controller.productList.isEmpty) {
                  return const Center(
                    child: CircularProgressIndicator(color: AppColor.greenText),
                  );
                }

                if (controller.productList.isEmpty) {
                  return Center(
                    child: MyMontserratText(
                      text: "No products found in this category",
                      fontSize: sizer.w(14),
                      color: AppColor.grey,
                    ),
                  );
                }

                return ListView.separated(
                  controller: controller.scrollController,
                  itemCount:
                      controller.productList.length +
                      (controller.isMoreLoading.value ? 1 : 0),
                  separatorBuilder:
                      (context, index) => Divider(
                        color: AppColor.grey.withOpacity(0.2),
                        height: sizer.h(1),
                      ),
                  itemBuilder: (context, index) {
                    if (index == controller.productList.length) {
                      return const Center(
                        child: Padding(
                          padding: EdgeInsets.all(8.0),
                          child: CircularProgressIndicator(
                            color: AppColor.greenText,
                          ),
                        ),
                      );
                    }

                    final product = controller.productList[index];
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: MyMontserratText(
                        text: product.name ?? "",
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
                        detailController.getProductDetail(
                          context,
                          product.sId ?? '',
                        );
                      },
                    );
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
