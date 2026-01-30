import 'package:flutter/material.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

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
    final sizer = AppSizer(context);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: sizer.w(138),
        padding: EdgeInsets.all(sizer.w(17)),
        decoration: BoxDecoration(
          color: AppColor.white,
          boxShadow: [
            BoxShadow(
              color: AppColor.black.withOpacity(0.1),
              offset: const Offset(0, 2),
              blurRadius: 5,
            ),
          ],
          borderRadius: BorderRadius.circular(sizer.w(21)),
          border: Border.all(width: 1, color: AppColor.border2),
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

            SizedBox(height: sizer.h(4)),

            MyMontserratText(
              text: productName,
              fontSize: sizer.w(11),
              maxLines: 2,
              color: AppColor.naturalBlack,
              fontWeight: FontWeight.w600,
            ),

            SizedBox(height: sizer.h(3)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                MyMontserratText(
                  text: price,
                  fontSize: sizer.w(16),
                  maxLines: 2,
                  color: AppColor.greenText,
                  fontWeight: FontWeight.w600,
                ),
                ReusableButton(
                  onTap: onTap,
                  height: sizer.w(32),
                  width: sizer.w(58),
                  text: 'ADD',
                  textColor: AppColor.white,
                  borderRadius: sizer.w(9),
                  backgroundColor: AppColor.white,
                  borderSide: BorderSide(color: AppColor.greenText),
                  textStyle: TextStyle(
                    fontSize: sizer.w(14),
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
