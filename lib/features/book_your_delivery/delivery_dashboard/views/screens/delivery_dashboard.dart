import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:seer_app/features/book_your_delivery/delivery_dashboard/controllers/vehicle_controller.dart';
import 'package:seer_app/features/book_your_delivery/delivery_dashboard/views/widgets/vehical_container.dart';
import 'package:seer_app/utils/components/appbar/transparent_appBar.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/features/book_your_delivery/delivery_dashboard/views/widgets/home_bottomsheets.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/customeTextField.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

class DeliveryDashboard extends StatelessWidget {
  const DeliveryDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context).size;
    final VehicleController _ = Get.put(VehicleController());

    final List<Map<String, String>> vehicleList = [
      {'title': 'Tanker Truck', 'image': AppSvg.truck},
      {'title': 'Refrigerated Van', 'image': AppSvg.van},
      {'title': 'FlatBed Truck', 'image': AppSvg.truck},
      {'title': 'Box Truck', 'image': AppSvg.van},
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
          Positioned.fill(
            top: mq.height * 0.16,
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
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

                  Card(
                    elevation: 1,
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
                                () => HomeBottomSheets.showPickupBottomSheet(
                                  context,
                                ),
                            prefixIcon: Padding(
                              padding: const EdgeInsets.all(10.0),
                              child: SvgPicture.asset(AppSvg.shipping),
                            ),
                            hintText: 'Enter Pickup Details',
                            labalText: 'Pickup',
                          ),
                          CustomTextField(
                            onTap:
                                () => HomeBottomSheets.showPickupBottomSheet(
                                  context,
                                ),
                            prefixIcon: Padding(
                              padding: const EdgeInsets.all(10.0),
                              child: SvgPicture.asset(AppSvg.shipping),
                            ),
                            hintText: 'Enter Drop-Off Details',
                            labalText: 'Drop-Off',
                          ),
                          SizedBox(height: mq.height * .02),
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
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: mq.height * .035),
                  MyMontserratText(
                    text: 'Available Vehicle',
                    fontSize: mq.width * .035,
                    color: AppColor.textColor,
                  ),
                  SizedBox(height: mq.height * .015),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: List.generate(vehicleList.length, (index) {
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
                  SizedBox(height: mq.height * 0.05),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
