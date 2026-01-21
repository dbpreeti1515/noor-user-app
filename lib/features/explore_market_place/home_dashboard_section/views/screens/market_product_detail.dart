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
import 'package:seer_app/utils/constants/app_svg.dart';

class MarketProductDetail extends StatelessWidget {
  const MarketProductDetail({super.key});

  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.of(context).size;
    final controller = Get.put(MarketProductDetailController());

    return Scaffold(
      bottomNavigationBar: Container(
        alignment: Alignment.center,
        height: mq.height * .08,
        decoration: BoxDecoration(
          border: Border.all(
            width: mq.width * .0005,
            color: AppColor.borderColor,
          ),
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(mq.width * .05),
            topRight: Radius.circular(mq.width * .05),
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
                  text: 'Total Price',
                  fontSize: mq.width * .037,
                  maxLines: 1,
                  color: AppColor.dateGrey,
                  fontWeight: FontWeight.w600,
                ),
                MyMontserratText(
                  text: '\$120.00',
                  fontSize: mq.width * .046,
                  maxLines: 1,
                  color: AppColor.textColor,
                  fontWeight: FontWeight.w600,
                ),
              ],
            ),
            ReusableButton(
              onTap: () {},
              height: mq.width * .12,
              width: mq.width * .56,
              text: L10n.tr.buyNow,
              backgroundColor: AppColor.greenText,
              textColor: AppColor.white,
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: mq.width * .05),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: mq.width * .1),
              Stack(
                children: [
                  SizedBox(
                    height: mq.width * .99,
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
                    left: mq.height * .01,
                    child: SafeArea(
                      child: GestureDetector(
                        onTap: () => context.pop(),
                        child: CircleAvatar(
                          child: SvgPicture.asset(
                            AppSvg.arrowBackContainer,
                            height: mq.width * .4,
                            width: mq.width * .4,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: mq.height * .02),
              MyMontserratText(
                text: 'Bosch F002G40087 Type UR4AC Spark Plug',
                fontSize: mq.width * .032,
                maxLines: 1,
                color: AppColor.greenText,
                fontWeight: FontWeight.w700,
              ),
              SizedBox(height: mq.height * .005),
              MyMontserratText(
                text:
                    'High heat conductivity with ground electrode made from nickel alloy and large copper core',
                fontSize: mq.width * .032,
                maxLines: 2,
                color: AppColor.textColor,
                fontWeight: FontWeight.w400,
              ),
              SizedBox(height: mq.height * .02),
              MyMontserratText(
                text: L10n.tr.seller,
                fontSize: mq.width * .037,
                color: AppColor.black,
                fontWeight: FontWeight.w700,
              ),
              SizedBox(height: mq.height * .02),

              SellerCard(
                imageUrl:
                    'https://static.vecteezy.com/system/resources/thumbnails/037/098/807/small/ai-generated-a-happy-smiling-professional-man-light-blurry-office-background-closeup-view-photo.jpg',
                name: 'Jane Cooper',
                subtitle: 'Global Bazaar Emporium',
              ),
              SizedBox(height: mq.height * .02),
              MyMontserratText(
                text: L10n.tr.aboutThisItem,
                fontSize: mq.width * .037,
                color: AppColor.black,
                fontWeight: FontWeight.w700,
              ),
              SizedBox(height: mq.height * .02),
              KeyPoints(
                keyPoint:
                    'High heat conductivity with ground electrode made from nickel alloy and large copper core: For a smoother engine operation and a steady acceleration',
              ),
              KeyPoints(
                keyPoint:
                    'High heat conductivity with ground electrode made from nickel alloy and large copper core: For a smoother engine operation and a steady acceleration',
              ),
              SizedBox(height: mq.height * .02),
              MyMontserratText(
                text: L10n.tr.productDetail,
                fontSize: mq.width * .037,
                color: AppColor.black,
                fontWeight: FontWeight.w700,
              ),
              SizedBox(height: mq.height * .005),
              Row(
                children: [
                  MyMontserratText(
                    text: L10n.tr.brand,
                    fontSize: mq.width * .032,
                    color: AppColor.black,
                    fontWeight: FontWeight.w700,
                  ),
                  MyMontserratText(
                    text: 'Bosch',
                    fontSize: mq.width * .032,
                    color: AppColor.textGreyColor,
                    fontWeight: FontWeight.w600,
                  ),
                ],
              ),
              SizedBox(height: mq.height * .005),

              Row(
                children: [
                  MyMontserratText(
                    text: L10n.tr.coreMaterial,
                    fontSize: mq.width * .032,
                    color: AppColor.black,
                    fontWeight: FontWeight.w700,
                  ),
                  MyMontserratText(
                    text: 'Nickel',
                    fontSize: mq.width * .032,
                    color: AppColor.textGreyColor,
                    fontWeight: FontWeight.w600,
                  ),
                ],
              ),
              SizedBox(height: mq.height * .005),

              Row(
                children: [
                  MyMontserratText(
                    text: L10n.tr.vehicleSeviceType,
                    fontSize: mq.width * .032,
                    color: AppColor.black,
                    fontWeight: FontWeight.w700,
                  ),
                  MyMontserratText(
                    text: 'Motorcycle',
                    fontSize: mq.width * .032,
                    color: AppColor.textGreyColor,
                    fontWeight: FontWeight.w600,
                  ),
                ],
              ),
              SizedBox(height: mq.height * .1),
            ],
          ),
        ),
      ),
    );
  }
}
