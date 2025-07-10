import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/container/status_container.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

class ReviewBookingScreen extends StatelessWidget {
  const ReviewBookingScreen({super.key});
  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.of(context).size;
    return Scaffold(
      appBar: SimpleAppbar(
        title: 'Review Booking',
        leadingWidth: mq.width * .05,
        leadingIcon: SvgPicture.asset(AppSvg.backIcon),
        onTap: () {
          context.pop();
        },
      ),
      body: Padding(
        padding: EdgeInsets.all(mq.width * .05),
        child: Column(
          children: [
            Row(
              children: [
                Stack(
                  children: [
                    Container(
                      height: mq.height * .07,
                      width: mq.width * .2,
                      decoration: BoxDecoration(shape: BoxShape.circle),
                      clipBehavior: Clip.antiAlias,
                      child: Image.network(
                        'https://static.vecteezy.com/system/resources/thumbnails/037/098/807/small/ai-generated-a-happy-smiling-professional-man-light-blurry-office-background-closeup-view-photo.jpg',
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      bottom: mq.width * .001,
                      right: mq.width * .035,
                      child: Container(
                        height: mq.height * .03,
                        width: mq.width * .13,
                        decoration: BoxDecoration(
                          color: AppColor.bgColor,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Row(
                          children: [
                            Icon(Icons.star, color: Colors.amber, size: 16),
                            Text("4.8", style: TextStyle(fontSize: 14)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MyMontserratText(
                      text: "Esther Howard",
                      color: AppColor.textColor,
                      fontWeight: FontWeight.w500,
                      fontSize: mq.width * .04,
                    ),
                  ],
                ),
                Spacer(),
                SvgPicture.asset(AppSvg.chatFrame),
              ],
            ),
            SizedBox(height: mq.height * .01),
            // Amount
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                MyMontserratText(
                  text: "Finalize Amount :",
                  color: AppColor.textColor.withAlpha((.8 * 255).round()),
                  fontWeight: FontWeight.w500,
                  fontSize: mq.width * .04,
                ),
                MyMontserratText(
                  text: "110﷼",
                  color: AppColor.greenText,
                  fontSize: mq.width * .08,
                ),
              ],
            ),
            SizedBox(height: mq.height * .01),

            // Delivery Details
            Align(
              alignment: Alignment.centerLeft,
              child: MyMontserratText(
                text: "Delivery Details",
                color: AppColor.textColor,
                fontWeight: FontWeight.w600,
                fontSize: mq.width * .04,
              ),
            ),
            SizedBox(height: mq.height * .02),

            // Pickup Info
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SvgPicture.asset(AppSvg.pickUp),
                SizedBox(width: mq.width * .025),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          MyMontserratText(
                            text: 'Pick-Up',
                            fontSize: mq.width * .04,
                            fontWeight: FontWeight.w700,
                            color: AppColor.textColor,
                          ),
                          StatusContainer(
                            containerColor: AppColor.greenText.withAlpha(
                              (0.05 * 255).round(),
                            ),
                            textColor: AppColor.greenText,
                            title: 'Pick-Up',
                          ),
                        ],
                      ),
                      SizedBox(height: mq.width * .015),
                      MyMontserratText(
                        text: '2972 Westheimer Rd. Santa Ana, Illinois 85486',
                        color: AppColor.borderColor,
                        fontWeight: FontWeight.w500,
                        maxLines: 1,
                        fontSize: mq.width * .035,
                      ),
                      SizedBox(height: mq.height * .005),
                      Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              MyMontserratText(
                                text: "Sender Name",
                                color: AppColor.textColor.withAlpha(
                                  (.8 * 255).round(),
                                ),
                                fontWeight: FontWeight.w500,
                                fontSize: mq.width * .04,
                              ),
                              MyMontserratText(
                                text: "Abdullah Noor",
                                color: AppColor.textColor.withAlpha(
                                  (.8 * 255).round(),
                                ),
                                fontWeight: FontWeight.normal,
                                fontSize: mq.width * .035,
                              ),
                              SizedBox(height: mq.height * .015),
                              MyMontserratText(
                                text: "Pick-Up Date",
                                color: AppColor.textColor.withAlpha(
                                  (.8 * 255).round(),
                                ),
                                fontWeight: FontWeight.w500,
                                fontSize: mq.width * .04,
                              ),
                              MyMontserratText(
                                text: "22/07/2025",
                                color: AppColor.textColor.withAlpha(
                                  (.8 * 255).round(),
                                ),
                                fontWeight: FontWeight.normal,
                                fontSize: mq.width * .035,
                              ),
                            ],
                          ),
                          SizedBox(width: mq.width * .06),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              MyMontserratText(
                                text: "Phone Number",
                                color: AppColor.textColor.withAlpha(
                                  (.8 * 255).round(),
                                ),
                                fontWeight: FontWeight.w500,
                                fontSize: mq.width * .04,
                              ),
                              MyMontserratText(
                                text: "123 123 1235",
                                color: AppColor.textColor.withAlpha(
                                  (.8 * 255).round(),
                                ),
                                fontWeight: FontWeight.normal,
                                fontSize: mq.width * .035,
                              ),
                              SizedBox(height: mq.height * .015),
                              MyMontserratText(
                                text: "Pick-Up Time",
                                color: AppColor.textColor.withAlpha(
                                  (.8 * 255).round(),
                                ),
                                fontWeight: FontWeight.w500,
                                fontSize: mq.width * .04,
                              ),
                              MyMontserratText(
                                text: "03:00 PM",
                                color: AppColor.textColor.withAlpha(
                                  (.8 * 255).round(),
                                ),
                                fontWeight: FontWeight.normal,
                                fontSize: mq.width * .035,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),

            SizedBox(height: 16),

            // Drop-Off Info
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SvgPicture.asset(AppSvg.pickUp),
                SizedBox(width: mq.width * .025),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          MyMontserratText(
                            text: 'Drop-Off',
                            fontSize: mq.width * .04,
                            fontWeight: FontWeight.w700,
                            color: AppColor.textColor,
                          ),
                          StatusContainer(
                            containerColor: AppColor.greenText.withAlpha(
                              (0.05 * 255).round(),
                            ),
                            textColor: AppColor.greenText,
                            title: 'Deliver',
                          ),
                        ],
                      ),
                      SizedBox(height: mq.width * .015),
                      MyMontserratText(
                        text: '1901 Thornridge Cir. Shiloh, Hawaii 81063',
                        color: AppColor.borderColor,
                        fontWeight: FontWeight.w500,
                        maxLines: 1,
                        fontSize: mq.width * .035,
                      ),
                      SizedBox(height: mq.height * .005),
                      Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              MyMontserratText(
                                text: "Receiver Name",
                                color: AppColor.textColor.withAlpha(
                                  (.8 * 255).round(),
                                ),
                                fontWeight: FontWeight.w500,
                                fontSize: mq.width * .04,
                              ),
                              MyMontserratText(
                                text: "Archit Batham",
                                color: AppColor.textColor.withAlpha(
                                  (.8 * 255).round(),
                                ),
                                fontWeight: FontWeight.normal,
                                fontSize: mq.width * .035,
                              ),
                              SizedBox(height: mq.height * .015),
                              MyMontserratText(
                                text: "Pick-Up Date",
                                color: AppColor.textColor.withAlpha(
                                  (.8 * 255).round(),
                                ),
                                fontWeight: FontWeight.w500,
                                fontSize: mq.width * .04,
                              ),
                              MyMontserratText(
                                text: "24/07/2025",
                                color: AppColor.textColor.withAlpha(
                                  (.8 * 255).round(),
                                ),
                                fontWeight: FontWeight.normal,
                                fontSize: mq.width * .035,
                              ),
                            ],
                          ),
                          SizedBox(width: mq.width * .06),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              MyMontserratText(
                                text: "Receiver Number",
                                color: AppColor.textColor.withAlpha(
                                  (.8 * 255).round(),
                                ),
                                fontWeight: FontWeight.w500,
                                fontSize: mq.width * .04,
                              ),
                              MyMontserratText(
                                text: "999 777 8414",
                                color: AppColor.textColor.withAlpha(
                                  (.8 * 255).round(),
                                ),
                                fontWeight: FontWeight.normal,
                                fontSize: mq.width * .035,
                              ),
                              SizedBox(height: mq.height * .015),
                              MyMontserratText(
                                text: "Pick-Up Time",
                                color: AppColor.textColor.withAlpha(
                                  (.8 * 255).round(),
                                ),
                                fontWeight: FontWeight.w500,
                                fontSize: mq.width * .04,
                              ),
                              MyMontserratText(
                                text: "04:00 PM",
                                color: AppColor.textColor.withAlpha(
                                  (.8 * 255).round(),
                                ),
                                fontWeight: FontWeight.normal,
                                fontSize: mq.width * .035,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),

            SizedBox(height: mq.height * .020),

            // Product Description
            Align(
              alignment: Alignment.centerLeft,
              child: MyMontserratText(
                text: "Delivery Product Description",
                color: AppColor.textColor,
                fontSize: mq.width * .04,
              ),
            ),
            SizedBox(height: mq.width * .01),
            MyMontserratText(
              text:
                  "A stylish and comfortable sofa set featuring high-quality velvet fabric and dense foam cushions.",
              fontSize: mq.width * .035,
              color: AppColor.textGreyColor,
              fontWeight: FontWeight.normal,
            ),

            SizedBox(height: mq.width * .05),

            InkWell(
              onTap: () {},
              child: MyMontserratText(
                text: "Give Feedback",
                fontSize: mq.width * .04,
                color: AppColor.greenText,
                fontWeight: FontWeight.bold,
                textDecoration: TextDecoration.underline,
              ),
            ),

            Spacer(),
            ReusableButton2(
              onTap: () {},
              height: mq.height * .06,
              width: mq.width * 1,
              text: 'Pay 110 ﷼',
              isEnable: true,
              textColor: AppColor.bgColor,
              borderRadius: 10,
            ),
          ],
        ),
      ),
    );
  }
}

// onPressed: () {
//   context.pushNamed(
//     RouteConstants.reviewBooking,
//     extra: ReviewBookingArgs(
//       senderName: 'Abdullah Noor',
//       senderPhone: '123 123 1234',
//       pickupAddress: '2972 Westheimer Rd. Santa Ana, Illinois 85486',
//       pickupDate: '20/07/2025',
//       pickupTime: '03:00 PM',
//       dropOffName: 'Archit Batham',
//       dropOffPhone: '999 399 9257',
//       dropOffAddress: '1901 Thornridge Cir. Shiloh, Hawaii 81063',
//       dropOffDate: '22/07/2025',
//       dropOffTime: '04:00 PM',
//       statusPickup: 'Loading',
//       statusDrop: 'Pending',
//     ),
//   );
// }
