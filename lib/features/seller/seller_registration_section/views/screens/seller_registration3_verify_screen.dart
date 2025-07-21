import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:seer_app/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app/utils/components/buttons/textButton.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/customeTextField.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/routes/route_constant.dart';

class SellerRegistration3VerifyScreen extends StatelessWidget {
  SellerRegistration3VerifyScreen({super.key});
  var images = <File>[].obs;

  Future<void> pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);
    if (pickedFile != null) {
      images.add(File(pickedFile.path));
      images.refresh();

      print(
        "images listtttttttttttttttttttttttttttttttttttttttttttttttttttttttt: $images",
      );
    }
  }

  void removeImage(int index) {
    images.removeAt(index);
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: AppColor.bgColor,
      appBar: SimpleAppbar(
        title: 'Seller registration',
        leadingIcon: Icon(Icons.arrow_back),
      ),
      body: Column(
        children: [
          MyMontserratText(
            textAlign: TextAlign.center,
            text: "Identity Verification",
            fontWeight: FontWeight.w600,
            color: AppColor.black,
            fontSize: width * 0.040,
          ),
          CustomTextField(
            labalText: "National ID",
            // controller: controller.nameController,
            hintText: "Enter your national ID",
            keyboardType: TextInputType.name,

            // isPassword: controller.isObscure.value,
            fillColor: Colors.white,
            // validator: Validator.validateFullName,
          ),
          SizedBox(height: height * 0.03),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 1,
            ),
            itemCount: images.length + 1,
            itemBuilder: (context, index) {
              return Stack(
                children: [
                  if (images.isNotEmpty)
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: Image.file(
                        images[index],
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: double.infinity,
                      ),
                    ),
                  Positioned(
                    top: 2,
                    right: 1,
                    child: GestureDetector(
                      onTap: () => removeImage(index),
                      child: Icon(Icons.delete),
                      // SvgPicture.asset(
                      //   AppSvg.minuscirlce,
                      //   height: height * 0.02,
                      // ),
                    ),
                  ),
                ],
              );
            },

            // return GestureDetector(
            //   onTap: () {
            //     pickImage();
            //   },
            //   child: Container(
            //     decoration: BoxDecoration(
            //       borderRadius: BorderRadius.circular(10),
            //       border: Border.all(color: AppColor.grey),
            //     ),
            //     child: Center(
            //       child: Icon(Icons.add),
            //       // SvgPicture.asset(
            //       //   AppSvg.greyPlusIcon,
            //       //   height: height * 0.05,
            //       // ),
            //     ),
            //   ),
            // );
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.05,
            vertical: height * 0.02,
          ),
          child: ReusableButton(
            borderRadius: 6,
            onTap: () {
              context.pushNamed(RouteConstants.sellerregistration4);
            },
            height: height * 0.06,
            width: width,
            text: "Next",
            backgroundColor: AppColor.primaryColor2,
            textColor: AppColor.primaryColor1,
          ),
        ),
      ),
    );
  }
}
