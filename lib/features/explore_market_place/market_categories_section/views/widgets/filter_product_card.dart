import 'package:flutter/material.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';

class FilterProductCard extends StatelessWidget {
  final String? imageUrl;
  final String productName;
  final String price;
  final VoidCallback onTap;
  const FilterProductCard({
    super.key,
    this.imageUrl,
    required this.productName,
    required this.price,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.of(context).size;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: mq.width * .32,
        padding: EdgeInsets.all(mq.width * .04),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(mq.width * .05),
          border: Border.all(width: mq.width * .003, color: AppColor.border2),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child:
                  imageUrl != null
                      ? Image.network(imageUrl!, fit: BoxFit.contain)
                      : Icon(Icons.gif_box_outlined),
            ),

            SizedBox(height: mq.height * .004),

            MyMontserratText(
              text: productName,
              fontSize: mq.width * .025,
              maxLines: 2,
              color: AppColor.naturalBlack,
              fontWeight: FontWeight.w600,
            ),

            SizedBox(height: mq.height * .0035),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                MyMontserratText(
                  text: price,
                  fontSize: mq.width * .038,
                  maxLines: 2,
                  color: AppColor.greenText,
                  fontWeight: FontWeight.w600,
                ),
                ReusableButton(
                  onTap: onTap,
                  height: mq.width * .075,
                  width: mq.width * .135,
                  text: 'ADD',
                  textColor: AppColor.white,
                  borderRadius: mq.width * .02,
                  backgroundColor: AppColor.white,
                  borderSide: BorderSide(color: AppColor.greenText),
                  textStyle: TextStyle(
                    fontSize: mq.width * .032,
                    color: AppColor.greenText,
                    fontWeight: FontWeight.w600,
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
