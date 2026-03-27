import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/components/textfields/custom_text_field.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

class CustomAlertPopup {
  static void showCustomAlertPopup({
    required BuildContext context,
    IconData? icon,
    String? title,
    String? description,
    String? onTapText,
    VoidCallback? onTap,
    bool isSingle = false,
    String? cancelText,
    RxBool? isLoading,
    Color? titleColor,
    bool? barrierDismissible,
    TextEditingController? controller,
    String? hintText,
    EdgeInsets? insetPadding,
    VoidCallback? cancelTap,
    String? Function(String?)? validator,
  }) {
    final sizer = AppSizer(context);
    final RxnString errorText = RxnString();

    showDialog(
      context: context,
      barrierDismissible: barrierDismissible ?? true,
      builder: (_) {
        return Dialog(
              insetPadding: insetPadding,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(sizer.w(16)),
              ),
              child: Container(
                padding: EdgeInsets.all(sizer.w(24)),
                decoration: BoxDecoration(
                  color: AppColor.white,
                  borderRadius: BorderRadius.circular(sizer.w(16)),
                ),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Icon
                      icon != null
                          ? Container(
                            padding: EdgeInsets.all(sizer.w(16)),
                            decoration: BoxDecoration(
                              color: AppColor.redIcon.withAlpha(
                                (0.1 * 255).round(),
                              ),
                              borderRadius: BorderRadius.circular(sizer.w(50)),
                            ),
                            child: Icon(
                              icon,
                              size: sizer.w(32),
                              color: AppColor.redIcon,
                            ),
                          )
                          : SizedBox.shrink(),

                      icon != null
                          ? SizedBox(height: sizer.h(16))
                          : SizedBox.shrink(),

                      // Title
                      MyMontserratText(
                        text: title ?? L10n.tr.alert,
                        fontWeight: FontWeight.w700,
                        color: titleColor ?? AppColor.black,
                        fontSize: sizer.w(20),
                      ),

                      SizedBox(height: sizer.h(8)),

                      // Description
                      MyMontserratText(
                        text: description ?? "",
                        fontWeight: FontWeight.w400,
                        color: AppColor.textGreyColor,
                        fontSize: sizer.w(14),
                        textAlign: TextAlign.center,
                        maxLines: 5,
                      ),
                      controller != null
                          ? SizedBox(height: sizer.h(9))
                          : SizedBox.shrink(),
                      controller != null
                          ? Obx(
                            () => Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                CustomTextField(
                                  controller: controller,
                                  hintText:
                                      hintText ?? L10n.tr.additionalComment,
                                  isNotesField: true,
                                  labalFontWeight: FontWeight.w500,
                                  maxLines: 4,
                                  onChange: (_) {
                                    if (errorText.value != null) {
                                      errorText.value = null;
                                    }
                                  },
                                ),
                                if (errorText.value != null)
                                  Padding(
                                    padding: EdgeInsets.only(
                                      top: sizer.h(4),
                                      left: sizer.w(4),
                                    ),
                                    child: MyMontserratText(
                                      text: errorText.value!,
                                      color: AppColor.redIcon,
                                      fontSize: sizer.w(12),
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                              ],
                            ),
                          )
                          : SizedBox.shrink(),

                      SizedBox(height: sizer.h(24)),

                      // Buttons
                      Row(
                        children: [
                          if (!isSingle) ...[
                            Expanded(
                              child: ReusableButton2(
                                text: cancelText ?? L10n.tr.cancel,
                                buttonColor: AppColor.white,
                                textColor: AppColor.greenText,
                                fontSize: sizer.w(14),
                                fontWeight: FontWeight.w600,
                                borderRadius: sizer.w(8),
                                borderColor: AppColor.greenText,
                                height: sizer.h(44),
                                onTap: cancelTap ?? () => context.pop(),
                              ),
                            ),
                            SizedBox(width: sizer.w(12)),
                          ],
                          Expanded(
                            child:
                                isLoading != null
                                    ? Obx(
                                      () => ReusableButton2(
                                        text: onTapText ?? L10n.tr.yes,
                                        buttonColor: AppColor.primaryColor2,
                                        textColor: AppColor.white,
                                        fontSize: sizer.w(14),
                                        fontWeight: FontWeight.w600,
                                        borderRadius: sizer.w(8),
                                        height: sizer.h(44),
                                        isLoading: isLoading.value,
                                        onTap:
                                            isLoading.value
                                                ? null
                                                : () {
                                                  if (validator != null) {
                                                    final error = validator(
                                                      controller?.text,
                                                    );
                                                    if (error != null) {
                                                      errorText.value = error;
                                                      return;
                                                    }
                                                  }
                                                  onTap?.call();
                                                },
                                      ),
                                    )
                                    : ReusableButton2(
                                      text: onTapText ?? L10n.tr.yes,
                                      buttonColor: AppColor.primaryColor2,
                                      textColor: AppColor.white,
                                      fontSize: sizer.w(14),
                                      fontWeight: FontWeight.w600,
                                      borderRadius: sizer.w(8),
                                      height: sizer.h(44),
                                      onTap: () {
                                        if (validator != null) {
                                          final error = validator(
                                            controller?.text,
                                          );
                                          if (error != null) {
                                            errorText.value = error;
                                            return;
                                          }
                                        }
                                        onTap?.call();
                                      },
                                    ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            )
            .animate()
            .scale(duration: 400.ms, curve: Curves.easeOutBack)
            .fadeIn(duration: 400.ms);
      },
    );
  }
}
