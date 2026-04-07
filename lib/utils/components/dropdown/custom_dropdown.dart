import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

class CustomExpandedDropdown extends StatefulWidget {
  final ExpandedDropdownController controller;
  final String? hintText;
  final String? title;
  final double buttonWidth;
  final double buttonHeight;
  final List<String> listOfItems;
  final FormFieldValidator<String>? validator;
  final double? maxHeight;
  final VoidCallback? onLoadMore;
  final bool isMoreLoading;

  const CustomExpandedDropdown({
    super.key,
    required this.controller,
    required this.buttonWidth,
    required this.buttonHeight,
    this.hintText,
    required this.listOfItems,
    this.title,
    this.validator,
    this.maxHeight,
    this.onLoadMore,
    this.isMoreLoading = false,
  });

  @override
  State<CustomExpandedDropdown> createState() => _CustomExpandedDropdownState();
}

class _CustomExpandedDropdownState extends State<CustomExpandedDropdown> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      if (_scrollController.position.pixels >=
              _scrollController.position.maxScrollExtent - 50 &&
          widget.onLoadMore != null &&
          !widget.isMoreLoading) {
        widget.onLoadMore!();
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    return FormField<String>(
      initialValue:
          widget.controller.valueSelected.value.isEmpty
              ? null
              : widget.controller.valueSelected.value,
      validator: widget.validator,
      builder: (FormFieldState<String> field) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            widget.title != null
                ? MyMontserratText(
                  text: widget.title.toString(),
                  fontWeight: FontWeight.w500,
                  color: AppColor.black,
                  fontSize: sizer.w(16),
                )
                : SizedBox.shrink(),
            SizedBox(height: sizer.w(11)),
            InkWell(
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
              onTap: widget.controller.toggleDropdown,
              child: Obx(
                () => AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  curve: Curves.easeInOut,
                  decoration: BoxDecoration(
                    color: AppColor.white,
                    borderRadius: BorderRadius.circular(sizer.w(10)),
                    border: Border.all(
                      color:
                          field.hasError
                              ? AppColor.redIcon
                              : AppColor.textfieldColor,
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                          vertical: sizer.w(13),
                          horizontal: sizer.w(15),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            MyMontserratText(
                              text:
                                  widget.controller.valueSelected.value.isEmpty
                                      ? widget.hintText ??
                                          L10n.tr.selectAnOption
                                      : widget.controller.valueSelected.value,
                              color: AppColor.sheltenGrey,
                              fontSize: sizer.w(14),
                              fontWeight: FontWeight.w500,
                            ),
                            Icon(
                              widget.controller.isOpen.value
                                  ? Icons.keyboard_arrow_up_rounded
                                  : Icons.keyboard_arrow_down_rounded,
                              color: Colors.black54,
                            ),
                          ],
                        ),
                      ),

                      if (widget.controller.isOpen.value)
                        ConstrainedBox(
                          constraints: BoxConstraints(
                            maxHeight: widget.maxHeight ?? sizer.h(165),
                          ),
                          child:
                              widget.controller.isOpen.value
                                  ? Scrollbar(
                                    controller: _scrollController,
                                    thumbVisibility: true,
                                    child: ListView.builder(
                                      controller: _scrollController,
                                      shrinkWrap: true,
                                      padding: EdgeInsets.zero,
                                      itemCount:
                                          widget.listOfItems.length +
                                          (widget.isMoreLoading ? 1 : 0),
                                      itemBuilder: (context, index) {
                                        if (index ==
                                            widget.listOfItems.length) {
                                          return Container(
                                            height: widget.buttonHeight,
                                            alignment: Alignment.center,
                                            child: const SizedBox(
                                              height: 20,
                                              width: 20,
                                              child: CircularProgressIndicator(
                                                strokeWidth: 2,
                                                color: AppColor.greenText,
                                              ),
                                            ),
                                          );
                                        }
                                        final option =
                                            widget.listOfItems[index];
                                        return InkWell(
                                          onTap: () {
                                            widget.controller.selectOption(
                                              option,
                                            );
                                            widget.controller.toggleDropdown();
                                            field.didChange(option);
                                          },
                                          child: Obx(() {
                                            widget.controller.isSelected(
                                              option,
                                            );
                                            return Container(
                                              width: widget.buttonWidth,
                                              height: widget.buttonHeight,
                                              decoration: BoxDecoration(
                                                border: Border(
                                                  top: BorderSide(
                                                    color:
                                                        AppColor.textfieldColor,
                                                  ),
                                                ),
                                              ),
                                              alignment: Alignment.centerLeft,
                                              padding: EdgeInsets.symmetric(
                                                vertical: sizer.w(2),
                                                horizontal: sizer.h(14),
                                              ),
                                              child: MyMontserratText(
                                                text: option,
                                                color: AppColor.shelterBlack,
                                                fontSize: sizer.w(14),
                                                fontWeight: FontWeight.w500,
                                              ),
                                            );
                                          }),
                                        );
                                      },
                                    ),
                                  )
                                  : const SizedBox.shrink(),
                        ),
                    ],
                  ),
                ),
              ),
            ),

            if (field.hasError)
              Padding(
                padding: EdgeInsets.only(top: sizer.w(2), left: sizer.w(20)),
                child: Text(
                  field.errorText ?? '',
                  style: TextStyle(color: AppColor.redAlert, fontSize: 12),
                ),
              ),
          ],
        );
      },
    );
  }
}

class ExpandedDropdownController extends GetxController {
  var isOpen = false.obs;

  void toggleDropdown() {
    isOpen.value = !isOpen.value;
  }

  void closeDropdown() {
    isOpen.value = false;
  }

  RxMap<String, bool> buttonStates = <String, bool>{}.obs;

  var valueSelected = "".obs;

  void selectOption(String option) {
    buttonStates.updateAll((key, value) => false);

    buttonStates[option] = true;

    valueSelected.value = option;
  }

  bool isSelected(String option) {
    return buttonStates[option] ?? false;
  }
}



