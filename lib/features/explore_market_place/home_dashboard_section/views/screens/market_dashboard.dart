import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/explore_market_place/home_dashboard_section/controllers/market_dashboard_controller.dart';
import 'package:seer_app/features/explore_market_place/home_dashboard_section/views/widgets/categories_items.dart';
import 'package:seer_app/features/explore_market_place/home_dashboard_section/views/widgets/image_sliding.dart';
import 'package:seer_app/features/explore_market_place/home_dashboard_section/views/widgets/product_card.dart';
import 'package:seer_app/utils/components/appbar/transparent_appbar.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/custom_text_field.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class MarketDashboard extends StatelessWidget {
  const MarketDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final productController = Get.put(MarketDashboardController());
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
                hintText: L10n.tr.findSearchProduct,
                hintWeight: FontWeight.w600,
                hintTextColor: AppColor.borderColor,
                hintSize: mq.width * .032,
                borderRadius: mq.width * .02,
                prefixIcon: SvgPicture.asset(
                  AppSvg.searchIcon,
                  fit: BoxFit.scaleDown,
                ),
              ),
              SizedBox(height: mq.height * .01),
              MyMontserratText(
                text: L10n.tr.categories,
                fontSize: mq.width * .037,
                color: AppColor.black,
                fontWeight: FontWeight.w700,
              ),
              CategoryListView(),
              SizedBox(height: mq.height * 0.22, child: ImageSliding()),
              SizedBox(height: mq.height * .01),
              MyMontserratText(
                text: L10n.tr.allProducts,
                fontSize: mq.width * .037,
                color: AppColor.black,
                fontWeight: FontWeight.w700,
              ),
              SizedBox(height: mq.height * .01),
              SizedBox(
                height: mq.width * .52,
                child: Obx(
                  () => SizedBox(
                    height: mq.width * .52,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      separatorBuilder:
                          (_, __) => SizedBox(width: mq.width * .05),
                      itemCount: productController.productList.length,
                      itemBuilder: (context, index) {
                        final product = productController.productList[index];
                        return ProductCard(
                          onTap: () {
                            context.push(AppRoutes.productDetail);
                          },
                          imageUrl: product['imageUrl'] ?? '',
                          productQuantity: product['productQuantity'] ?? '',
                          productName: product['productName'] ?? '',
                          price: product['price'] ?? '',
                        );
                      },
                    ),
                  ),
                ),
              ),
              SizedBox(height: mq.height * .03),
              Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: EdgeInsets.only(bottom: mq.height * .01),
                  child: SvgPicture.asset(
                    AppSvg.transparentBg,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              SizedBox(height: mq.height * .03),
            ],
          ),
        ),
      ),
    );
  }
}
