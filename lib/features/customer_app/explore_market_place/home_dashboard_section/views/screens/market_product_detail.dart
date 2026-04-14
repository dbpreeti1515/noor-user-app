import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/customer_app/explore_market_place/home_dashboard_section/controllers/market_product_detail_controller.dart';
import 'package:seer_app/features/customer_app/explore_market_place/home_dashboard_section/views/widgets/seller_card.dart';
import 'package:seer_app/utils/components/app_bar/simple_appbar.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/empty_state/empty_state_widget.dart';
import 'package:seer_app/utils/components/shimmer/app_shimmer_effect.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_json.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

class MarketProductDetail extends StatelessWidget {
  final String? origin;
  const MarketProductDetail({super.key, this.origin});

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    final controller = Get.put(MarketProductDetailController());
    log("---------------------------------------------$origin");

    return Scaffold(
      body: Obx(() {
        if (controller.isLoading.value) {
          return AppShimerEffect.buildProductDetailShimmer(
            context,
          ).animate().fade().slideX(begin: 0.1);
        }

        if (controller.productDetail.value.sId == null) {
          return Scaffold(
            appBar: SimpleAppbar(
              title: L10n.tr.productInformation,
              leadingIcon: SvgPicture.asset(AppSvg.backbutton),
            ),
            body: EmptyStateWidget(
              height: sizer.h(800),
              isLottie: true,
              iconPath: AppJson.noData,
              title: L10n.tr.noProductFound,
              description: L10n.tr.noProductFoundDescription,
            ),
          );
        }

        return SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: sizer.w(21)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  /// IMAGE SECTION
                  Stack(
                    children: [
                      SizedBox(
                        height: sizer.h(426),
                        child: PageView.builder(
                          controller: controller.pageController,
                          onPageChanged: controller.onPageChanged,
                          itemCount:
                              controller.productDetail.value.images?.length ??
                              0,
                          itemBuilder: (context, index) {
                            final images =
                                controller.productDetail.value.images ?? [];

                            final imageUrl = images[index];

                            return Center(
                              child: GestureDetector(
                                onTap: () {
                                  _showImagePreview(context, images, index);
                                },
                                child: Hero(
                                  tag: imageUrl,
                                  child: Image.network(
                                    imageUrl,
                                    fit: BoxFit.cover,

                                    loadingBuilder: (context, child, progress) {
                                      if (progress == null) return child;
                                      return AppShimerEffect.buildDefaultShimmer(
                                        width: double.infinity,
                                        height: sizer.h(426),
                                        radius: sizer.w(15),
                                      );
                                    },

                                    errorBuilder: (context, error, stackTrace) {
                                      return SvgPicture.asset(
                                        AppSvg.emptyProduct,
                                        height: sizer.h(200),
                                        fit: BoxFit.contain,
                                      );
                                    },
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),

                      /// BACK BUTTON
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

                  SizedBox(height: sizer.h(10)),

                  /// DOT INDICATOR
                  Obx(
                    () => Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        controller.productDetail.value.images?.length ?? 0,
                        (index) {
                          final isActive =
                              controller.currentIndex.value == index;

                          return AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            margin: EdgeInsets.symmetric(
                              horizontal: sizer.w(4),
                            ),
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

                  /// PRODUCT NAME
                  MyMontserratText(
                    text: controller.productDetail.value.name ?? "",
                    fontSize: sizer.w(22),
                    maxLines: 3,
                    color: AppColor.greenText,
                    fontWeight: FontWeight.w600,
                  ).animate().fade(delay: 100.ms).slideX(begin: -0.1),

                  SizedBox(height: sizer.h(5)),

                  /// CATEGORY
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

                  /// DESCRIPTION
                  MyMontserratText(
                    text: controller.productDetail.value.description ?? "",
                    fontSize: sizer.w(14),
                    maxLines: 100,
                    color: AppColor.textColor,
                    fontWeight: FontWeight.w400,
                  ).animate().fade(delay: 200.ms).slideY(begin: 0.1),

                  SizedBox(height: sizer.h(10)),

                  /// STOCK STATUS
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
                        color:
                            controller.productDetail.value.inStock == true
                                ? AppColor.greenText
                                : AppColor.redIcon,
                        fontWeight: FontWeight.w500,
                      ),
                    ],
                  ).animate().fade(delay: 250.ms).slideY(begin: 0.1),

                  SizedBox(height: sizer.h(25)),

                  /// SELLER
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
          ),
        );
      }),

      /// BOTTOM BAR
      bottomNavigationBar: Obx(() {
        if (controller.isLoading.value) {
          return AppShimerEffect.buildProductBottomShimmer(
            context,
          ).animate().fade().slideY(begin: 0.1, duration: 300.ms);
        }

        if (controller.productDetail.value.sId == null) {
          return SizedBox.shrink();
        }

        return Container(
          padding: EdgeInsets.symmetric(vertical: sizer.w(15)),
          decoration: BoxDecoration(
            color: AppColor.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(sizer.w(21)),
              topRight: Radius.circular(sizer.w(21)),
            ),
          ),
          child: SafeArea(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    MyMontserratText(
                      text: L10n.tr.totalPrice,
                      fontSize: sizer.w(16),
                      color: AppColor.dateGrey,
                      fontWeight: FontWeight.w600,
                    ),
                    MyMontserratText(
                      text:
                          "﷼ ${controller.productDetail.value.price?.toStringAsFixed(2)}",
                      fontSize: sizer.w(20),
                      color: AppColor.textColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ],
                ),

                ReusableButton(
                  onTap:
                      controller.productDetail.value.inStock == true
                          ? origin == "chatDetail"
                              ? () {
                                context.pop();
                              }
                              : () {
                                controller.buyProduct(context);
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
        ).animate().fade().slideY(begin: 0.1);
      }),
    );
  }
}

/// SHOW PREVIEW
void _showImagePreview(BuildContext context, List<String> images, int index) {
  showDialog(
    context: context,
    barrierColor: Colors.black,
    builder: (_) {
      return _ImagePreviewGallery(images: images, initialIndex: index);
    },
  );
}

/// FULLSCREEN GALLERY
class _ImagePreviewGallery extends StatefulWidget {
  final List<String> images;
  final int initialIndex;

  const _ImagePreviewGallery({
    required this.images,
    required this.initialIndex,
  });

  @override
  State<_ImagePreviewGallery> createState() => _ImagePreviewGalleryState();
}

class _ImagePreviewGalleryState extends State<_ImagePreviewGallery> {
  late PageController _controller;
  int index = 0;

  @override
  void initState() {
    super.initState();
    index = widget.initialIndex;
    _controller = PageController(initialPage: index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          /// IMAGE VIEWER
          PageView.builder(
            controller: _controller,
            itemCount: widget.images.length,
            onPageChanged: (i) {
              setState(() {
                index = i;
              });
            },
            itemBuilder: (_, i) {
              final image = widget.images[i];

              return Center(
                child: InteractiveViewer(
                  minScale: 1,
                  maxScale: 4,
                  child: Image.network(
                    image,
                    fit: BoxFit.contain,

                    loadingBuilder: (context, child, progress) {
                      if (progress == null) return child;
                      return AppShimerEffect.buildDefaultShimmer(
                        width: double.infinity,
                        height: double.infinity,
                        radius: 0,
                      );
                    },

                    errorBuilder: (context, error, stackTrace) {
                      return const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.broken_image,
                            color: Colors.white54,
                            size: 60,
                          ),
                          SizedBox(height: 10),
                          MyMontserratText(
                            text: "Image not available",
                            color: AppColor.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ],
                      );
                    },
                  ),
                ),
              );
            },
          ),

          /// CLOSE BUTTON
          Positioned(
            top: 50,
            right: 20,
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: const BoxDecoration(
                  color: Colors.black54,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.close, color: Colors.white),
              ),
            ),
          ),

          /// IMAGE COUNT
          Positioned(
            bottom: 40,
            left: 0,
            right: 0,
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.black54,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  "${index + 1} / ${widget.images.length}",
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
