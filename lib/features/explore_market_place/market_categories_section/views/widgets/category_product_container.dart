import 'package:flutter/material.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';

class CategoryProductContainer extends StatelessWidget {
  final String imageUrl;
  final String? title;
  const CategoryProductContainer({
    super.key,
    required this.imageUrl,
    this.title,
  });

  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.of(context).size;
    return SizedBox(
      height: mq.width * .3,
      width: mq.width * .2,
      child: Column(
        children: [
          Container(
            width: mq.width * .21,
            height: mq.width * .2,
            decoration: BoxDecoration(
              color: AppColor.greenText.withAlpha((.05 * 255).round()),
              borderRadius: BorderRadius.circular(mq.width * .03),
            ),
            child: Padding(
              padding: EdgeInsets.all(mq.width * .015),
              child: Image.network(imageUrl, fit: BoxFit.contain),
            ),
          ),
          MyMontserratText(
            text: title ?? '',
            fontSize: mq.width * .027,
            color: AppColor.textColor,
            fontWeight: FontWeight.w500,
            textAlign: TextAlign.center,
            maxLines: 2,
          ),
        ],
      ),
    );
  }
}
