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
      useRootNavigator: true, // âœ… VERY IMPORTANT
      isDismissible: true,
      enableDrag: true,
      backgroundColor: AppColor.white,
      sheetAnimationStyle: AnimationStyle(
        duration: Duration(milliseconds: 500),
        reverseDuration: Duration(milliseconds: 500),
      ),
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

  static Future<void> showImageSourceBottomSheet(
    BuildContext context, {
    required VoidCallback? cameraTap,
    required VoidCallback? galleryTap,
  }) {
    final sizer = AppSizer(context);

    return showModalBottomSheet(
      context: context,
      backgroundColor: AppColor.white,
      sheetAnimationStyle: AnimationStyle(
        duration: Duration(milliseconds: 500),
        reverseDuration: Duration(milliseconds: 500),
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(sizer.w(20))),
      ),

      builder: (context) {
        return Padding(
          padding: EdgeInsets.all(sizer.w(20)),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MyMontserratText(
                text: L10n.tr.chooseAnOption,
                color: AppColor.greenText,
                fontSize: sizer.w(16),
                fontWeight: FontWeight.w600,
              ),
              SizedBox(height: sizer.h(20)),
              SafeArea(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    /// Camera
                    InkWell(
                      onTap: () {
                        Navigator.pop(context);
                        cameraTap?.call();
                      },
                      borderRadius: BorderRadius.circular(sizer.w(10)),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            padding: EdgeInsets.all(sizer.w(15)),
                            decoration: BoxDecoration(
                              color: AppColor.greenText.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(sizer.w(10)),
                            ),
                            child: Icon(
                              Icons.camera_alt,
                              size: sizer.w(28),
                              color: AppColor.greenText,
                            ),
                          ),
                          SizedBox(height: sizer.h(8)),
                          MyMontserratText(
                            text: L10n.tr.camera,
                            color: AppColor.greenText,
                            fontSize: sizer.w(16),
                            fontWeight: FontWeight.w600,
                          ),
                        ],
                      ),
                    ),

                    /// Gallery
                    InkWell(
                      onTap: () {
                        Navigator.pop(context);
                        galleryTap?.call();
                      },
                      borderRadius: BorderRadius.circular(sizer.w(10)),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            padding: EdgeInsets.all(sizer.w(15)),
                            decoration: BoxDecoration(
                              color: AppColor.greenText.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(sizer.w(10)),
                            ),
                            child: Icon(
                              Icons.photo_library,
                              size: sizer.w(28),
                              color: AppColor.greenText,
                            ),
                          ),
                          SizedBox(height: sizer.h(8)),
                          MyMontserratText(
                            text: L10n.tr.gallery,
                            color: AppColor.greenText,
                            fontSize: sizer.w(16),
                            fontWeight: FontWeight.w600,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}





