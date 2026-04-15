import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/features/customer_app/join_as_a_seller/seller_product_section/models/seller_product_model.dart';
import 'package:seer_app/features/customer_app/join_as_a_seller/seller_product_section/controllers/add_product_screen_controller.dart';
import 'package:seer_app/utils/components/alert_dialog/custom_alert_dialog.dart';
import 'package:seer_app/utils/components/app_bar/simple_appbar.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/image/multi_image_picker_form_field.dart';
import 'package:seer_app/utils/components/shimmer/app_shimmer_effect.dart';
import 'package:seer_app/utils/components/snackbar/app_snackbar.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/dropdown/custom_dropdown.dart';
import 'package:seer_app/utils/components/textfields/custom_textfield.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';
import 'package:seer_app/utils/validators/validators.dart';

class AddProductScreen extends StatefulWidget {
  final SellerProductModel? product;
  const AddProductScreen({super.key, this.product});

  @override
  State<AddProductScreen> createState() => _AddProductScreenState();
}

class _AddProductScreenState extends State<AddProductScreen> {
  late final AddProductScreenController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.put(AddProductScreenController());
    if (widget.product != null) {
      controller.initializeWithProduct(widget.product!);
    } else {
      controller.clearControllers();
    }
  }

  @override
  void dispose() {
    Get.delete<AddProductScreenController>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    final sizer = AppSizer(context);
    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        controller.dropdownController.closeDropdown();
        controller.subCategoryDropdownController.closeDropdown();
      },
      child: Scaffold(
        appBar: SimpleAppbar(
          title:
              widget.product == null ? L10n.tr.addProduct : L10n.tr.editProduct,
          leadingIcon: SvgPicture.asset(AppSvg.backIcon),
        ),
        body: Form(
          key: formKey,
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: sizer.w(16),
              vertical: sizer.h(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomTextField(
                  controller: controller.productNameController,
                  borderRadius: sizer.w(11),
                  hintText: L10n.tr.enterProductName,
                  labalFontWeight: FontWeight.w500,
                  labalText: L10n.tr.productName,
                  validator:
                      (value) => Validator.nullValidator(
                        value,
                        message: L10n.tr.pleaseEnterProductName,
                      ),
                ),
                SizedBox(height: sizer.w(11)),

                CustomTextField(
                  controller: controller.descriptionController,
                  hintText: L10n.tr.enterDescription,
                  isNotesField: true,
                  labalFontWeight: FontWeight.w500,
                  labalText: L10n.tr.description,
                  maxLines: 4,
                  borderRadius: sizer.w(11),
                  validator:
                      (value) => Validator.nullValidator(
                        value,
                        message: L10n.tr.pleaseEnterAValidDescription,
                      ),
                ),
                SizedBox(height: sizer.w(11)),
                CustomExpandedDropdown(
                  title: L10n.tr.category,
                  controller: controller.dropdownController,
                  buttonWidth: sizer.w(387),
                  buttonHeight: sizer.h(56),
                  listOfItems: controller.categoryOptions,
                  validator:
                      (value) => Validator.nullValidator(
                        value,
                        message: L10n.tr.pleaseSelectACategory,
                      ),
                ),
                Obx(() {
                  if (controller.isSubCategoryLoading.value) {
                    return Padding(
                      padding: EdgeInsets.only(top: sizer.w(15)),
                      child: AppShimerEffect.buildDefaultShimmer(
                        height: sizer.h(56),
                        width: double.infinity,
                        borderRadius: BorderRadius.circular(sizer.w(11)),
                      ),
                    );
                  }
                  if (controller.subCategoryOptions.isNotEmpty ||
                      controller
                          .subCategoryDropdownController
                          .valueSelected
                          .isNotEmpty) {
                    return Padding(
                      padding: EdgeInsets.only(top: sizer.w(15)),
                      child: CustomExpandedDropdown(
                        title: L10n.tr.subcategory,
                        hintText: L10n.tr.selectAnOption,
                        controller: controller.subCategoryDropdownController,
                        buttonWidth: sizer.w(387),
                        buttonHeight: sizer.h(56),
                        listOfItems: controller.subCategoryOptions,
                        validator:
                            (value) => Validator.nullValidator(
                              value,
                              message: L10n.tr.pleaseSelectASubCategory,
                            ),
                        isMoreLoading:
                            controller.isMoreSubCategoryLoading.value,
                        onLoadMore: () {
                          controller.fetchSubCategories(isInitial: false);
                        },
                      ),
                    );
                  }
                  return const SizedBox.shrink();
                }),

                SizedBox(height: sizer.w(11)),
                CustomTextField(
                  controller: controller.priceController,
                  hintText: L10n.tr.enterProductPrice,
                  labalFontWeight: FontWeight.w500,
                  labalText: L10n.tr.price,
                  borderRadius: sizer.w(11),
                  keyboardType: TextInputType.number,
                  validator: Validator.validatePrice,
                ),
                SizedBox(height: sizer.w(11)),
                MyMontserratText(
                  text: L10n.tr.productImages,
                  color: AppColor.shelterBlack,
                  fontSize: sizer.w(20),
                  fontWeight: FontWeight.w600,
                ),
                SizedBox(height: sizer.w(11)),
                MultiImagePickerFormField(
                  images: controller.images,
                  onPickImage: controller.pickImage,
                  onRemoveImage: controller.removeImage,
                  validator: (images) {
                    if (images == null || images.isEmpty) {
                      return L10n.tr.vtrUploadOneImage;
                    }
                    return null;
                  },
                ),
                SizedBox(height: sizer.h(20)),
                if (widget.product != null)
                  Obx(
                    () => Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        MyMontserratText(
                          text: L10n.tr.inStock,
                          fontSize: sizer.w(16),
                          color: AppColor.black,
                          fontWeight: FontWeight.w600,
                        ),
                        Switch(
                          value: controller.isAvailable.value,
                          activeThumbColor: AppColor.greenText,
                          onChanged: (value) {
                            controller.isAvailable.value = value;
                          },
                        ),
                      ],
                    ),
                  ),
                SizedBox(height: sizer.h(34)),

                Obx(
                  () => ReusableButton2(
                    onTap: () {
                      if (formKey.currentState!.validate()) {
                        if (widget.product == null) {
                          controller.addProduct(context);
                        } else {
                          if (!controller.hasChanges()) {
                            context.pop();
                            // AppSnackBar.showSnackbar(
                            //   context: context,
                            //   title: "No changes detected",
                            //   message:
                            //       "Please update at least one field before submitting.",
                            // );
                            return;
                          }

                          controller.updateProduct(
                            context,
                            widget.product!.id ?? "",
                          );
                        }
                      }
                    },
                    isLoading: controller.isAdding.value,
                    text:
                        widget.product == null ? L10n.tr.save : L10n.tr.update,
                    buttonColor: AppColor.greenText,
                    textColor: AppColor.white,
                  ),
                ),

                SizedBox(height: sizer.h(11)),
                widget.product == null
                    ? const SizedBox.shrink()
                    : ReusableButton2(
                      onTap: () {
                        CustomAlertPopup.showCustomAlertPopup(
                          context: context,
                          title: L10n.tr.deleteProduct,
                          description: L10n.tr.deleteProductDescription,
                          isLoading: controller.isDeleting,
                          onTap: () {
                            controller.deleteProduct(context, widget.product!);
                          },
                          onTapText: L10n.tr.yesDelete,
                          cancelText: L10n.tr.noKeepIt,
                        );
                      },
                      text: L10n.tr.delete,
                      buttonColor: AppColor.redIcon.withValues(alpha: 0.025),
                      textColor: AppColor.redIcon,
                      borderColor: AppColor.redIcon.withValues(alpha: .5),
                    ),
                SizedBox(height: sizer.h(50)),
              ],
            ).animate().fade(delay: 100.ms).moveX(begin: 10, end: 0),
          ),
        ),
      ),
    );
  }
}
