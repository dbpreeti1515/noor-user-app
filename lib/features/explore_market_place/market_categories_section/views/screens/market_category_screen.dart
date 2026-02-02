import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/explore_market_place/market_categories_section/controllers/market_category_controller.dart';
import 'package:seer_app/features/explore_market_place/market_categories_section/views/widgets/category_product_container.dart';
import 'package:seer_app/utils/components/appbar/transparent_app_bar.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/custom_text_field.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class MarketCategoryScreen extends StatelessWidget {
  const MarketCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var controller = MarketCategoryController();
    final sizer = AppSizer(context);
    return Scaffold(
      backgroundColor: AppColor.containerColor2.withAlpha((.001 * 255).round()),
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: TransparentAppBar(
          currentLocation: 'Location Not Found',
          iconColor: AppColor.greenText,
          profileColor: AppColor.greenText,
          notificationIcon: false,
          profileTap: () {
            context.push(AppRoutes.profile);
          },
        ),
      ),
      // appBar: AppBar(toolbarHeight: sizer.w(13)),
      // appBar: TransparentAppBar(
      //   currentLocation: 'Location Not Found',
      //   iconColor: AppColor.redIcon,
      //   walletIcon: AppSvg.wallet,
      //   walletTap: () {},
      //   profileIcon: true,
      //   profileTap: () {
      //     context.push(AppRoutes.profile);
      //   },
      //   notificationIcon: false,
      // ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: sizer.w(21)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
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
              MyMontserratText(
                text: L10n.tr.categories,
                fontSize: sizer.w(20),
                color: AppColor.black,
                fontWeight: FontWeight.w700,
              ),
              SizedBox(height: sizer.h(5)),
              MyMontserratText(
                text: L10n.tr.householdEssentials,
                fontSize: sizer.w(14),
                color: AppColor.black,
                fontWeight: FontWeight.w600,
              ),
              SizedBox(height: sizer.h(18)),
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 4, // 2 columns
                childAspectRatio: sizer.w(86) / sizer.w(129),
                crossAxisSpacing: sizer.w(17),
                mainAxisSpacing: sizer.w(17),
                children:
                    controller.categories
                        .map(
                          (product) => CategoryProductContainer(
                            imageUrl: product['imageUrl']!,
                            title: product['title'],
                          ),
                        )
                        .toList(),
              ),
              SizedBox(height: sizer.h(18)),
              MyMontserratText(
                text: L10n.tr.electronics,
                fontSize: sizer.w(14),
                color: AppColor.black,
                fontWeight: FontWeight.w600,
              ),
              SizedBox(height: sizer.h(18)),
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 4, // 2 columns
                childAspectRatio: sizer.w(86) / sizer.w(129),
                crossAxisSpacing: sizer.w(17),
                mainAxisSpacing: sizer.w(17),
                children:
                    controller.categories
                        .map(
                          (product) => CategoryProductContainer(
                            imageUrl: product['imageUrl']!,
                            title: product['title'],
                          ),
                        )
                        .toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
