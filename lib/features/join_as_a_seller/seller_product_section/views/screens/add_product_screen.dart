import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/features/join_as_a_seller/seller_product_section/controllers/add_product_screen_controller.dart';
import 'package:seer_app/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app/utils/components/buttons/textButton.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/customeTextField.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

class AddProductScreen extends StatelessWidget {
  const AddProductScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AddProductScreenController());
    var mq = MediaQuery.of(context).size;
    return Scaffold(
      appBar: SimpleAppbar(
        title: 'Add Product',
        leadingIcon: SvgPicture.asset(AppSvg.backIcon),
        onTap: () {
          context.pop();
        },
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(mq.width * .05),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomTextField(
                controller: controller.productNameController,
                borderRadius: mq.width * .025,
                hintText: 'Enter Product Name',
                labalFontWeight: FontWeight.w500,
                labalText: 'Product Name',
              ),

              CustomTextField(
                controller: controller.descriptionController,
                hintText: 'Enter Description',
                isNotesField: true,
                textFieldHeight: mq.height * .24,
                labalFontWeight: FontWeight.w500,
                labalText: 'Description',
                maxLines: 4,
                borderRadius: mq.width * .025,
              ),
              SizedBox(height: mq.width * .025),
              CustomTextField(
                controller: controller.categoryController,
                hintText: 'Select Category',
                labalFontWeight: FontWeight.w500,
                labalText: 'Category',
                borderRadius: mq.width * .025,
                readOnly: true,
              ),
              CustomTextField(
                controller: controller.priceController,
                hintText: 'Enter Product Price',
                labalFontWeight: FontWeight.w500,
                labalText: 'Price',
                borderRadius: mq.width * .025,
                keyboardType: TextInputType.number,
              ),
              SizedBox(height: mq.width * .025),
              MyMontserratText(
                text: 'Product Images',
                color: AppColor.shelterBlack,
                fontSize: mq.width * .046,
                fontWeight: FontWeight.w600,
              ),
              SizedBox(height: mq.width * .025),
              Container(
                width: mq.width * .23,
                height: mq.width * .23,
                decoration: BoxDecoration(
                  border: Border.all(
                    width: mq.width * .005,
                    color: AppColor.textfieldColor,
                  ),
                  borderRadius: BorderRadius.circular(mq.width * .025),
                ),
                child: SvgPicture.asset(AppSvg.addIcon, fit: BoxFit.scaleDown),
              ),
              SizedBox(height: mq.width * .08),

              ReusableButton(
                onTap: () {
                  final productData = {
                    'name': controller.productNameController.text,
                    'description': controller.descriptionController.text,
                    'category': controller.categoryController.text,
                    'price': controller.priceController.text,
                  };
                  controller.priceController.clear();
                  controller.descriptionController.clear();
                  controller.categoryController.clear();
                  controller.productNameController.clear();
                  context.pop(productData);
                },
                height: mq.width * .11,
                width: mq.width * .9,
                text: 'Save',
                backgroundColor: AppColor.greenText,
                textColor: AppColor.white,
                borderRadius: mq.width * .025,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
