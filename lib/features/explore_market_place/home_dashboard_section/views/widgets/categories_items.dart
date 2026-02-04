import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/explore_market_place/home_dashboard_section/controllers/categories_items_controller.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:shimmer/shimmer.dart';

class CategoryListView extends StatelessWidget {
  CategoryListView({super.key});

  final CategoriesItemsController controller = Get.put(
    CategoriesItemsController(),
  );

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);

    return SizedBox(
      height: sizer.h(144),
      child: Obx(() {
        if (controller.isLoading.value) {
          return buildCategoryShimmer(context);
        }

        if (controller.categories.isEmpty) {
          return Center(
            child: MyMontserratText(
              text: L10n.tr.noCategoriesFound,
              fontSize: sizer.w(16),
              color: AppColor.black,
              fontWeight: FontWeight.w500,
            ),
          );
        }

        return ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: controller.categories.length,
          separatorBuilder: (_, __) => SizedBox(width: sizer.w(16)),
          itemBuilder: (context, index) {
            final item = controller.categories[index];
            return CategoryItem(
              iconPath: item.icon ?? '',
              label: item.name ?? '',
              onTap: () {},
            );
          },
        );
      }),
    );
  }
}

class CategoryItem extends StatelessWidget {
  final String iconPath;
  final String label;
  final Function()? onTap;

  const CategoryItem({
    super.key,
    required this.iconPath,
    required this.label,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    return InkWell(
      highlightColor: Colors.transparent,
      splashColor: Colors.transparent,
      onTap: onTap,
      child: SizedBox(
        width: sizer.w(70),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: sizer.w(70),
              width: sizer.w(70),
              padding: EdgeInsets.all(sizer.w(13)),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColor.primaryColor2.withValues(alpha: .05),
              ),
              child: Image.network(
                iconPath,
                fit: BoxFit.scaleDown,
                height: sizer.h(40),
                errorBuilder: (context, error, stackTrace) {
                  return SvgPicture.asset(
                    AppSvg.newAntifreez,
                    fit: BoxFit.scaleDown,
                    height: sizer.h(40),
                  );
                },
              ),
            ),
            SizedBox(height: sizer.h(5)),
            MyMontserratText(
              text: label,
              fontSize: sizer.w(12),
              color: AppColor.black,
              fontWeight: FontWeight.w400,
              textAlign: TextAlign.center,
              maxLines: 2,
            ),
          ],
        ),
      ),
    );
  }
}

Widget buildCategoryShimmer(BuildContext context) {
  final sizer = AppSizer(context);

  return SizedBox(
    height: sizer.h(144),
    child: ListView.separated(
      scrollDirection: Axis.horizontal,
      itemCount: 6,
      separatorBuilder: (_, __) => SizedBox(width: sizer.w(16)),
      itemBuilder: (_, index) {
        return Shimmer.fromColors(
          baseColor: AppColor.naturalGrey.withValues(alpha: 0.3),
          highlightColor: AppColor.naturalGrey.withValues(alpha: 0.1),
          child: SizedBox(
            width: sizer.w(70),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  height: sizer.w(70),
                  width: sizer.w(70),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColor.white,
                  ),
                ),
                SizedBox(height: sizer.h(5)),
                Container(
                  height: sizer.w(15),
                  width: sizer.w(70),
                  decoration: BoxDecoration(
                    color: AppColor.white,
                    borderRadius: BorderRadius.circular(sizer.w(5)),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ),
  );
}
