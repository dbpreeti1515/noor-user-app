import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/join_as_a_seller/seller_product_section/controllers/add_product_screen_controller.dart';
import 'package:seer_app/utils/components/appbar/simple_appbar.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/custom_dropdown.dart';
import 'package:seer_app/utils/components/textfields/custom_text_field.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

class AddProductScreen extends StatelessWidget {
  AddProductScreen({super.key});

  final ExpandedDropdownController dropdownController = Get.put(
    ExpandedDropdownController(),
  );

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AddProductScreenController());
    final sizer = AppSizer(context);
    return Scaffold(
      appBar: SimpleAppbar(
        title: L10n.tr.addProduct,
        leadingIcon: SvgPicture.asset(AppSvg.backIcon),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(sizer.w(21)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomTextField(
                controller: controller.productNameController,
                borderRadius: sizer.w(11),
                hintText: L10n.tr.enterProductName,
                labalFontWeight: FontWeight.w500,
                labalText: L10n.tr.productName,
              ),

              CustomTextField(
                controller: controller.descriptionController,
                hintText: L10n.tr.enterDescription,
                isNotesField: true,
                labalFontWeight: FontWeight.w500,
                labalText: L10n.tr.description,
                maxLines: 4,
                borderRadius: sizer.w(11),
              ),
              SizedBox(height: sizer.w(11)),
              CustomExpandedDropdown(
                title: L10n.tr.category,
                controller: dropdownController,
                buttonWidth: sizer.w(387),
                buttonHeight: sizer.h(56),
                listOfItems: controller.categoryOptions,
              ),
              SizedBox(height: sizer.w(11)),
              CustomTextField(
                controller: controller.priceController,
                hintText: L10n.tr.enterProductPrice,
                labalFontWeight: FontWeight.w500,
                labalText: L10n.tr.price,
                borderRadius: sizer.w(11),
                keyboardType: TextInputType.number,
              ),
              SizedBox(height: sizer.w(11)),
              MyMontserratText(
                text: L10n.tr.productImages,
                color: AppColor.shelterBlack,
                fontSize: sizer.w(20),
                fontWeight: FontWeight.w600,
              ),
              SizedBox(height: sizer.w(11)),
              Obx(
                () =>
                    controller.images.isEmpty
                        ? GestureDetector(
                          onTap: controller.pickImage,
                          child: Container(
                            width: sizer.w(99),
                            height: sizer.w(99),
                            decoration: BoxDecoration(
                              color: AppColor.white,
                              border: Border.all(
                                color: AppColor.textfieldColor,
                              ),
                              borderRadius: BorderRadius.circular(sizer.w(17)),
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
                                    sizer.w(17),
                                  ),
                                  child: Image.file(
                                    controller.images[index],
                                    width: sizer.w(107),
                                    height: sizer.w(107),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                Positioned(
                                  top: sizer.w(1),
                                  right: sizer.w(1),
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
                                        size: sizer.w(21),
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
                                width: sizer.w(107),
                                height: sizer.w(107),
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
              SizedBox(height: sizer.w(34)),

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
                height: sizer.w(47),
                width: sizer.w(387),
                text: L10n.tr.save,
                backgroundColor: AppColor.greenText,
                textColor: AppColor.white,
                borderRadius: sizer.w(11),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
