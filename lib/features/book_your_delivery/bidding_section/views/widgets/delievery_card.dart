import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:seer_app/features/book_your_delivery/bidding_section/controller/delievery_card_controller.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/widgets/Delivery_data_foramtter.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

class DeliveryCardWidget extends StatelessWidget {
  const DeliveryCardWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    final controller = Get.put(DeliveryController());

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(sizer.w(11)),
      ),
      elevation: 0.3,
      child: Padding(
        padding: EdgeInsets.all(sizer.w(21)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SvgPicture.asset(AppSvg.truck, height: sizer.h(37)),
                    SizedBox(height: sizer.w(6)),
                    MyMontserratText(
                      text: 'Tanker Truck',
                      fontSize: sizer.w(12),
                      color: AppColor.textGrey,
                      fontWeight: FontWeight.w600,
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    MyMontserratText(
                      text: 'Bid Placed on',
                      fontSize: sizer.w(12),
                      color: AppColor.black,
                      fontWeight: FontWeight.w600,
                    ),
                    MyMontserratText(
                      text: 'Date: 15-05-2025',
                      fontSize: sizer.w(12),
                      color: AppColor.black,
                      fontWeight: FontWeight.w500,
                    ),
                    MyMontserratText(
                      text: 'Time: 05:00pm',
                      fontSize: sizer.w(12),
                      color: AppColor.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ],
                ),
              ],
            ),
            Divider(
              color: AppColor.dividerColor.withAlpha((.3 * 255).round()),
              height: sizer.h(28),
              thickness: sizer.h(2),
            ),
            MyMontserratText(
              text: 'Delivery Details',
              fontSize: sizer.w(14),
              color: AppColor.black,
              fontWeight: FontWeight.w600,
            ),
            SizedBox(height: sizer.h(5)),

            /// Pick Up Section
            GestureDetector(
              onTap: controller.togglePickup,
              child: Obx(
                () => SectionHeader(
                  title: "Pick Up",
                  iconPath: AppSvg.pickUp,
                  subTitle: '2972 Westheimer Rd. Santa Ana, Illinois 85486',
                  isExpanded: controller.showPickupDetails.value,
                ),
              ),
            ),
            Obx(() {
              if (!controller.showPickupDetails.value) {
                return const SizedBox.shrink();
              }
              return Align(
                alignment: Alignment.center,
                child: SizedBox(
                  width: sizer.w(267),
                  child: DeliveryDataForamtter(
                    nameTitle: 'Sender Name',
                    name: 'Abdulla Noor',
                    dateTitle: 'Pick-Up Date',
                    date: '25/08/2025',
                    phoneTitle: 'Phone Number',
                    phoneNumber: '123 123 1234',
                    timeTitle: "Pick-Up Time",
                    time: '10:00pm',
                  ),
                ),
              );
            }),

            /// Drop Off Section
            GestureDetector(
              onTap: controller.toggleDropoff,
              child: Obx(
                () => SectionHeader(
                  title: "Drop Off",
                  iconPath: AppSvg.dropOff,
                  subTitle: '2972 Westheimer Rd. Santa Ana, Illinois 85486',
                  isExpanded: controller.showDropoffDetails.value,
                ),
              ),
            ),
            Obx(() {
              if (!controller.showDropoffDetails.value) {
                return const SizedBox.shrink();
              }
              return Align(
                alignment: Alignment.center,
                child: SizedBox(
                  width: sizer.w(267),
                  child: DeliveryDataForamtter(
                    nameTitle: 'Receiver Name',
                    name: 'Prashant Kushwaha',
                    dateTitle: 'Drop-Off Date',
                    date: '26/08/2025',
                    phoneTitle: 'Phone Number',
                    phoneNumber: '123 123 1234',
                    timeTitle: "Drop-Off Time",
                    time: '10:00pm',
                  ),
                ),
              );
            }),

            SizedBox(height: sizer.h(19)),

            // Product Description
            Align(
              alignment: Alignment.centerLeft,
              child: MyMontserratText(
                text: "Delivery Product Description",
                color: AppColor.textColor,
                fontSize: sizer.w(14),
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: sizer.w(4)),
            MyMontserratText(
              text:
                  "A stylish and comfortable sofa set featuring high-quality velvet fabric and dense foam cushions.",
              fontSize: sizer.w(14),
              color: AppColor.textGrey,
              fontWeight: FontWeight.normal,
            ),
          ],
        ),
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  final String title;
  final String? subTitle;
  final String iconPath;
  final bool isExpanded;

  const SectionHeader({
    super.key,
    required this.title,
    required this.iconPath,
    required this.isExpanded,
    this.subTitle,
  });

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);

    return Padding(
      padding: EdgeInsets.symmetric(vertical: sizer.w(9)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(iconPath, width: sizer.w(39)),
          SizedBox(width: sizer.w(9)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    MyMontserratText(
                      text: title,
                      fontSize: sizer.w(14),
                      fontWeight: FontWeight.w700,
                      color: AppColor.textColor,
                    ),
                    Icon(
                      isExpanded
                          ? Icons.keyboard_arrow_up_outlined
                          : Icons.keyboard_arrow_down_outlined,
                      size: sizer.w(30),
                    ),
                  ],
                ),
                if (subTitle != null && subTitle!.isNotEmpty) ...[
                  MyMontserratText(
                    text: subTitle!,
                    color: AppColor.borderColor,
                    fontWeight: FontWeight.w500,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    fontSize: sizer.w(12),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
