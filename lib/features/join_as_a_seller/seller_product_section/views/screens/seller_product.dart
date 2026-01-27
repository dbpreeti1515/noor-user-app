import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/join_as_a_seller/seller_product_section/controllers/seller_product_controller.dart';
import 'package:seer_app/features/join_as_a_seller/seller_product_section/views/widgets/product_view_listtile.dart';
import 'package:seer_app/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class SellerProduct extends StatelessWidget {
  const SellerProduct({super.key});

  @override
  Widget build(BuildContext context) {
    var controller = Get.put(SellerProductController());
    var mq = MediaQuery.of(context).size;

    return Scaffold(
      appBar: SimpleAppbar(title: L10n.tr.myProduct, centerTitle: true),
      floatingActionButton: FloatingActionButton(
        elevation: 0,
        shape: const CircleBorder(),
        backgroundColor: AppColor.greenText,
        onPressed: () async {
          final result = await context.push<Map<String, String>>(
            AppRoutes.addProduct,
          );
          if (result != null && result['name'] != null) {
            controller.addProduct(result);
          }
        },
        child: Icon(Icons.add, size: mq.width * .08),
      ),
      body: Obx(() {
        if (controller.productList.isEmpty) {
          return _buildEmptyState(mq);
        }
        return ListView.builder(
          padding: EdgeInsets.all(mq.width * .025),
          itemCount: controller.productList.length,
          itemBuilder: (context, index) {
            final product = controller.productList[index];
            return ProductViewListtile(product: product, statusValue: 0);
          },
        );
      }),
    );
  }

  Widget _buildEmptyState(Size mq) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            AppSvg.noProduct,
            height: mq.width * .37,
            width: mq.width * .37,
          ),
          MyMontserratText(
            text: L10n.tr.noProductsAddedYet,
            color: AppColor.greenText,
            fontSize: mq.width * .037,
            fontWeight: FontWeight.w700,
          ),
          SizedBox(height: mq.width * .02),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: mq.width * .05),
            child: MyMontserratText(
              text: L10n.tr.getStartedByAddingYourFirstProduct,
              color: AppColor.grey,
              fontSize: mq.width * .037,
              fontWeight: FontWeight.w500,
              textAlign: TextAlign.center,
              maxLines: 2,
            ),
          ),
        ],
      ),
    );
  }
}
