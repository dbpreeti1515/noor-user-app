import 'package:flutter/material.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

void showDriverDetailBottomSheet(BuildContext context) {
  var mq = MediaQuery.of(context).size;

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.white,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(mq.width * .075),
      ),
    ),
    builder: (context) {
      return SafeArea(
        child: Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: mq.width * .05,
                vertical: mq.height * .03,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        children: [
                          CircleAvatar(
                            radius: mq.width * 0.075,
                            backgroundImage: NetworkImage(
                              'https://static.vecteezy.com/system/resources/thumbnails/037/098/807/small/ai-generated-a-happy-smiling-professional-man-light-blurry-office-background-closeup-view-photo.jpg',
                            ),
                          ),
                          MyMontserratText(
                            text: "Esther Howard",
                            color: AppColor.black,
                            fontSize: mq.width * .046,
                            fontWeight: FontWeight.w600,
                          ),
                        ],
                      ),
                      Container(
                        height: mq.width * .15,
                        width: mq.width * .27,
                        alignment: Alignment.center,
                        padding: EdgeInsets.symmetric(
                          horizontal: mq.width * .01,
                          vertical: mq.width * .005,
                        ),
                        decoration: BoxDecoration(
                          color: AppColor.greenText.withAlpha(
                            (.1 * 255).round(),
                          ),
                          borderRadius: BorderRadius.circular(mq.width * .02),
                        ),
                        child: Column(
                          children: [
                            MyMontserratText(
                              text: "110﷼",
                              fontSize: mq.width * .0467,
                              color: AppColor.greenText,
                              fontWeight: FontWeight.w700,
                            ),
                            MyMontserratText(
                              text: "Bid Price",
                              fontSize: mq.width * .032,
                              color: AppColor.textGrey,
                              fontWeight: FontWeight.w600,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: mq.height * .01),

                  /// Info Rows
                  _infoRow("Total Deliveries", "35", context),
                  _infoRow("Experience", "5 years", context),
                  _infoRow("License Plate Number", "ABC-1234", context),
                  _infoRow("Vehicle Type", "Tanker Truck", context),

                  SizedBox(height: mq.height * .025),

                  MyMontserratText(
                    text:
                        'Experienced driver with 5+ years in logistics and cargo handling. Specializes in delivering fragile and large items with utmost care and efficiency',
                    fontSize: mq.width * .032,
                    fontWeight: FontWeight.w300,
                    color: AppColor.mainBlack,
                    maxLines: 3,
                  ),

                  SizedBox(height: mq.height * .025),

                  Align(
                    alignment: Alignment.centerLeft,
                    child: MyMontserratText(
                      text: "User Reviews",
                      fontSize: mq.width * .032,
                      color: AppColor.mainBlack,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 12),

                  _reviewTile(
                    context,
                    mq,
                    name: "Jane Cooper",
                    imageUrl:
                        "https://i.pinimg.com/736x/b8/5e/9d/b85e9df9e9b75bcce3a767eb894ef153.jpg",
                    rating: 4,
                    comment:
                        "John was punctual and handled my items carefully. Highly recommended!",
                  ),
                  const SizedBox(height: 8),
                  _reviewTile(
                    context,
                    mq,
                    name: "Jane Cooper",
                    imageUrl:
                        "https://i.pinimg.com/736x/54/78/4f/54784fb4cb21744c5ec16b2148db06bb.jpg",
                    rating: 4,
                    comment:
                        "John was punctual and handled my items carefully. Highly recommended!",
                  ),

                  SizedBox(height: mq.width * .025),

                  ReusableButton2(
                    onTap: () {
                      context.pop();
                    },
                    height: mq.height * .06,
                    width: mq.width,
                    text: 'Select Driver',
                    isEnable: true,
                    textColor: AppColor.bgColor,
                    borderRadius: 10,
                  ),
                  SizedBox(height: mq.width * .025),
                ],
              ),
            ),
          ),
        ),
      );
    },
  );
}

Widget _infoRow(String title, String value, BuildContext context) {
  var mq = MediaQuery.of(context).size;
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        SizedBox(
          width: mq.width * 0.4,
          child: MyMontserratText(
            text: title,
            fontSize: mq.width * .032,
            color: AppColor.mainBlack,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(
          width: mq.width * 0.05,
          child: MyMontserratText(
            text: ':',
            fontSize: mq.width * .032,
            color: AppColor.mainBlack,
          ),
        ),

        MyMontserratText(
          text: value,
          fontSize: mq.width * .032,
          color: AppColor.dateGrey,
          fontWeight: FontWeight.w500,
        ),
      ],
    ),
  );
}

Widget _reviewTile(
  BuildContext context,
  Size mq, {
  required String name,
  required String imageUrl,
  required int rating,
  required String comment,
}) {
  var mq = MediaQuery.of(context).size;
  return Container(
    padding: EdgeInsets.all(mq.width * .02),
    decoration: BoxDecoration(
      border: Border.all(color: AppColor.textfieldColor),
      borderRadius: BorderRadius.circular(mq.width * .015),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            CircleAvatar(
              backgroundImage: NetworkImage(imageUrl),
              radius: mq.width * .06,
            ),
            SizedBox(width: mq.width * .01),
            MyMontserratText(
              text: name,
              color: AppColor.mainBlack,
              fontWeight: FontWeight.w500,
              fontSize: mq.width * .032,
            ),
            const Spacer(),
            RatingBarIndicator(
              rating: rating.toDouble(),
              itemPadding: EdgeInsets.all(mq.width * .005),
              itemBuilder:
                  (context, index) => SvgPicture.asset(
                    AppSvg.ratingStar,
                    colorFilter: ColorFilter.mode(
                      AppColor.texthighlight,
                      BlendMode.srcIn,
                    ),
                  ),
              itemCount: 5,
              itemSize: 18,
              direction: Axis.horizontal,
            ),
          ],
        ),
        SizedBox(height: mq.height * .005),
        MyMontserratText(
          text: comment,
          color: AppColor.grey,
          fontSize: mq.width * .027,
          fontWeight: FontWeight.w400,
          maxLines: 2,
        ),
      ],
    ),
  );
}
