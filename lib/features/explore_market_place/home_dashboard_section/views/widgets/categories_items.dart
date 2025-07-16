import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:seer_app/features/explore_market_place/home_dashboard_section/controllers/categories_items_controller.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';

// category List
class CategoryListView extends StatelessWidget {
  CategoryListView({super.key});

  final CategoriesItemsController controller = Get.put(
    CategoriesItemsController(),
  );

  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.of(context).size;
    return SizedBox(
      height: mq.height * .155,
      child: Obx(
        () => ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.symmetric(horizontal: mq.width * .016),
          itemCount: controller.categories.length,
          separatorBuilder: (_, __) => SizedBox(width: mq.width * .05),
          itemBuilder: (context, index) {
            final item = controller.categories[index];
            return CategoryItem(iconPath: item['icon']!, label: item['label']!);
          },
        ),
      ),
    );
  }
}

// Category Item Container
class CategoryItem extends StatelessWidget {
  final String iconPath;
  final String label;

  const CategoryItem({super.key, required this.iconPath, required this.label});

  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.of(context).size;
    return Container(
      alignment: Alignment.center,
      height: mq.height * .23,
      width: mq.width * .16,
      child: Column(
        children: [
          Container(
            height: mq.width * 0.22,
            width: mq.width * 0.22,
            padding: EdgeInsets.all(mq.width * .03),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColor.primaryColor2.withAlpha((.05 * 255).round()),
            ),
            child: Padding(
              padding: EdgeInsets.all(mq.width * .012),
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
            fontSize: mq.width * .027,
            color: AppColor.black,
            fontWeight: FontWeight.w500,
            textAlign: TextAlign.center,
            maxLines: 2,
          ),
        ],
      ),
    );
  }
}
