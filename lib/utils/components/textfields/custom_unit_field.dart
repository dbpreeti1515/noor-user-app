import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:seer_app/utils/components/text/app_text.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';

class CustomUnitTextField extends StatelessWidget {
  final TextEditingController? controller;
  final String hintText;
  final String unit;
  final String? labalText;
  final TextInputType? keyboardType;
  final String? Function(String?)? validator;

  const CustomUnitTextField({
    super.key,
    this.controller,
    required this.hintText,
    required this.unit,
    this.labalText,
    this.keyboardType,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    return FormField<String>(
      validator: validator,
      initialValue: controller?.text,
      builder: (FormFieldState<String> field) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (labalText != null) ...[
              MyMontserratText(
                text: labalText!,
                fontSize: sizer.w(14),
                fontWeight: FontWeight.w600,
                color: AppColor.shelterBlack,
              ),
              SizedBox(height: sizer.h(8)),
            ],
            Container(
              height: sizer.h(56),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(sizer.w(12)),
                border: Border.all(
                  color:
                      field.hasError
                          ? AppColor.redIcon
                          : AppColor.textfieldColor,
                  width: 1.2,
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: controller,
                      keyboardType: keyboardType,
                      onChanged: (value) {
                        field.didChange(value);
                      },
                      cursorColor: AppColor.greenText,
                      style: GoogleFonts.montserrat(
                        fontSize: sizer.w(14),
                        fontWeight: FontWeight.w500,
                      ),
                      decoration: InputDecoration(
                        hintText: hintText,
                        hintStyle: GoogleFonts.montserrat(
                          color: AppColor.textGreyColor,
                          fontSize: sizer.w(14),
                          fontWeight: FontWeight.w500,
                        ),
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: sizer.w(16),
                        ),
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        errorStyle: const TextStyle(height: 0, fontSize: 0),
                      ),
                    ),
                  ),
                  Container(
                    width: sizer.w(40),
                    height: double.infinity,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color:
                          field.hasError
                              ? AppColor.redIcon
                              : AppColor.greenText,
                      borderRadius: BorderRadius.only(
                        topRight: Radius.circular(sizer.w(12)),
                        bottomRight: Radius.circular(sizer.w(12)),
                      ),
                    ),
                    child: MyMontserratText(
                      text: unit,
                      color: Colors.white,
                      fontSize: sizer.w(14),
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            if (field.hasError)
              Padding(
                padding: EdgeInsets.only(top: sizer.w(4), left: sizer.w(14)),
                child: Text(
                  field.errorText ?? '',
                  style: TextStyle(
                    color: AppColor.redAlert,
                    fontSize: sizer.w(12),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}


