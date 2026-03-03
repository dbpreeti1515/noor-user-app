import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

class AppBottomSheet {
  static void showCustomBottomSheet(
    BuildContext context, {
    Function()? submitTap,
    String? title,
    String? message,
    bool isButtons = true,
    String? imageUrl,
    VoidCallback? onAutoDismissed,
    String? yesText,
    String? noText,
    Color? titleColor,
    Color? messageColor,
  }) {
    final sizer = AppSizer(context);

    showModalBottomSheet(
      context: context,
      useRootNavigator: true, // ✅ VERY IMPORTANT
      isDismissible: true,
      enableDrag: true,
      backgroundColor: AppColor.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(sizer.w(30))),
      ),
      builder: (sheetContext) {
        return PopScope(
          canPop: false,
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(
                vertical: sizer.w(20),
                horizontal: sizer.w(25),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Align(
                    alignment: Alignment.topRight,
                    child: GestureDetector(
                      onTap: () {
                        if (Navigator.of(sheetContext).canPop()) {
                          Navigator.of(sheetContext).pop();
                        }
                      },
                      child: Icon(
                        CupertinoIcons.xmark_circle,
                        color: AppColor.black,
                        size: sizer.w(30),
                      ),
                    ),
                  ),

                  if (imageUrl != null)
                    SvgPicture.asset(
                      imageUrl,
                      width: sizer.w(52),
                      height: sizer.h(52),
                    ),

                  if (title != null)
                    MyMontserratText(
                      text: title,
                      fontSize: sizer.w(20),
                      fontWeight: FontWeight.w600,
                      color: titleColor ?? AppColor.textColor,
                      textAlign: TextAlign.center,
                    ),

                  if (message != null)
                    MyMontserratText(
                      text: message,
                      fontSize: sizer.w(16),
                      textAlign: TextAlign.center,
                      fontWeight: FontWeight.w400,
                      color: messageColor ?? AppColor.textColor,
                    ),

                  if (isButtons)
                    Row(
                      children: [
                        Expanded(
                          child: ReusableButton(
                            text: yesText ?? L10n.tr.cancel,
                            onTap: () {
                              if (Navigator.of(sheetContext).canPop()) {
                                Navigator.of(sheetContext).pop();
                              }
                            },
                            backgroundColor: AppColor.white,
                            borderSide: BorderSide(
                              color: AppColor.greenText,
                              width: 1,
                            ),
                            textColor: AppColor.greenText,
                            borderRadius: sizer.w(8),
                            width: sizer.w(175),
                            height: sizer.h(48),
                          ),
                        ),
                        SizedBox(width: sizer.w(12)),
                        Expanded(
                          child: ReusableButton(
                            text: noText ?? L10n.tr.submit,
                            backgroundColor: AppColor.white,
                            textColor: AppColor.white,
                            borderRadius: sizer.w(8),
                            width: sizer.w(175),
                            height: sizer.h(48),
                            onTap: submitTap,
                          ),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
