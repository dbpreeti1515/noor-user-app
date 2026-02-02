import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:seer_app/features/explore_market_place/home_dashboard_section/controllers/categories_items_controller.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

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
      child: Obx(
        () => ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.symmetric(horizontal: sizer.w(7)),
          itemCount: controller.categories.length,
          separatorBuilder: (_, __) => SizedBox(width: sizer.w(15)),
          itemBuilder: (context, index) {
            final item = controller.categories[index];
            return CategoryItem(
              iconPath: item['icon']!,
              label: item['label']!,
              onTap: () {},
            );
          },
        ),
      ),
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
      child: Container(
        alignment: Alignment.center,
        height: sizer.h(214),
        width: sizer.w(69),
        child: Column(
          children: [
            Container(
              height: sizer.w(95),
              width: sizer.w(95),
              padding: EdgeInsets.all(sizer.w(13)),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColor.primaryColor2.withAlpha((.05 * 255).round()),
              ),
              child: Padding(
                padding: EdgeInsets.all(sizer.w(5)),
                child: SvgPicture.asset(
                  iconPath,
                  colorFilter: ColorFilter.mode(
                    AppColor.primaryColor2,
                    BlendMode.srcIn,
                  ),
                  fit: BoxFit.scaleDown,
                ),
              ),
            ),
            MyMontserratText(
              text: label,
              fontSize: sizer.w(12),
              color: AppColor.black,
              fontWeight: FontWeight.w500,
              textAlign: TextAlign.center,
              maxLines: 2,
            ),
          ],
        ),
      ),
    );
  }
}
