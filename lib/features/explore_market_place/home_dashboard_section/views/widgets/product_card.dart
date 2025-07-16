import 'package:flutter/material.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';

class ProductCard extends StatelessWidget {
  final String? imageUrl;
  final String productQuantity;
  final String productName;
  final String price;
  final void Function()? onTap;
  const ProductCard({
    super.key,
    this.imageUrl,
    required this.productQuantity,
    required this.productName,
    required this.price,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.of(context).size;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: mq.width * .32,
        padding: EdgeInsets.all(mq.width * .02),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(mq.width * .05),
          border: Border.all(width: mq.width * .003, color: AppColor.border2),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              alignment: Alignment.center,
              width: mq.width * .28,
              height: mq.width * .20,
              padding: EdgeInsets.all(mq.width * .02),
              decoration: BoxDecoration(
                color: AppColor.containerColor2.withAlpha((.05 * 255).round()),
                borderRadius: BorderRadius.circular(mq.width * .03),
              ),
              child:
                  imageUrl != null
                      ? Image.network(
                        imageUrl!,
                        height: mq.width * .24,
                        width: mq.width * .24,
                        fit: BoxFit.contain,
                      )
                      : Icon(Icons.gif_box_outlined),
            ),

            SizedBox(height: mq.height * .004),

            MyMontserratText(
              text: productName,
              fontSize: mq.width * .032,
              maxLines: 2,
              color: AppColor.naturalBlack,
              fontWeight: FontWeight.w600,
            ),
            SizedBox(height: mq.height * .0035),

            MyMontserratText(
              text: productQuantity,
              fontSize: mq.width * .027,
              maxLines: 2,
              color: AppColor.naturalGrey,
              fontWeight: FontWeight.w600,
            ),
            SizedBox(height: mq.height * .0035),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                MyMontserratText(
                  text: price,
                  fontSize: mq.width * .027,
                  maxLines: 2,
                  color: AppColor.naturalBlack,
                  fontWeight: FontWeight.w800,
                ),
                ReusableButton2(
                  isEnable: true,
                  onTap: onTap,
                  height: mq.width * .06,
                  width: mq.width * .125,
                  text: 'Buy',
                  textColor: AppColor.white,
                  borderRadius: mq.width * .02,
                  textStyle: TextStyle(
                    fontSize: mq.width * .027,
                    color: AppColor.white,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
