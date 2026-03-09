import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/explore_market_place/home_dashboard_section/controllers/market_product_detail_controller.dart';
import 'package:seer_app/features/explore_market_place/home_dashboard_section/views/widgets/seller_card.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/shimmer/app_shimmer_effect.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class MarketProductDetail extends StatelessWidget {
  const MarketProductDetail({super.key});

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    final controller = Get.put(MarketProductDetailController());

    return Scaffold(
      body: Obx(() {
        if (controller.isLoading.value) {
          return AppShimerEffect.buildProductDetailShimmer(
            context,
          ).animate().fade().slideY(begin: 0.1);
        }
        return SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: sizer.w(21)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: sizer.h(10)),
                Stack(
                  children: [
                    SizedBox(
                      height: sizer.h(426),
                      child: PageView.builder(
                        controller: controller.pageController,
                        onPageChanged: controller.onPageChanged,
                        itemCount:
                            controller.productDetail.value.images?.length,
                        itemBuilder: (context, index) {
                          return Container(
                            alignment: Alignment.center,
                            child: Image.network(
                              controller.productDetail.value.images?[index] ??
                                  "",
                              fit: BoxFit.contain,
                              errorBuilder: (context, error, stackTrace) {
                                return SvgPicture.asset(
                                  AppSvg.emptyProduct,
                                  height: sizer.h(200),
                                  fit: BoxFit.contain,
                                );
                              },
                            ),
                          );
                        },
                      ),
                    ),

                    Positioned(
                      left: sizer.w(5),
                      top: sizer.h(5),
                      child: SafeArea(
                        child: GestureDetector(
                          onTap: () => context.pop(),
                          child: CircleAvatar(
                            child: SvgPicture.asset(
                              AppSvg.arrowBackContainer,
                              height: sizer.w(172),
                              width: sizer.w(172),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ).animate().fade().slideY(begin: 0.1),
                SizedBox(height: sizer.h(1)),
                Obx(
                  () => Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      controller.productDetail.value.images?.length ?? 0,
                      (index) {
                        final isActive = controller.currentIndex.value == index;
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 300),
                          margin: EdgeInsets.symmetric(horizontal: sizer.w(4)),
                          height: sizer.w(8),
                          width: isActive ? sizer.w(24) : sizer.w(8),
                          decoration: BoxDecoration(
                            color:
                                isActive
                                    ? AppColor.greenText
                                    : Colors.grey.shade400,
                            borderRadius: BorderRadius.circular(20),
                          ),
                        );
                      },
                    ),
                  ),
                ).animate().fade().slideY(begin: 0.1),

                SizedBox(height: sizer.h(25)),
                MyMontserratText(
                  text: controller.productDetail.value.name ?? "",
                  fontSize: sizer.w(22),
                  maxLines: 3,
                  color: AppColor.greenText,
                  fontWeight: FontWeight.w600,
                ).animate().fade(delay: 100.ms).slideX(begin: -0.1),
                SizedBox(height: sizer.h(5)),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: sizer.w(12),
                    vertical: sizer.h(2),
                  ),
                  decoration: BoxDecoration(
                    color: AppColor.greenText,
                    borderRadius: BorderRadius.circular(sizer.w(30)),
                  ),
                  child: MyMontserratText(
                    text: controller.productDetail.value.category?.name ?? "",
                    fontSize: sizer.w(14),
                    maxLines: 5,
                    color: AppColor.white,
                    fontWeight: FontWeight.w500,
                  ),
                ).animate().fade(delay: 150.ms).slideX(begin: 0.1),
                SizedBox(height: sizer.h(15)),
                MyMontserratText(
                  text: controller.productDetail.value.description ?? "",
                  fontSize: sizer.w(14),
                  maxLines: 100,
                  color: AppColor.textColor,
                  fontWeight: FontWeight.w400,
                ).animate().fade(delay: 200.ms).slideY(begin: 0.1),
                SizedBox(height: sizer.h(10)),
                Row(
                  children: [
                    Icon(
                      controller.productDetail.value.inStock == true
                          ? CupertinoIcons.cart_badge_plus
                          : CupertinoIcons.cart_badge_minus,
                      size: sizer.w(24),
                      color:
                          controller.productDetail.value.inStock == true
                              ? AppColor.greenText
                              : AppColor.redIcon,
                    ),
                    SizedBox(width: sizer.w(5)),
                    MyMontserratText(
                      text:
                          controller.productDetail.value.inStock == true
                              ? L10n.tr.inStock
                              : L10n.tr.outOfStock,
                      fontSize: sizer.w(14),

                      maxLines: 2,
                      color:
                          controller.productDetail.value.inStock == true
                              ? AppColor.greenText
                              : AppColor.redIcon,
                      fontWeight: FontWeight.w500,
                    ),
                  ],
                ).animate().fade(delay: 250.ms).slideY(begin: 0.1),
                SizedBox(height: sizer.h(25)),
                MyMontserratText(
                  text: L10n.tr.seller,
                  fontSize: sizer.w(16),
                  color: AppColor.black,
                  fontWeight: FontWeight.w600,
                ).animate().fade(delay: 300.ms).slideX(begin: -0.1),
                SizedBox(height: sizer.h(4)),

                SellerCard(
                  imageUrl:
                      controller.productDetail.value.sellerId?.sellerimage ??
                      "NA",
                  name: controller.productDetail.value.sellerId?.name ?? "NA",
                  subtitle:
                      controller.productDetail.value.sellerId?.bussinesname ??
                      "NA",
                ).animate().fade(delay: 350.ms).slideY(begin: 0.1),
                SizedBox(height: sizer.h(18)),
              ],
            ),
          ),
        );
      }),
      bottomNavigationBar: Obx(() {
        if (controller.isLoading.value) {
          return AppShimerEffect.buildProductBottomShimmer(
            context,
          ).animate().fade().slideY(begin: 0.1, duration: 300.ms);
        }
        return Container(
          padding: EdgeInsets.symmetric(vertical: sizer.w(15)),
          decoration: BoxDecoration(
            color: AppColor.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(sizer.w(21)),
              topRight: Radius.circular(sizer.w(21)),
            ),
            boxShadow: [
              BoxShadow(
                color: AppColor.black.withValues(alpha: 0.2),
                blurRadius: sizer.w(5),
                offset: const Offset(0, 1),
              ),
            ],
          ),
          child: SafeArea(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    MyMontserratText(
                      text: L10n.tr.totalPrice,
                      fontSize: sizer.w(16),
                      maxLines: 1,
                      color: AppColor.dateGrey,
                      fontWeight: FontWeight.w600,
                    ),
                    Container(
                      alignment: Alignment.center,
                      width: sizer.w(200),
                      child: MyMontserratText(
                        text:
                            "﷼ ${controller.productDetail.value.price!.toStringAsFixed(2)} ",
                        fontSize: sizer.w(20),
                        maxLines: 4,
                        color: AppColor.textColor,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                ReusableButton(
                  onTap:
                      controller.productDetail.value.inStock == true
                          ? () {
                            context.push(AppRoutes.chatDetails);
                          }
                          : null,
                  borderRadius: sizer.w(25),
                  width: sizer.w(200),
                  text:
                      controller.productDetail.value.inStock == true
                          ? L10n.tr.buyNow
                          : L10n.tr.outOfStock,
                  backgroundColor:
                      controller.productDetail.value.inStock == true
                          ? AppColor.greenText
                          : AppColor.grey,
                  textColor: AppColor.white,
                ),
              ],
            ),
          ),
        ).animate().fade().slideY(begin: 0.1, duration: 400.ms);
      }),
    );
  }
}
