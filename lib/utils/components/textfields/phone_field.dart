import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl_phone_number_input/intl_phone_number_input.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';
import 'package:seer_app/utils/constants/app_colors.dart';
import 'package:seer_app/utils/constants/app_sizer.dart';
import 'package:seer_app/utils/constants/app_svg.dart';

class PhoneInputField extends StatefulWidget {
  final TextEditingController controller;
  final String? hintText;
  final bool readOnly;
  final Widget? suffixIcon;
  final bool isCountrySelectionEnabled;
  final TextInputType keyboardType;
  final Function(String fullNumber)? onChanged;
  final PhoneNumber? initialValue;
  final String? Function(String?)? validator;

  const PhoneInputField({
    super.key,
    required this.controller,
    this.hintText,
    this.readOnly = false,
    this.isCountrySelectionEnabled = true,
    this.suffixIcon,
    this.keyboardType = TextInputType.phone,
    this.onChanged,
    this.initialValue,
    this.validator,
  });

  @override
  State<PhoneInputField> createState() => _PhoneInputFieldState();
}

class _PhoneInputFieldState extends State<PhoneInputField> {
  PhoneNumber? _parsedInitialValue;
  bool _isParsing = false;

  @override
  void initState() {
    super.initState();
    _handleInitialValue();
  }

  @override
  void didUpdateWidget(covariant PhoneInputField oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialValue?.phoneNumber !=
        oldWidget.initialValue?.phoneNumber) {
      _handleInitialValue();
    }
  }

  Future<void> _handleInitialValue() async {
    final phoneNumber = widget.initialValue?.phoneNumber;

    // If we have a full number starting with '+', try to parse it to get region info
    if (phoneNumber != null &&
        phoneNumber.startsWith('+') &&
        (widget.initialValue?.isoCode == null ||
            widget.initialValue?.isoCode == 'SA')) {
      setState(() {
        _isParsing = true;
      });
      try {
        _parsedInitialValue = await PhoneNumber.getRegionInfoFromPhoneNumber(
          phoneNumber,
        );
      } catch (e) {
        log("Error parsing phone number: $e");
        _parsedInitialValue = widget.initialValue;
      } finally {
        if (mounted) {
          setState(() {
            _isParsing = false;
          });
        }
      }
    } else {
      _parsedInitialValue = widget.initialValue;
    }
  }

  @override
  Widget build(BuildContext context) {
    final sizer = AppSizer(context);

    if (_isParsing) {
      return Center(
        child: SizedBox(
          height: sizer.h(50),
          width: sizer.h(50),
          child: const CircularProgressIndicator(strokeWidth: 2),
        ),
      );
    }

    return AbsorbPointer(
      absorbing: widget.readOnly,
      child: InternationalPhoneNumberInput(
        onInputChanged: (PhoneNumber number) {
          final fullNumber = number.phoneNumber ?? "";

          // ✅ PRINT / SEND FULL NUMBER
          log("Full Number: $fullNumber");

          widget.onChanged?.call(fullNumber);
        },
        validator: widget.validator,
        textFieldController: widget.controller,
        keyboardType:
            widget.readOnly ? TextInputType.none : widget.keyboardType,
        cursorColor: AppColor.greenText,
        // Matching your Montserrat style
        textStyle: GoogleFonts.montserrat(
          fontSize: sizer.w(14),
          fontWeight: FontWeight.w600,
          color: AppColor.black,
        ),

        selectorTextStyle: GoogleFonts.montserrat(
          fontSize: sizer.w(14),
          fontWeight: FontWeight.w600,
          color: AppColor.black,
        ),

        selectorConfig: SelectorConfig(
          selectorType: PhoneInputSelectorType.BOTTOM_SHEET,
          showFlags: true,
          trailingSpace: false,
          useBottomSheetSafeArea: true,
          useEmoji: false,
          setSelectorButtonAsPrefixIcon: true,
          leadingPadding: sizer.w(16),
        ),

        searchBoxDecoration: InputDecoration(
          isDense: true,
          filled: true,
          fillColor: AppColor.white,
          prefixIcon: Padding(
            padding: EdgeInsets.all(sizer.w(13)),
            child: SvgPicture.asset(AppSvg.searchIcon),
          ),
          hintText: L10n.tr.search,
          hintStyle: GoogleFonts.montserrat(
            fontWeight: FontWeight.w500,
            fontSize: sizer.w(16),
            color: AppColor.sheltenGrey,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(sizer.w(8)),
            borderSide: BorderSide(color: AppColor.textfieldColor, width: 1.4),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(sizer.w(8)),
            borderSide: BorderSide(color: AppColor.textfieldColor, width: 1.4),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(sizer.w(8)),
            borderSide: BorderSide(color: AppColor.textfieldColor, width: 1.4),
          ),
        ),

        inputDecoration: InputDecoration(
          filled: true,
          fillColor: AppColor.white,
          suffixIcon:
              widget.suffixIcon != null
                  ? Padding(
                    padding: EdgeInsetsDirectional.only(
                      top: sizer.h(16),
                      bottom: sizer.h(16),
                      end: sizer.w(10),
                    ),
                    child: widget.suffixIcon,
                  )
                  : null,
          hintText: widget.hintText ?? L10n.tr.enterYourPhoneNumber,
          hintStyle: GoogleFonts.montserrat(
            fontWeight: FontWeight.w500,
            fontSize: sizer.w(14),
            color: AppColor.textGreyColor,
          ),
          contentPadding: EdgeInsets.symmetric(
            vertical: sizer.h(20),
            horizontal: sizer.w(16),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(sizer.w(8)),
            borderSide: BorderSide(color: AppColor.textfieldColor, width: 1.4),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(sizer.w(8)),
            borderSide: BorderSide(color: AppColor.textfieldColor, width: 1.4),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(sizer.w(8)),
            borderSide: const BorderSide(color: Colors.red),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(sizer.w(8)),
            borderSide: const BorderSide(color: Colors.red),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(sizer.w(8)),
            borderSide: BorderSide(color: AppColor.textfieldColor, width: 1.4),
          ),
        ),

        initialValue:
            (_parsedInitialValue != null &&
                    _parsedInitialValue!.isoCode != null)
                ? _parsedInitialValue
                : PhoneNumber(
                  phoneNumber: _parsedInitialValue?.phoneNumber,
                  isoCode: _parsedInitialValue?.isoCode ?? 'SA',
                ),
      ),
    );
  }
}
