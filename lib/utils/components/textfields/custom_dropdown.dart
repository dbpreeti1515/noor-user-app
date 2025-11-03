import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';

class CustomExpandedDropdown extends StatefulWidget {
  final ExpandedDropdownController controller;
  final String hintText;
  final String? title;
  final double buttonWidth;
  final double buttonHeight;
  final List<String> listOfItems;
  final FormFieldValidator<String>? validator;

  const CustomExpandedDropdown({
    super.key,
    required this.controller,
    required this.buttonWidth,
    required this.buttonHeight,
    this.hintText = "Select an option",
    required this.listOfItems,
    this.title,
    this.validator,
  });

  @override
  State<CustomExpandedDropdown> createState() => _CustomExpandedDropdownState();
}

class _CustomExpandedDropdownState extends State<CustomExpandedDropdown> {
  @override
  Widget build(BuildContext context) {
    var mq = MediaQuery.of(context).size;
    return FormField<String>(
      validator: widget.validator,
      builder: (FormFieldState<String> field) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            widget.title != null
                ? MyMontserratText(
                  text: widget.title.toString(),
                  fontWeight: FontWeight.w600,
                  color: AppColor.black,
                  fontSize: mq.width * 0.040,
                )
                : SizedBox.shrink(),
            SizedBox(height: mq.width * .025),
            GestureDetector(
              onTap: widget.controller.toggleDropdown,
              child: Obx(
                () => Container(
                  width: widget.buttonWidth,
                  padding: EdgeInsets.symmetric(
                    vertical: mq.width * .035,
                    horizontal: mq.width * .05,
                  ),
                  decoration: BoxDecoration(
                    color: AppColor.white,
                    borderRadius: BorderRadius.circular(mq.width * .04),
                    border: Border.all(
                      color: AppColor.textfieldColor,
                      width: 1.4,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      MyMontserratText(
                        text:
                            widget.controller.valueSelected.value.isEmpty
                                ? widget.hintText
                                : widget.controller.valueSelected.value,
                        color: AppColor.sheltenGrey,
                        fontSize: mq.width * .04,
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
              ),
            ),
            if (field.hasError)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(
                  field.errorText ?? '',
                  style: TextStyle(color: Colors.red, fontSize: 12),
                ),
              ),
            Obx(
              () => AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                curve: Curves.easeInOut,
                height: widget.controller.isOpen.value ? mq.height * .19 : 0,
                child:
                    widget.controller.isOpen.value
                        ? Container(
                          decoration: BoxDecoration(
                            color: AppColor.white,
                            borderRadius: BorderRadius.only(
                              bottomLeft: Radius.circular(mq.width * .04),
                              bottomRight: Radius.circular(mq.width * .04),
                            ),
                            border: Border.all(color: AppColor.textfieldColor),
                          ),
                          child: Scrollbar(
                            child: ListView.builder(
                              itemCount: widget.listOfItems.length,
                              itemBuilder: (context, index) {
                                final option = widget.listOfItems[index];
                                return InkWell(
                                  onTap: () {
                                    widget.controller.selectOption(option);
                                    widget.controller.toggleDropdown();
                                    field.didChange(option);
                                  },
                                  child: Obx(() {
                                    widget.controller.isSelected(option);
                                    return Container(
                                      width: widget.buttonWidth,
                                      height: widget.buttonHeight,
                                      decoration: BoxDecoration(
                                        border: Border(
                                          top: BorderSide(
                                            color: AppColor.textfieldColor,
                                          ),
                                        ),
                                      ),
                                      alignment: Alignment.centerLeft,
                                      padding: EdgeInsets.symmetric(
                                        vertical: mq.width * .01,
                                        horizontal: mq.height * .015,
                                      ),
                                      child: MyMontserratText(
                                        text: option,
                                        color: AppColor.sheltenGrey,
                                        fontSize: mq.width * .04,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    );
                                  }),
                                );
                              },
                            ),
                          ),
                        )
                        : const SizedBox.shrink(),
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
