import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:phone_form_field/phone_form_field.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

class PhoneInputField extends StatelessWidget {
  final PhoneController controller;
  final String? hintText;
  final String? Function(PhoneNumber?)? validator;
  final bool readOnly;
  final Widget? suffixIcon;
  final bool isCountrySelectionEnabled;
  final TextInputType keyboardType;

  const PhoneInputField({
    super.key,
    required this.controller,
    this.hintText,
    this.validator,
    this.readOnly = false,
    this.isCountrySelectionEnabled = true,
    this.suffixIcon,
    this.keyboardType = TextInputType.phone,
  });

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);
    return PhoneFormField(
      cursorColor: AppColor.greenText,
      controller: controller,
      readOnly: readOnly,
      keyboardType: keyboardType,
      validator:
          validator ??
          PhoneValidator.compose([
            PhoneValidator.required(
              context,
              errorText: L10n.tr.vtrInvalidContact,
            ),
            PhoneValidator.validMobile(
              context,
              errorText: L10n.tr.vtrInvalidContact,
            ),
          ]),
      isCountrySelectionEnabled: isCountrySelectionEnabled,
      countrySelectorNavigator: CountrySelectorNavigator.draggableBottomSheet(
        backgroundColor: AppColor.white,

        titleStyle: GoogleFonts.montserrat(
          fontSize: sizer.w(14),
          fontWeight: FontWeight.w600,
          color: AppColor.black,
        ),
        subtitleStyle: GoogleFonts.montserrat(
          fontSize: sizer.w(14),
          fontWeight: FontWeight.w600,
          color: AppColor.grey,
        ),
        searchBoxTextStyle: GoogleFonts.montserrat(
          fontSize: sizer.w(16),
          fontWeight: FontWeight.w600,
          color: AppColor.black,
        ),
        searchBoxDecoration: InputDecoration(
          alignLabelWithHint: true,
          isDense: true,
          filled: true,
          fillColor: AppColor.white,
          prefixIcon: Padding(
            padding: EdgeInsets.all(sizer.w(13)),
            child: SvgPicture.asset(AppSvg.searchIcon),
          ),
          hintText: L10n.tr.search,
          hintStyle: TextStyle(
            fontFamily: GoogleFonts.montserrat().fontFamily,
            fontWeight: FontWeight.w500,
            fontSize: sizer.w(20),
            color: AppColor.sheltenGrey,
          ),
          labelStyle: GoogleFonts.montserrat(
            fontSize: sizer.w(14),
            fontWeight: FontWeight.w600,
            color: AppColor.black,
          ),

          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: AppColor.textfieldColor, width: 1.4),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: AppColor.textfieldColor, width: 1.4),
          ),
        ),
      ),
      countryButtonStyle: CountryButtonStyle(
        flagSize: sizer.w(22),
        padding: EdgeInsets.only(left: sizer.w(20)),
      ),
      style: GoogleFonts.montserrat(
        fontSize: sizer.w(14),
        fontWeight: FontWeight.w600,
        color: AppColor.black,
      ),
      decoration: InputDecoration(
        filled: true,
        fillColor: AppColor.white,
        suffixIcon:
            suffixIcon != null
                ? Padding(
                  padding: EdgeInsets.only(
                    top: sizer.h(16),
                    bottom: sizer.h(16),
                    right: sizer.w(10),
                  ),
                  child: suffixIcon,
                )
                : null,
        hintText: hintText ?? L10n.tr.enterYourPhoneNumber,
        hintStyle: GoogleFonts.montserrat(
          fontWeight: FontWeight.w500,
          fontSize: sizer.w(14),
          color: AppColor.sheltenGrey,
        ),
        contentPadding: EdgeInsets.symmetric(
          vertical: sizer.h(20),
          horizontal: sizer.w(16),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: AppColor.textfieldColor, width: 1.4),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: AppColor.textfieldColor, width: 1.4),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.red),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.red),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: AppColor.textfieldColor, width: 1.4),
        ),
      ),
    );
  }
}



