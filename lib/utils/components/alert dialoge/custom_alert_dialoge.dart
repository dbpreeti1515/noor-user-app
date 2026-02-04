import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/components/buttons/text_button.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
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
  }) {
    final sizer = AppSizer(context);

    showDialog(
      context: context,
      barrierDismissible: true,
      builder: (_) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(sizer.w(16)),
          ),
          child: Container(
            padding: EdgeInsets.all(sizer.w(24)),
            decoration: BoxDecoration(
              color: AppColor.white,
              borderRadius: BorderRadius.circular(sizer.w(16)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Icon
                Container(
                  padding: EdgeInsets.all(sizer.w(16)),
                  decoration: BoxDecoration(
                    color: AppColor.redIcon.withAlpha((0.1 * 255).round()),
                    borderRadius: BorderRadius.circular(sizer.w(50)),
                  ),
                  child: Icon(
                    icon ?? Icons.logout,
                    size: sizer.w(32),
                    color: AppColor.redIcon,
                  ),
                ),

                SizedBox(height: sizer.h(16)),

                // Title
                MyMontserratText(
                  text: title ?? "Alert",
                  fontWeight: FontWeight.w700,
                  color: AppColor.black,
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

                SizedBox(height: sizer.h(24)),

                // Buttons
                Row(
                  children: [
                    isSingle
                        ? SizedBox.shrink()
                        : Expanded(
                          child: ReusableButton2(
                            text: L10n.tr.cancel,
                            buttonColor: AppColor.textGreyColor.withAlpha(
                              (0.1 * 255).round(),
                            ),
                            textColor: AppColor.textGreyColor,
                            fontSize: sizer.w(14),
                            fontWeight: FontWeight.w600,
                            borderRadius: sizer.w(8),
                            borderColor: AppColor.textGreyColor.withAlpha(
                              (0.3 * 255).round(),
                            ),
                            height: sizer.h(44),
                            onTap: () => context.pop(),
                          ),
                        ),
                    SizedBox(width: sizer.w(12)),
                    Expanded(
                      child: ReusableButton2(
                        text: onTapText ?? L10n.tr.yes,
                        buttonColor: AppColor.primaryColor2,
                        textColor: AppColor.white,
                        fontSize: sizer.w(14),
                        fontWeight: FontWeight.w600,
                        borderRadius: sizer.w(8),
                        height: sizer.h(44),
                        onTap: onTap,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}








// //this is an logout code commented 
// class CustomAlertPopup {
//   static void showCustomAlertPopup({
//     required BuildContext context,
//     IconData? icon,
//     String? title,
//     String? description,
//     String? onTapText,
//     VoidCallback? onTap,
//     bool isSingle = false,
//     RxBool? isLoading,
//   }) {
//     final sizer = AppSizer(context);

//     showDialog(
//       context: context,
//       barrierDismissible: true,
//       builder: (_) {
//         return Dialog(
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(sizer.w(16)),
//           ),
//           child: Container(
//             padding: EdgeInsets.all(sizer.w(24)),
//             decoration: BoxDecoration(
//               color: AppColor.white,
//               borderRadius: BorderRadius.circular(sizer.w(16)),
//             ),
//             child: Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 // Icon
//                 Container(
//                   padding: EdgeInsets.all(sizer.w(16)),
//                   decoration: BoxDecoration(
//                     color: AppColor.redIcon.withAlpha((0.1 * 255).round()),
//                     borderRadius: BorderRadius.circular(sizer.w(50)),
//                   ),
//                   child: Icon(
//                     icon ?? Icons.logout,
//                     size: sizer.w(32),
//                     color: AppColor.redIcon,
//                   ),
//                 ),

//                 SizedBox(height: sizer.h(16)),

//                 // Title
//                 MyMontserratText(
//                   text: title ?? "Alert",
//                   fontWeight: FontWeight.w700,
//                   color: AppColor.black,
//                   fontSize: sizer.w(20),
//                 ),

//                 SizedBox(height: sizer.h(8)),

//                 // Description
//                 MyMontserratText(
//                   text: description ?? "",
//                   fontWeight: FontWeight.w400,
//                   color: AppColor.textGreyColor,
//                   fontSize: sizer.w(14),
//                   textAlign: TextAlign.center,
//                   maxLines: 5,
//                 ),

//                 SizedBox(height: sizer.h(24)),

//                 // Buttons
//                 Row(
//                   children: [
//                     isSingle
//                         ? SizedBox.shrink()
//                         : Expanded(
//                           child: ReusableButton2(
//                             text: L10n.tr.cancel,
//                             buttonColor: AppColor.textGreyColor.withAlpha(
//                               (0.1 * 255).round(),
//                             ),
//                             textColor: AppColor.textGreyColor,
//                             fontSize: sizer.w(14),
//                             fontWeight: FontWeight.w600,
//                             borderRadius: sizer.w(8),
//                             borderColor: AppColor.textGreyColor.withAlpha(
//                               (0.3 * 255).round(),
//                             ),
//                             height: sizer.h(44),
//                             onTap: () => context.pop(),
//                           ),
//                         ),
//                     SizedBox(width: sizer.w(12)),
//                     Expanded(
//                       child: Obx(
//                         () => ReusableButton2(
//                           isLoading: isLoading?.value ?? false,
//                           text: onTapText ?? L10n.tr.yes,
//                           buttonColor: AppColor.primaryColor2,
//                           textColor: AppColor.white,
//                           fontSize: sizer.w(14),
//                           fontWeight: FontWeight.w600,
//                           borderRadius: sizer.w(8),
//                           height: sizer.h(44),
//                           onTap: onTap,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
// }

