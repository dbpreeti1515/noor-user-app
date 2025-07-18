import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/dateFormater/date_formet.dart';
import 'package:seer_app/utils/components/dateFormater/date_input_controller.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/customeTextField.dart';
import 'package:seer_app/utils/components/time_formatter/time_input_field.dart';
import 'package:seer_app/utils/components/time_formatter/time_input_field_controller.dart';
import 'package:seer_app/utils/constants/app_colors.dart';

class HomeBottomSheets {
  static void showPickupBottomSheet(BuildContext context) {
    var mq = MediaQuery.of(context).size;
    final nameCtrl = TextEditingController();
    final phoneCtrl = TextEditingController();
    final DateInputController dateController = Get.put(DateInputController());
    final TimeInputController timeInputController = Get.put(
      TimeInputController(),
    );

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        final width = MediaQuery.sizeOf(context).width;
        final height = MediaQuery.sizeOf(context).height;
        return Padding(
          padding: MediaQuery.of(context).viewInsets,
          child: StatefulBuilder(
            builder: (context, setState) {
              return Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: mq.width * .05,
                  vertical: mq.height * .02,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(height: mq.height * .02),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.location_on_outlined, size: 30),
                            SizedBox(width: mq.width * .01),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                MyMontserratText(
                                  text: 'Add Location',
                                  color: AppColor.textColor,

                                  fontSize: mq.width * .04,
                                ),
                                MyMontserratText(
                                  text: 'Sender Location',
                                  fontSize: mq.width * .03,
                                  color: AppColor.textGreyColor,
                                  fontWeight: FontWeight.normal,
                                ),
                              ],
                            ),
                          ],
                        ),
                        GestureDetector(
                          onTap: () {
                            showLocationbottomSheet(context);
                          },
                          child: Container(
                            padding: EdgeInsets.all(5),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              border: Border.all(
                                width: 1,
                                color: AppColor.greenText,
                              ),
                            ),
                            child: MyMontserratText(
                              text: 'Select',
                              color: AppColor.greenText,
                              fontWeight: FontWeight.normal,
                              fontSize: mq.width * .035,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: mq.height * .02),

                    CustomTextField(
                      hintText: "Enter Sender's full name",
                      labalText: "Sender's name",
                      controller: nameCtrl,
                    ),

                    CustomTextField(
                      hintText: "Enter Sender's Phone number",
                      labalText: "Sender's Phone number",
                      controller: phoneCtrl,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: mq.width * 0.42,
                          child: DateInputField(
                            hintText: 'DD/MM/YYYY',
                            title: 'Date',
                          ),
                        ),
                        SizedBox(width: mq.width * 0.02),
                        SizedBox(
                          width: mq.width * 0.42,
                          child: TimeInputField(title: 'Time'),
                        ),
                      ],
                    ),

                    SizedBox(height: mq.height * .02),
                    ReusableButton(
                      onTap: () {
                        print(nameCtrl.text);
                        print(phoneCtrl.text);
                        print(dateController.textEditingController.text);
                        print(timeInputController.formattedTime);
                        context.pop();
                      },
                      height: mq.height * .05,
                      borderRadius: 10,
                      width: mq.width * .9,
                      text: 'Confirm and Proceed',
                      backgroundColor: AppColor.greenText,
                      textColor: AppColor.bgColor,
                    ),
                    SizedBox(height: mq.height * .01),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }

  //location bottom sheet
  static void showLocationbottomSheet(BuildContext context) {
    var mq = MediaQuery.of(context).size;
    final searchCtrl = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: MediaQuery.of(context).viewInsets,
          child: StatefulBuilder(
            builder: (context, setState) {
              return SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.all(mq.width * .05),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      SizedBox(height: mq.height * .025),
                      CustomTextField(
                        labalFontWeight: FontWeight.w700,
                        labalText: 'Add Location',
                        hintText: 'Pick Up location',
                        controller: searchCtrl,
                        prefixIcon: Icon(Icons.location_on_outlined),
                      ),
                      SizedBox(height: mq.height * .65),
                      ReusableButton(
                        onTap: () {
                          context.pop();
                        },
                        height: mq.height * .06,
                        borderRadius: 10,
                        width: mq.width * 1,
                        text: 'Confirm And Proceed',
                        backgroundColor: AppColor.greenText,
                        textColor: AppColor.bgColor,
                      ),
                      SizedBox(height: mq.height * .03),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
