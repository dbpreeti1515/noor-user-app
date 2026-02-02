import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/explore_market_place/home_dashboard_section/controllers/market_product_detail_controller.dart';
import 'package:seer_app/features/explore_market_place/home_dashboard_section/views/widgets/key_points.dart';
import 'package:seer_app/features/explore_market_place/home_dashboard_section/views/widgets/seller_card.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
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
      // backgroundColor: AppColor.white,
      body: SingleChildScrollView(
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
                      itemCount: controller.productImages.length,
                      itemBuilder: (context, index) {
                        return Container(
                          alignment: Alignment.center,
                          child: Image.network(
                            controller.productImages[index],
                            fit: BoxFit.contain,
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
              ),
              SizedBox(height: sizer.h(1)),
              Obx(
                () => Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(controller.productImages.length, (
                    index,
                  ) {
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
                  }),
                ),
              ),

              SizedBox(height: sizer.h(20)),
              MyMontserratText(
                text: 'Bosch F002G40087 Type UR4AC Spark Plug',
                fontSize: sizer.w(14),
                maxLines: 1,
                color: AppColor.greenText,
                fontWeight: FontWeight.w600,
              ),
              SizedBox(height: sizer.h(5)),
              MyMontserratText(
                text:
                    'High heat conductivity with ground electrode made from nickel alloy and large copper core',
                fontSize: sizer.w(14),
                maxLines: 2,
                color: AppColor.textColor,
                fontWeight: FontWeight.w400,
              ),
              SizedBox(height: sizer.h(18)),
              MyMontserratText(
                text: L10n.tr.seller,
                fontSize: sizer.w(16),
                color: AppColor.black,
                fontWeight: FontWeight.w600,
              ),
              SizedBox(height: sizer.h(4)),

              SellerCard(
                imageUrl:
                    'https://static.vecteezy.com/system/resources/thumbnails/037/098/807/small/ai-generated-a-happy-smiling-professional-man-light-blurry-office-background-closeup-view-photo.jpg',
                name: 'Jane Cooper',
                subtitle: 'Global Bazaar Emporium',
              ),
              SizedBox(height: sizer.h(18)),
              MyMontserratText(
                text: L10n.tr.aboutThisItem,
                fontSize: sizer.w(16),
                color: AppColor.black,
                fontWeight: FontWeight.w600,
              ),
              SizedBox(height: sizer.h(18)),
              KeyPoints(
                keyPoint:
                    'High heat conductivity with ground electrode made from nickel alloy and large copper core: For a smoother engine operation and a steady acceleration',
              ),
              KeyPoints(
                keyPoint:
                    'High heat conductivity with ground electrode made from nickel alloy and large copper core: For a smoother engine operation and a steady acceleration',
              ),
              SizedBox(height: sizer.h(18)),
              MyMontserratText(
                text: L10n.tr.productDetail,
                fontSize: sizer.w(16),
                color: AppColor.black,
                fontWeight: FontWeight.w600,
              ),
              SizedBox(height: sizer.h(5)),
              Row(
                children: [
                  MyMontserratText(
                    text: L10n.tr.brand,
                    fontSize: sizer.w(14),
                    color: AppColor.black,
                    fontWeight: FontWeight.w600,
                  ),
                  MyMontserratText(
                    text: 'Bosch',
                    fontSize: sizer.w(14),
                    color: AppColor.textGreyColor,
                    fontWeight: FontWeight.w500,
                  ),
                ],
              ),
              SizedBox(height: sizer.h(5)),

              Row(
                children: [
                  MyMontserratText(
                    text: L10n.tr.coreMaterial,
                    fontSize: sizer.w(14),
                    color: AppColor.black,
                    fontWeight: FontWeight.w600,
                  ),
                  MyMontserratText(
                    text: 'Nickel',
                    fontSize: sizer.w(14),
                    color: AppColor.textGreyColor,
                    fontWeight: FontWeight.w500,
                  ),
                ],
              ),
              SizedBox(height: sizer.h(5)),

              Row(
                children: [
                  MyMontserratText(
                    text: L10n.tr.vehicleSeviceType,
                    fontSize: sizer.w(14),
                    color: AppColor.black,
                    fontWeight: FontWeight.w600,
                  ),
                  MyMontserratText(
                    text: 'Motorcycle',
                    fontSize: sizer.w(14),
                    color: AppColor.textGreyColor,
                    fontWeight: FontWeight.w500,
                  ),
                ],
              ),
              SizedBox(height: sizer.h(93)),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          alignment: Alignment.center,
          height: sizer.h(100),
          decoration: BoxDecoration(
            color: AppColor.white,
            border: Border.all(width: 0.5, color: AppColor.borderColor),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(sizer.w(21)),
              topRight: Radius.circular(sizer.w(21)),
            ),
          ),

          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  MyMontserratText(
                    text: L10n.tr.totalPrice,
                    fontSize: sizer.w(16),
                    maxLines: 1,
                    color: AppColor.dateGrey,
                    fontWeight: FontWeight.w600,
                  ),
                  MyMontserratText(
                    text: '\$120.00',
                    fontSize: sizer.w(20),
                    maxLines: 1,
                    color: AppColor.textColor,
                    fontWeight: FontWeight.w600,
                  ),
                ],
              ),
              ReusableButton(
                onTap: () {
                  context.push(AppRoutes.chatDetails);
                },
                height: sizer.w(51),
                width: sizer.w(241),
                text: L10n.tr.buyNow,
                backgroundColor: AppColor.greenText,
                textColor: AppColor.white,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
