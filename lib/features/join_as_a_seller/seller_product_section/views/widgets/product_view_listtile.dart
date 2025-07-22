import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app/features/join_as_a_seller/seller_product_section/controllers/product_view_listtile_controller.dart';
import 'package:seer_app/utils/components/container/status_container.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';

class ProductViewListtile extends StatelessWidget {
  final Map<String, dynamic> product;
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
    var mq = MediaQuery.of(context).size;
    return SizedBox(
      height: mq.width * .16,
      width: mq.width * .1,
      child: ListTile(
        leading: Container(
          width: mq.width * .13,
          height: mq.width * .13,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(mq.width * .025),
          ),
          clipBehavior: Clip.hardEdge,
          child: Image.network(
            'https://static.vecteezy.com/system/resources/thumbnails/037/098/807/small/ai-generated-a-happy-smiling-professional-man-light-blurry-office-background-closeup-view-photo.jpg',
            fit: BoxFit.cover,
          ),
        ),
        title: MyMontserratText(
          text: product['name'] ?? '',
          fontSize: mq.width * .037,
          fontWeight: FontWeight.w700,
          color: AppColor.black,
        ),
        subtitle: MyMontserratText(
          text: 'SAR ${product['price']}',
          fontSize: mq.width * .032,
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
