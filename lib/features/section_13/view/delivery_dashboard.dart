import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:seer_app/features/section_13/controllers/vehicle_controller.dart';
import 'package:seer_app/utils/components/appbar/transparent_appBar.dart';
import 'package:seer_app/utils/components/buttons/textButton.dart';
import 'package:seer_app/utils/components/container/customeContiner.dart';
import 'package:seer_app/utils/components/customeBottomSheet/custome_bottom_sheet.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/customeTextField.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_images.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

class DeliveryDashboard extends StatelessWidget {
  const DeliveryDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context).size;
    final VehicleController _ = Get.put(VehicleController());

    final List<Map<String, String>> vehicleList = [
      {'title': 'Tanker Truck', 'image': AppImages.truck},
      {'title': 'Refrigerated Van', 'image': AppImages.van},
      {'title': 'FlatBed Truck', 'image': AppImages.truck},
      {'title': 'Box Truck', 'image': AppImages.van},
    ];

    return Scaffold(
      backgroundColor: AppColor.bgColor,
      extendBodyBehindAppBar: true,
      resizeToAvoidBottomInset: false,
      appBar: TransparentAppBar(
        profileIcon: false,
        showLocationIcon: false,
        title: 'Abdullah Noor',
        textColor: Colors.white,
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: SvgPicture.asset(AppSvg.dDashboardBg, fit: BoxFit.cover),
          ),
          Positioned(
            top: mq.height * 0.2,
            left: 16,
            right: 16,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    MyMontserratText(
                      text: 'Book Your',
                      fontSize: mq.width * .05,
                      color: AppColor.bgColor,
                    ),
                    SizedBox(width: mq.width * .02),
                    MyMontserratText(
                      text: 'Delivery',
                      fontSize: mq.width * .05,
                      color: AppColor.texthighlight,
                    ),
                  ],
                ),
                SizedBox(height: mq.height * .02),

                SingleChildScrollView(
                  child: SizedBox(
                    height: mq.height * 1.0,
                    child: Card(
                      elevation: 6,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      color: AppColor.bgColor,
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomTextField(
                              onTap:
                                  () =>
                                      CustomeBottomSheet.showPickupBottomSheet(
                                        context,
                                      ),
                              prefixIcon: Padding(
                                padding: const EdgeInsets.all(10.0),
                                child: Image.asset(
                                  AppImages.shipping,
                                  width: mq.width * .02,
                                  height: mq.width * .02,
                                ),
                              ),
                              hintText: 'Enter Pickup Details',
                              labalText: 'Pickup',
                            ),
                            CustomTextField(
                              onTap:
                                  () =>
                                      CustomeBottomSheet.showPickupBottomSheet(
                                        context,
                                      ),
                              prefixIcon: Padding(
                                padding: const EdgeInsets.all(10.0),
                                child: Image.asset(
                                  AppImages.shipping,
                                  width: mq.width * .02,
                                  height: mq.width * .02,
                                ),
                              ),
                              hintText: 'Enter Drop-Off Details',
                              labalText: 'Drop-Off',
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                ReusableButton2(
                                  isEnable: false,
                                  onTap: () {},
                                  height: mq.height * .06,
                                  width: mq.width * .40,
                                  text: 'Confirm',
                                  textColor: AppColor.bgColor,
                                  borderRadius: 10,
                                ),
                                ReusableButton(
                                  iconData: Icons.add_circle_outlined,
                                  onTap: () {},
                                  height: mq.height * .05,
                                  width: mq.width * .35,
                                  text: 'Add Stop',
                                  textColor: AppColor.greenText,
                                  borderRadius: 10,
                                  backgroundColor: Colors.transparent,
                                ),
                              ],
                            ),
                            SizedBox(height: mq.height * .035),
                            MyMontserratText(
                              text: 'Available Vehicle',
                              fontSize: mq.width * .035,
                            ),
                            SizedBox(height: mq.height * .015),
                            SingleChildScrollView(
                              scrollDirection: Axis.horizontal,
                              child: Row(
                                children: List.generate(vehicleList.length, (
                                  index,
                                ) {
                                  return SizedBox(
                                    width: mq.width * 0.55,
                                    child: VehicleContainer(
                                      index: index,
                                      title: vehicleList[index]['title']!,
                                      image: vehicleList[index]['image']!,
                                    ),
                                  );
                                }),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
