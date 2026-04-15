import 'package:intl/intl.dart';
import 'package:seer_app/core/l10n/l10n_service.dart';

class Validator {
  // VALIDATE EMAIL
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return L10n.tr.errInvalidEmail;
    }
    final regex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return !regex.hasMatch(value) ? L10n.tr.errInvalidEmail : null;
  }

  // VALIDATE PASSWORD
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return L10n.tr.validationenterpassword;
    } else if (value.length < 8) {
      return L10n.tr.vtrPasswordTooShort;
    } else if (!RegExp(r'(?=.*[A-Z])').hasMatch(value)) {
      return L10n.tr.vtrPasswordUppercase;
    } else if (!RegExp(r'(?=.*[a-z])').hasMatch(value)) {
      return L10n.tr.vtrPasswordLowercase;
    } else if (!RegExp(r'(?=.*[0-9])').hasMatch(value)) {
      return L10n.tr.vtrPasswordNumber;
    } else if (!RegExp(
      r'(?=.*[~`!@#$%^&*()\-_+={}\[\]|\\:;"\<>,./?])',
    ).hasMatch(value)) {
      return L10n.tr.vtrPasswordSpecial;
    }
    return null;
  }

  // VALIDATE NEW PASSWORD (FOR CHANGE PASSWORD)
  static String? validateNewPassword({
    required String? value,
    required String currentPassword,
  }) {
    final res = validatePassword(value);
    if (res != null) return res;
    if (value == currentPassword) {
      return L10n.tr.errPasswordSameAsOld;
    }
    return null;
  }

  // VALIDATE BID AMOUNT
  static String? validateBidAmount(String? value) {
    if (value == null || value.trim().isEmpty) {
      return L10n.tr.vtrBidAmountRequired;
    }
    final amount = double.tryParse(value);
    if (amount == null) {
      return L10n.tr.vtrInvalidAmount;
    }
    if (amount <= 0) {
      return L10n.tr.mustBeGreaterThan0;
    }
    return null;
  }

  static String? validateFullName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return L10n.tr.validationenterfullname;
    }

    final name = value.trim();

    if (name.length < 3) {
      return L10n.tr.nameMustBeAtLeast3CharactersLong;
    }

    if (name.length > 40) {
      return L10n.tr.nameMustBeLessThan40Characters;
    }

    final nameRegex = RegExp(r'^[A-Za-z]+(?: [A-Za-z]+)*$');

    if (!nameRegex.hasMatch(name)) {
      return L10n.tr.notAllowSpecialCharacters;
    }

    return null;
  }

  // VALIDATE CONTACT NUMBER
  static String? validateContactNo(String? value) {
    if (value == null ||
        value.isEmpty ||
        value.length < 10 ||
        value.length > 20) {
      return L10n.tr.vtrInvalidContact;
    }
    return null;
  }

  // VALIDATE CONFIRM PASSWORD
  static String? validateConfirmPassword({
    required String? value,
    required String valController,
  }) {
    if (value == null || value.isEmpty) {
      return L10n.tr.vtrConfirmPasswordRequired;
    }
    if (value != valController) {
      return L10n.tr.vtrPasswordsDoNotMatch;
    }
    return null;
  }

  // VALIDATE OTP
  static String? validateOtp(String? value) {
    if (value == null || value.trim().isEmpty) {
      return L10n.tr.vtrEnterOtp;
    } else if (value.length != 4) {
      return L10n.tr.vtrOtpLength;
    } else if (!RegExp(r'^\d{4}$').hasMatch(value)) {
      return L10n.tr.vtrOtpInvalid;
    }
    return null;
  }

  // VALIDATE NULL VALUE
  static String? nullValidator(String? value, {String? message}) {
    if (value == null || value.trim().isEmpty) {
      return message ?? L10n.tr.vtrFieldRequired;
    }
    return null;
  }

  static String? weightValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return L10n.tr.weightIsRequired;
    }

    final weight = double.tryParse(value);

    if (weight == null) {
      return L10n.tr.enterValidWeight;
    }

    if (weight < 0.5) {
      return L10n.tr.minimumWeightIs05ton;
    }

    if (weight > 50000) {
      return L10n.tr.maximumWeightIs50000ton;
    }

    return null;
  }

  /// ðŸ”¹ DIMENSION VALIDATION (1 â€“ 1000 cm)
  static String? dimensionValidator(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return "$fieldName ${L10n.tr.vtrFieldRequired}";
    }

    final dimension = double.tryParse(value);

    if (dimension == null) {
      return "${L10n.tr.enterValid} $fieldName";
    }

    if (dimension <= 0) {
      return "$fieldName ${L10n.tr.mustBeGreaterThan0}";
    }

    if (dimension > 1000) {
      return "$fieldName ${L10n.tr.cannotExceed1000m}";
    }

    return null;
  }

  static String? descriptionValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return L10n.tr.descriptionIsRequired;
    }

    final trimmed = value.trim();

    // âŒ Too short
    if (trimmed.length < 5) {
      return L10n.tr.descriptionMustBeAtLeast5Characters;
    }

    // âŒ Too long
    if (trimmed.length > 250) {
      return L10n.tr.maximum250CharactersAllowed;
    }

    // âŒ Only numbers
    if (RegExp(r'^[0-9]+$').hasMatch(trimmed)) {
      return L10n.tr.descriptionCannotBeOnlyNumbers;
    }

    // âŒ Only special characters
    if (RegExp(r'^[^a-zA-Z0-9]+$').hasMatch(trimmed)) {
      return L10n.tr.enterAValidDescription;
    }

    return null;
  }

  static String? helpSupport(String? value) {
    if (value == null || value.trim().isEmpty) {
      return L10n.tr.vtrMsgRequired;
    }

    if (value.trim().length < 10) {
      return L10n.tr.vtrMin10Characters;
    }

    return null;
  }

  static String? validateShopName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return L10n.tr.vtrEnterShopName;
    }

    final name = value.trim();

    final regex = RegExp(r"^[A-Za-z][A-Za-z0-9 .&'-]{2,49}$");

    if (!regex.hasMatch(name)) {
      return L10n.tr.vtrInvalidShopName;
    }

    return null;
  }

  // VALIDATE DATE (For Date of Birth, etc.)
  static String? validateDateOfBirth(String? value) {
    if (value == null || value.trim().isEmpty) {
      return L10n.tr.vtrDateRequired;
    }

    DateTime dob;

    try {
      // 👇 Match your DateInputController format
      final DateFormat formatter = DateFormat('dd-MM-yyyy');
      dob = formatter.parseStrict(value.trim());
    } catch (e) {
      return L10n.tr.vtrInvalidDate;
    }

    final today = DateTime.now();

    int age = today.year - dob.year;

    if (today.month < dob.month ||
        (today.month == dob.month && today.day < dob.day)) {
      age--;
    }

    if (age < 18) {
      return L10n.tr.vtrMustBe18;
    }

    return null;
  }

  // VALIDATE BUSINESS TYPE (Dropdown)
  static String? validateBusinessType(Object? value) {
    if (value == null) {
      return L10n.tr.vtrBusinessTypeRequired;
    }
    return null;
  }

  // VALIDATE VAT NUMBER

  static String? validateVatNumber(String? value) {
    if (value == null || value.trim().isEmpty) {
      return L10n.tr.vtrEnterVatNumber;
    }

    final vat = value.trim();
    final RegExp vatRegex = RegExp(r'^[a-zA-Z0-9]{15}$');

    if (!vatRegex.hasMatch(vat)) {
      return L10n.tr.vtrInvalidVatNumber;
    }

    return null;
  }
  // static String? validateVatNumber(String? value) {
  //   if (value == null || value.trim().isEmpty) {
  //     return L10n.tr.vtrEnterVatNumber;
  //   }
  //   // VAT number usually numeric and fixed length (e.g. 15 for Saudi)
  //   if (!RegExp(r'^\d{15}$').hasMatch(value.trim())) {
  //     return L10n.tr.vtrInvalidVatNumber;
  //   }
  //   return null;
  // }

  // VALIDATE CITY
  static String? validateCity(String? value) {
    if (value == null || value.trim().isEmpty) {
      return L10n.tr.vtrCityRequired;
    }

    final city = value.trim().replaceAll(RegExp(r'\s+'), ' ');

    // Minimum length check
    if (city.length < 2) {
      return L10n.tr.vtrInvalidCity;
    }

    // Allow letters, spaces, hyphen, apostrophe (for international names)
    final RegExp cityRegex = RegExp(r"^[a-zA-Z\u00C0-\u024F\s'-]+$");

    if (!cityRegex.hasMatch(city)) {
      return L10n.tr.vtrInvalidCity;
    }

    return null;
  }

  // VALIDATE STREET
  static String? validateStreet(String? value) {
    if (value == null || value.trim().isEmpty) {
      return L10n.tr.vtrStreetRequired;
    }

    final street = value.trim().replaceAll(RegExp(r'\s+'), ' ');

    // Minimum length check
    if (street.length < 3) {
      return L10n.tr.vtrInvalidStreet; // e.g. "Invalid street name"
    }

    // Allow letters, numbers, spaces, and common address symbols
    final RegExp streetRegex = RegExp(r"^[a-zA-Z0-9\u00C0-\u024F\s,.\-/#']+$");

    if (!streetRegex.hasMatch(street)) {
      return L10n.tr.vtrInvalidStreet;
    }

    return null;
  }

  // VALIDATE POST CODE
  static String? validatePostCode(String? value) {
    if (value == null || value.trim().isEmpty) {
      return L10n.tr.vtrPostCodeRequired;
    }
    return null;
  }

  // VALIDATE NATIONAL ID
  static String? validateNationalId(String? value) {
    if (value == null || value.trim().isEmpty) {
      return L10n.tr.vtrEnterNationalId;
    }
    // National ID validation (assuming numeric)
    if (!RegExp(r'^\d+$').hasMatch(value.trim())) {
      return L10n.tr.vtrInvalidNationalId;
    }
    return null;
  }

  // VALIDATE TAX ID
  static String? validateTaxId(String? value) {
    if (value == null || value.trim().isEmpty) {
      return L10n.tr.vtrEnterTaxId;
    }
    return null;
  }

  // VALIDATE IMAGES LIST
  static String? validateImages(List<dynamic> images) {
    if (images.isEmpty) {
      return L10n.tr.vtrUploadOneImage;
    }
    return null;
  }

  // VALIDATE TERMS CHECKBOX
  static String? validateTerms(bool value) {
    if (!value) {
      return L10n.tr.vtrAgreeToTerms;
    }
    return null;
  }

  // VALIDATE DATE
  static String? validatePickupDate(String? value) {
    if (value == null || value.trim().isEmpty) {
      return L10n.tr.pleaseEnterPickupDate;
    }
    return null;
  }

  // VALIDATE TIME
  static String? validatePickupTime(String? value) {
    if (value == null || value.trim().isEmpty) {
      return L10n.tr.pleaseEnterPickupTime;
    }
    return null;
  }

  // VALIDATE CARD EXPIRY MONTH
  static String? validateExpiryMonth(String? value) {
    if (value == null || value.trim().isEmpty) {
      return L10n.tr.pleaseEnterExpiryMonth;
    }
    final month = int.tryParse(value);
    if (month == null || month < 1 || month > 12) {
      return L10n.tr.invalidMonth;
    }
    return null;
  }

  // VALIDATE CARD EXPIRY YEAR
  static String? validateExpiryYear(String? value) {
    if (value == null || value.trim().isEmpty) {
      return L10n.tr.pleaseEnterExpiryYear;
    }
    final year = int.tryParse(value);
    if (year == null) {
      return L10n.tr.invalidYear;
    }

    final currentYear = DateTime.now().year % 100; // Get last two digits
    if (year < currentYear) {
      return L10n.tr.cardHasExpired;
    }
    return null;
  }

  static String? validatePrice(String? value) {
    if (value == null || value.trim().isEmpty) {
      return L10n.tr.priceIsRequired;
    }

    final price = value.trim();

    // Allow numbers with optional decimal (max 2 digits after decimal)
    final RegExp priceRegex = RegExp(r'^\d+(\.\d{1,2})?$');

    if (!priceRegex.hasMatch(price)) {
      return L10n.tr.enterAValidPrice;
    }

    if (double.tryParse(price) == null || double.parse(price) <= 0) {
      return L10n.tr.priceMustBeGreaterThan0;
    }

    return null;
  }
}
