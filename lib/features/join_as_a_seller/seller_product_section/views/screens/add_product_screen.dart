import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/features/join_as_a_seller/seller_product_section/controllers/add_product_screen_controller.dart';
import 'package:seer_app/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app/utils/components/buttons/textbutton.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/custom_dropdown.dart';
import 'package:seer_app/utils/components/textfields/customeTextField.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

class AddProductScreen extends StatelessWidget {
  AddProductScreen({super.key});

  final ExpandedDropdownController dropdownController = Get.put(
    ExpandedDropdownController(),
  );

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AddProductScreenController());
    var mq = MediaQuery.of(context).size;
    return Scaffold(
      appBar: SimpleAppbar(
        title: 'Add Product',
        leadingIcon: SvgPicture.asset(AppSvg.backIcon),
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
              CustomExpandedDropdown(
                title: "Category",
                controller: dropdownController,
                buttonWidth: mq.width * .9,
                buttonHeight: mq.height * .06,
                listOfItems: controller.categoryOptions,
              ),
              SizedBox(height: mq.width * .025),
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
              Obx(
                () =>
                    controller.images.isEmpty
                        ? GestureDetector(
                          onTap: controller.pickImage,
                          child: Container(
                            width: mq.width * 0.23,
                            height: mq.width * 0.23,
                            decoration: BoxDecoration(
                              color: AppColor.white,
                              border: Border.all(
                                color: AppColor.textfieldColor,
                              ),
                              borderRadius: BorderRadius.circular(
                                mq.width * .04,
                              ),
                            ),
                            child: SvgPicture.asset(
                              AppSvg.addIcon,
                              fit: BoxFit.scaleDown,
                            ),
                          ),
                        )
                        : Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: List.generate(
                            controller.images.length,
                            (index) => Stack(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(
                                    mq.width * .04,
                                  ),
                                  child: Image.file(
                                    controller.images[index],
                                    width: mq.width * 0.25,
                                    height: mq.width * 0.25,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                Positioned(
                                  top: mq.width * .001,
                                  right: mq.width * .001,
                                  child: GestureDetector(
                                    onTap: () => controller.removeImage(index),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: AppColor.black.withAlpha(
                                          (.5 * 255).round(),
                                        ),
                                        shape: BoxShape.circle,
                                      ),
                                      padding: const EdgeInsets.all(4),
                                      child: Icon(
                                        Icons.close,
                                        size: mq.width * .05,
                                        color: AppColor.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          )..add(
                            GestureDetector(
                              onTap: controller.pickImage,
                              child: Container(
                                width: mq.width * 0.25,
                                height: mq.width * 0.25,
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  border: Border.all(
                                    color: Colors.grey.shade400,
                                  ),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: SvgPicture.asset(
                                  AppSvg.addIcon,
                                  fit: BoxFit.scaleDown,
                                ),
                              ),
                            ),
                          ),
                        ),
              ),
              SizedBox(height: mq.width * .08),

              ReusableButton(
                onTap: () {
                  final productData = {
                    'name': controller.productNameController.text,
                    'description': controller.descriptionController.text,
                    'price': controller.priceController.text,
                    'category': dropdownController.valueSelected.value,
                  };
                  controller.priceController.clear();
                  controller.descriptionController.clear();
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
