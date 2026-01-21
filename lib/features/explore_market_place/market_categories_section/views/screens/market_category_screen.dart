import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/explore_market_place/market_categories_section/controllers/market_category_controller.dart';
import 'package:seer_app/features/explore_market_place/market_categories_section/views/widgets/category_product_container.dart';
import 'package:seer_app/utils/components/appbar/transparent_appBar.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/custom_text_field.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class MarketCategoryScreen extends StatelessWidget {
  const MarketCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var controller = MarketCategoryController();
    var mq = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: AppColor.white,
      appBar: TransparentAppBar(
        currentLocation: 'Location Not Found',
        iconColor: AppColor.greenText,
        profileColor: AppColor.greenText,
        notificationIcon: false,
        profileTap: () {
          context.push(AppRoutes.profile);
        },
      ),
      // appBar: AppBar(toolbarHeight: mq.width * .03),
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
          padding: EdgeInsets.symmetric(horizontal: mq.width * .05),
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
                cursorHeight: mq.width * .05,
                hintText: L10n.tr.findTheBestDeals,
                hintSize: mq.width * .032,
                hintWeight: FontWeight.w600,
                hintTextColor: AppColor.borderColor,
                borderRadius: mq.width * .02,
                prefixIcon: SvgPicture.asset(
                  AppSvg.searchIcon,
                  fit: BoxFit.scaleDown,
                ),
              ),
              SizedBox(height: mq.height * .01),
              MyMontserratText(
                text: L10n.tr.categories,
                fontSize: mq.width * .046,
                color: AppColor.black,
                fontWeight: FontWeight.w700,
              ),
              SizedBox(height: mq.height * .01),
              MyMontserratText(
                text: L10n.tr.householdEssentials,
                fontSize: mq.width * .039,
                color: AppColor.black,
                fontWeight: FontWeight.w600,
              ),
              SizedBox(height: mq.height * .01),
              GridView.count(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                crossAxisCount: 4, // 2 columns
                childAspectRatio: mq.width * .2 / (mq.width * .3),
                crossAxisSpacing: mq.width * 0.04,
                mainAxisSpacing: mq.width * 0.04,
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
              SizedBox(height: mq.height * .015),
              MyMontserratText(
                text: L10n.tr.electronics,
                fontSize: mq.width * .039,
                color: AppColor.black,
                fontWeight: FontWeight.w600,
              ),
              SizedBox(height: mq.height * .01),
              GridView.count(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                crossAxisCount: 4, // 2 columns
                childAspectRatio: mq.width * .2 / (mq.width * .3),
                crossAxisSpacing: mq.width * 0.04,
                mainAxisSpacing: mq.width * 0.04,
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
