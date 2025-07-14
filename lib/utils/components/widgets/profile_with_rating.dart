import 'package:flutter/material.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';

class ProfileWithRating extends StatelessWidget {
  final String? imageUrl;
  final String? rating;
  const ProfileWithRating({super.key, this.imageUrl, this.rating});

  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.of(context).size;
    return SizedBox(
      width: mq.width * 0.18,
      height: mq.width * 0.18,
      child: Stack(
        children: [
          Container(
            alignment: Alignment.center,
            height: mq.width * 0.15,
            decoration: BoxDecoration(shape: BoxShape.circle),
            clipBehavior: Clip.antiAlias,
            child:
                imageUrl != null
                    ? Image.network(
                      imageUrl.toString(),
                      fit: BoxFit.cover,
                      height: mq.width * 0.15,
                    )
                    : Icon(Icons.person),
          ),
          Positioned(
            bottom: mq.width * .0001,
            right: mq.width * .028,
            child: Container(
              height: mq.height * .03,
              width: mq.width * .12,
              decoration: BoxDecoration(
                color: AppColor.bgColor,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  MyMontserratText(
                    text: rating ?? '',
                    fontSize: mq.width * .028,
                    color: AppColor.textGreyColor3,
                    fontWeight: FontWeight.w600,
                  ),
                  Icon(
                    Icons.star,
                    color: AppColor.texthighlight,
                    size: mq.width * .05,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
