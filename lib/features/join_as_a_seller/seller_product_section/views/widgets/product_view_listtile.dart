import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app/features/join_as_a_seller/seller_product_section/controllers/product_view_listtile_controller.dart';
import 'package:seer_app/features/join_as_a_seller/seller_product_section/models/add_product_model.dart';
import 'package:seer_app/utils/components/container/status_container.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

class ProductViewListtile extends StatelessWidget {
  final AddProductModel product;
  final int statusValue;
  const ProductViewListtile({
    super.key,
    required this.product,
    required this.statusValue,
  });

  @override
  Widget build(BuildContext context) {
    var statuscontroller = Get.put(
      ProductViewListtileController(statusValue: statusValue),
    );
    final sizer = AppSizer(context);
    return SizedBox(
      height: sizer.w(69),
      width: sizer.w(43),
      child: ListTile(
        leading: Container(
          width: sizer.w(56),
          height: sizer.w(56),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(sizer.w(11)),
          ),
          clipBehavior: Clip.hardEdge,
          child:
              (product.images != null && product.images!.isNotEmpty)
                  ? Image.file(product.images![0], fit: BoxFit.cover)
                  : Container(color: Colors.grey.shade200),
        ),
        title: MyMontserratText(
          text: product.productName ?? '',
          fontSize: sizer.w(16),
          fontWeight: FontWeight.w700,
          color: AppColor.black,
        ),
        subtitle: MyMontserratText(
          text: 'SAR ${product.price ?? '0'}',
          fontSize: sizer.w(14),
          fontWeight: FontWeight.w400,
          color: AppColor.greenText,
        ),
        trailing: Obx(() {
          return StatusContainer(
            containerColor: statuscontroller.getStatusColor(),
            textColor: statuscontroller.getStatusTextColor(),
            title: statuscontroller.getStatusText(),
          );
        }),
      ),
    );
  }
}
