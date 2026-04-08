import 'package:seer_app/utils/routes/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/features/customer_app/explore_market_place/home_dashboard_section/controllers/market_dashboard_controller.dart';
import 'package:seer_app/features/customer_app/explore_market_place/home_dashboard_section/views/widgets/category_empty_state.dart';
import 'package:seer_app/utils/components/shimmer/app_shimmer_effect.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class CategoryListView extends StatelessWidget {
  CategoryListView({super.key});

  final MarketDashboardController controller =
      Get.find<MarketDashboardController>();

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);

    return SizedBox(
      height: sizer.h(160),
      child: Obx(() {
        if (controller.isLoading.value) {
          return AppShimerEffect.buildCategoryListShimmer(context);
        }

        if (controller.categories.isEmpty) {
          return const CategoryEmptyState();
        }

        return ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: controller.categories.length,
          separatorBuilder: (_, __) => SizedBox(width: sizer.w(16)),
          itemBuilder: (context, index) {
            final item = controller.categories[index];
            return CategoryItem(
              iconPath: item.icon!,
              label: item.name!,
              onTap: () {
                context.pushNamed(
                  RouteConstants.marketSubCategory,
                  extra: {
                    'categoryId': item.sId,
                    'name': item.name,
                    'image': item.icon,
                  },
                );
              },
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
