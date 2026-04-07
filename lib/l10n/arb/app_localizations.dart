import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_ur.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'arb/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('ur'),
  ];

  /// No description provided for @validationfieldempty.
  ///
  /// In en, this message translates to:
  /// **'Field cannot be empty'**
  String get validationfieldempty;

  /// No description provided for @validationenterotp.
  ///
  /// In en, this message translates to:
  /// **'Please enter OTP'**
  String get validationenterotp;

  /// No description provided for @validationenterfullname.
  ///
  /// In en, this message translates to:
  /// **'Please enter full name'**
  String get validationenterfullname;

  /// No description provided for @validationcreateNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Create new password'**
  String get validationcreateNewPassword;

  /// No description provided for @vtrEnterPassword.
  ///
  /// In en, this message translates to:
  /// **'Please enter your password'**
  String get vtrEnterPassword;

  /// No description provided for @validationpassworduppercase.
  ///
  /// In en, this message translates to:
  /// **'Password must contain at least one uppercase letter'**
  String get validationpassworduppercase;

  /// No description provided for @validationpasswordspecialchar.
  ///
  /// In en, this message translates to:
  /// **'Password must contain at least one special character'**
  String get validationpasswordspecialchar;

  /// No description provided for @addImage.
  ///
  /// In en, this message translates to:
  /// **'Add Image'**
  String get addImage;

  /// No description provided for @enterContactNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter Contact Number'**
  String get enterContactNumber;

  /// No description provided for @validationotponlynumbers.
  ///
  /// In en, this message translates to:
  /// **'OTP must contain only numbers'**
  String get validationotponlynumbers;

  /// No description provided for @vtrValidContactNo.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid contact number'**
  String get vtrValidContactNo;

  /// No description provided for @validationotplength.
  ///
  /// In en, this message translates to:
  /// **'OTP must be 4 digits'**
  String get validationotplength;

  /// No description provided for @validationpasswordlowercase.
  ///
  /// In en, this message translates to:
  /// **'Password must contain at least one lowercase letter'**
  String get validationpasswordlowercase;

  /// No description provided for @vtrPasswordLength.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters'**
  String get vtrPasswordLength;

  /// No description provided for @vtrValidFullName.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid full name'**
  String get vtrValidFullName;

  /// No description provided for @validationenteremail.
  ///
  /// In en, this message translates to:
  /// **'Please enter email'**
  String get validationenteremail;

  /// No description provided for @validationenterpassword.
  ///
  /// In en, this message translates to:
  /// **'Please enter password'**
  String get validationenterpassword;

  /// No description provided for @vtrConfirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get vtrConfirmPassword;

  /// No description provided for @validationpasswordnumber.
  ///
  /// In en, this message translates to:
  /// **'Password must contain at least one number'**
  String get validationpasswordnumber;

  /// No description provided for @validationpasswordsnotmatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get validationpasswordsnotmatch;

  /// No description provided for @contactNumber.
  ///
  /// In en, this message translates to:
  /// **'Contact Number'**
  String get contactNumber;

  /// No description provided for @vtrPasswordSpecialChar.
  ///
  /// In en, this message translates to:
  /// **'Password must contain a special character'**
  String get vtrPasswordSpecialChar;

  /// No description provided for @validationpasswordlength.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters'**
  String get validationpasswordlength;

  /// No description provided for @validationvalidemail.
  ///
  /// In en, this message translates to:
  /// **'Please enter valid email'**
  String get validationvalidemail;

  /// No description provided for @validationfullnameinvalid.
  ///
  /// In en, this message translates to:
  /// **'Please enter valid full name'**
  String get validationfullnameinvalid;

  /// No description provided for @noDataFound.
  ///
  /// In en, this message translates to:
  /// **'No data found'**
  String get noDataFound;

  /// No description provided for @vtrValidEmailAddress.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email address'**
  String get vtrValidEmailAddress;

  /// No description provided for @vtrEnterEmailAddress.
  ///
  /// In en, this message translates to:
  /// **'Please enter email address'**
  String get vtrEnterEmailAddress;

  /// No description provided for @vtrOtpNumbers.
  ///
  /// In en, this message translates to:
  /// **'Enter OTP digits'**
  String get vtrOtpNumbers;

  /// No description provided for @validationentercontactno.
  ///
  /// In en, this message translates to:
  /// **'Please enter contact number'**
  String get validationentercontactno;

  /// No description provided for @validationconfirmpassword.
  ///
  /// In en, this message translates to:
  /// **'Please confirm password'**
  String get validationconfirmpassword;

  /// No description provided for @productDetail.
  ///
  /// In en, this message translates to:
  /// **'Product Detail'**
  String get productDetail;

  /// No description provided for @mealBreakfast.
  ///
  /// In en, this message translates to:
  /// **'Breakfast'**
  String get mealBreakfast;

  /// No description provided for @sd_bidAmount.
  ///
  /// In en, this message translates to:
  /// **'Bid Amount'**
  String get sd_bidAmount;

  /// No description provided for @sd_alert.
  ///
  /// In en, this message translates to:
  /// **'Alert'**
  String get sd_alert;

  /// No description provided for @sd_iAlreadyHaveAnAccount.
  ///
  /// In en, this message translates to:
  /// **'I already have an account?'**
  String get sd_iAlreadyHaveAnAccount;

  /// No description provided for @sd_completed.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get sd_completed;

  /// No description provided for @sd_noTripFound.
  ///
  /// In en, this message translates to:
  /// **'No Trip Found'**
  String get sd_noTripFound;

  /// No description provided for @getOTP.
  ///
  /// In en, this message translates to:
  /// **'Get OTP'**
  String get getOTP;

  /// No description provided for @logisticPartnerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Our logistics service provides end-to-end solutions for all your shipping needs'**
  String get logisticPartnerSubtitle;

  /// No description provided for @feedbackQuestion4.
  ///
  /// In en, this message translates to:
  /// **'Q4: How easy was it to navigate the app?'**
  String get feedbackQuestion4;

  /// No description provided for @dr_tripCompletedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Trip Completed Successfully!'**
  String get dr_tripCompletedSuccess;

  /// No description provided for @enterBusinessPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter Business Phone Number'**
  String get enterBusinessPhoneNumber;

  /// No description provided for @available.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get available;

  /// No description provided for @sd_errFailedToLoadData.
  ///
  /// In en, this message translates to:
  /// **'Failed to load data.'**
  String get sd_errFailedToLoadData;

  /// No description provided for @thereAreNoProductsInThisSubcategoryYet.
  ///
  /// In en, this message translates to:
  /// **'There are no products in this subcategory yet.'**
  String get thereAreNoProductsInThisSubcategoryYet;

  /// No description provided for @sd_placeBid.
  ///
  /// In en, this message translates to:
  /// **'Place Bid'**
  String get sd_placeBid;

  /// No description provided for @dr_failedToRequestLocationPermission.
  ///
  /// In en, this message translates to:
  /// **'Failed to request location permission.'**
  String get dr_failedToRequestLocationPermission;

  /// No description provided for @enterVatRegistrationNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter your 15-digit VAT registration number'**
  String get enterVatRegistrationNumber;

  /// No description provided for @pleaseCheckYourInternetConnectionAndTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Please check your internet connection and try again'**
  String get pleaseCheckYourInternetConnectionAndTryAgain;

  /// No description provided for @onboardingHeading1_2.
  ///
  /// In en, this message translates to:
  /// **'Real-Time Tracking'**
  String get onboardingHeading1_2;

  /// No description provided for @errNoInternet.
  ///
  /// In en, this message translates to:
  /// **'No Internet Connection'**
  String get errNoInternet;

  /// No description provided for @l.
  ///
  /// In en, this message translates to:
  /// **'L'**
  String get l;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get loading;

  /// No description provided for @sd_phoneNumberCanNotBeChanged.
  ///
  /// In en, this message translates to:
  /// **'Phone number can not be changed'**
  String get sd_phoneNumberCanNotBeChanged;

  /// No description provided for @dr_verifyOtp.
  ///
  /// In en, this message translates to:
  /// **'Verify OTP'**
  String get dr_verifyOtp;

  /// No description provided for @sd_vtrVehicleTypeRequired.
  ///
  /// In en, this message translates to:
  /// **'Vehicle Type is required'**
  String get sd_vtrVehicleTypeRequired;

  /// No description provided for @dr_errWrongPassword.
  ///
  /// In en, this message translates to:
  /// **'Incorrect password.'**
  String get dr_errWrongPassword;

  /// No description provided for @sd_drivingLicenseNumber.
  ///
  /// In en, this message translates to:
  /// **'Driving License Number'**
  String get sd_drivingLicenseNumber;

  /// No description provided for @sd_errInvalidEmailFormat.
  ///
  /// In en, this message translates to:
  /// **'Invalid email format.'**
  String get sd_errInvalidEmailFormat;

  /// No description provided for @sd_fuelShortageOrRefuelingIssue.
  ///
  /// In en, this message translates to:
  /// **'Fuel Shortage or Refueling Issue'**
  String get sd_fuelShortageOrRefuelingIssue;

  /// No description provided for @vtrBusinessTypeRequired.
  ///
  /// In en, this message translates to:
  /// **'Please select business type'**
  String get vtrBusinessTypeRequired;

  /// No description provided for @sd_okay.
  ///
  /// In en, this message translates to:
  /// **'Okay'**
  String get sd_okay;

  /// No description provided for @confirmPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmPasswordHint;

  /// No description provided for @searchHintFocused.
  ///
  /// In en, this message translates to:
  /// **'Search products...'**
  String get searchHintFocused;

  /// No description provided for @dr_validationotponlynumbers.
  ///
  /// In en, this message translates to:
  /// **'OTP must contain only numbers'**
  String get dr_validationotponlynumbers;

  /// No description provided for @sd_cargoTamperingOrTheftAttempt.
  ///
  /// In en, this message translates to:
  /// **'Cargo Tampering or Theft Attempt'**
  String get sd_cargoTamperingOrTheftAttempt;

  /// No description provided for @dr_createNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Create new password'**
  String get dr_createNewPassword;

  /// No description provided for @dr_search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get dr_search;

  /// No description provided for @changepassdesc2.
  ///
  /// In en, this message translates to:
  /// **'Enter your new password'**
  String get changepassdesc2;

  /// No description provided for @errTooManyRequests.
  ///
  /// In en, this message translates to:
  /// **'Too many requests. Please try again later.'**
  String get errTooManyRequests;

  /// No description provided for @dr_validationpasswordsnotmatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get dr_validationpasswordsnotmatch;

  /// No description provided for @dr_password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get dr_password;

  /// No description provided for @minimumWeightIs05kg.
  ///
  /// In en, this message translates to:
  /// **'Minimum weight is 0.5 kg'**
  String get minimumWeightIs05kg;

  /// No description provided for @onboardingHeading2_1.
  ///
  /// In en, this message translates to:
  /// **'Book Your Delivery in Seconds'**
  String get onboardingHeading2_1;

  /// No description provided for @connectMillionsBuyers.
  ///
  /// In en, this message translates to:
  /// **'Connect with millions of potential buyers.'**
  String get connectMillionsBuyers;

  /// No description provided for @sd_dontHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get sd_dontHaveAccount;

  /// No description provided for @dr_confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get dr_confirmPassword;

  /// No description provided for @notification.
  ///
  /// In en, this message translates to:
  /// **'Notification'**
  String get notification;

  /// No description provided for @minWeightNote.
  ///
  /// In en, this message translates to:
  /// **'Note: Minimum weight is 0.50 kg'**
  String get minWeightNote;

  /// No description provided for @product.
  ///
  /// In en, this message translates to:
  /// **'Product'**
  String get product;

  /// No description provided for @dr_selectDeliveryAddress.
  ///
  /// In en, this message translates to:
  /// **'Select a Delivery Address'**
  String get dr_selectDeliveryAddress;

  /// No description provided for @writeUs.
  ///
  /// In en, this message translates to:
  /// **'Write Us:'**
  String get writeUs;

  /// No description provided for @finalizeAmount.
  ///
  /// In en, this message translates to:
  /// **'Finalize Amount'**
  String get finalizeAmount;

  /// No description provided for @sd_signup.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get sd_signup;

  /// No description provided for @dr_saveDetails.
  ///
  /// In en, this message translates to:
  /// **'Save Details'**
  String get dr_saveDetails;

  /// No description provided for @track.
  ///
  /// In en, this message translates to:
  /// **'Track'**
  String get track;

  /// No description provided for @enterAValidDescription.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid description'**
  String get enterAValidDescription;

  /// No description provided for @changepassdesc.
  ///
  /// In en, this message translates to:
  /// **'Enter your new password'**
  String get changepassdesc;

  /// No description provided for @sd_driverHealthIssueMedicalEmergency.
  ///
  /// In en, this message translates to:
  /// **'Driver Health Issue / Medical Emergency'**
  String get sd_driverHealthIssueMedicalEmergency;

  /// No description provided for @sd_createYourAccountDesc.
  ///
  /// In en, this message translates to:
  /// **'Start booking reliable deliveries in just a few taps.'**
  String get sd_createYourAccountDesc;

  /// No description provided for @sd_error.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get sd_error;

  /// No description provided for @deleteAccountDescription.
  ///
  /// In en, this message translates to:
  /// **'Deleting your account will permanently remove all your data and information. This action cannot be undone.'**
  String get deleteAccountDescription;

  /// No description provided for @sd_myDashboard.
  ///
  /// In en, this message translates to:
  /// **'My Dashboard'**
  String get sd_myDashboard;

  /// No description provided for @errInvalidEmail.
  ///
  /// In en, this message translates to:
  /// **'The email address provided is invalid. Please enter a valid email.'**
  String get errInvalidEmail;

  /// No description provided for @editProduct.
  ///
  /// In en, this message translates to:
  /// **'Edit Product'**
  String get editProduct;

  /// No description provided for @newpassword.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get newpassword;

  /// No description provided for @sd_say.
  ///
  /// In en, this message translates to:
  /// **'Say'**
  String get sd_say;

  /// No description provided for @sd_vtrPasswordUppercase.
  ///
  /// In en, this message translates to:
  /// **'Password must contain at least one uppercase letter'**
  String get sd_vtrPasswordUppercase;

  /// No description provided for @sd_inputLimitHint.
  ///
  /// In en, this message translates to:
  /// **'Input should accept up to 500 characters'**
  String get sd_inputLimitHint;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @sd_saveAddresses.
  ///
  /// In en, this message translates to:
  /// **'Save Addresses'**
  String get sd_saveAddresses;

  /// No description provided for @dr_language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get dr_language;

  /// No description provided for @sd_vehicleType.
  ///
  /// In en, this message translates to:
  /// **'Vehicle Type'**
  String get sd_vehicleType;

  /// No description provided for @errTimeout.
  ///
  /// In en, this message translates to:
  /// **'Request timed out. Please try again later.'**
  String get errTimeout;

  /// No description provided for @sd_errSignInFailed.
  ///
  /// In en, this message translates to:
  /// **'Sign in failed. Please try again.'**
  String get sd_errSignInFailed;

  /// No description provided for @termsAndConditionsNotFound.
  ///
  /// In en, this message translates to:
  /// **'Terms and conditions not found'**
  String get termsAndConditionsNotFound;

  /// No description provided for @dr_pending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get dr_pending;

  /// No description provided for @cancleTrip.
  ///
  /// In en, this message translates to:
  /// **'Cancel Trip'**
  String get cancleTrip;

  /// No description provided for @locationPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Location permission denied'**
  String get locationPermissionDenied;

  /// No description provided for @dr_noInternetConnection.
  ///
  /// In en, this message translates to:
  /// **'No Internet Connection'**
  String get dr_noInternetConnection;

  /// No description provided for @heightIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Height is required'**
  String get heightIsRequired;

  /// No description provided for @additionalComment.
  ///
  /// In en, this message translates to:
  /// **'Additional Comment'**
  String get additionalComment;

  /// No description provided for @alert.
  ///
  /// In en, this message translates to:
  /// **'Alert'**
  String get alert;

  /// No description provided for @noItemsIn.
  ///
  /// In en, this message translates to:
  /// **'No items in'**
  String get noItemsIn;

  /// No description provided for @dr_tripDetailNotFound.
  ///
  /// In en, this message translates to:
  /// **'Trip details not found'**
  String get dr_tripDetailNotFound;

  /// No description provided for @addProductDetails.
  ///
  /// In en, this message translates to:
  /// **'Add Product Details'**
  String get addProductDetails;

  /// No description provided for @sd_accountVerification.
  ///
  /// In en, this message translates to:
  /// **'Account Verification'**
  String get sd_accountVerification;

  /// No description provided for @errUserDisabled.
  ///
  /// In en, this message translates to:
  /// **'This user account has been disabled. Please contact support for assistance.'**
  String get errUserDisabled;

  /// No description provided for @dr_dontHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get dr_dontHaveAccount;

  /// No description provided for @resendCodeIn.
  ///
  /// In en, this message translates to:
  /// **'You can resend the code in '**
  String get resendCodeIn;

  /// No description provided for @weGotYouCovered.
  ///
  /// In en, this message translates to:
  /// **'We\\u0027ve got you covered. Enter your registered email to reset your password. We will send an OTP code to your email for the next steps.'**
  String get weGotYouCovered;

  /// No description provided for @sd_errTooManyRequests.
  ///
  /// In en, this message translates to:
  /// **'Too many requests. Please try again later.'**
  String get sd_errTooManyRequests;

  /// No description provided for @noCategoriesFound.
  ///
  /// In en, this message translates to:
  /// **'No Categories Found'**
  String get noCategoriesFound;

  /// No description provided for @sd_errWeakPassword.
  ///
  /// In en, this message translates to:
  /// **'The password is too weak.'**
  String get sd_errWeakPassword;

  /// No description provided for @noProductsAddedYet.
  ///
  /// In en, this message translates to:
  /// **'No Products Added Yet'**
  String get noProductsAddedYet;

  /// No description provided for @joinAsA.
  ///
  /// In en, this message translates to:
  /// **'Join As a'**
  String get joinAsA;

  /// No description provided for @sd_pullDownToRefresh.
  ///
  /// In en, this message translates to:
  /// **'Pull down to refresh'**
  String get sd_pullDownToRefresh;

  /// No description provided for @sd_chatNotificationDescription.
  ///
  /// In en, this message translates to:
  /// **'Receive notifications when a new message arrives.'**
  String get sd_chatNotificationDescription;

  /// No description provided for @sd_haveAnyQuery.
  ///
  /// In en, this message translates to:
  /// **'Have any query?'**
  String get sd_haveAnyQuery;

  /// No description provided for @dr_selectLanguage.
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get dr_selectLanguage;

  /// No description provided for @dr_validationenterotp.
  ///
  /// In en, this message translates to:
  /// **'Please enter OTP'**
  String get dr_validationenterotp;

  /// No description provided for @sd_writeUs.
  ///
  /// In en, this message translates to:
  /// **'Write Us :'**
  String get sd_writeUs;

  /// No description provided for @sd_welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome Back'**
  String get sd_welcomeBack;

  /// No description provided for @sd_accountVerificationDescription.
  ///
  /// In en, this message translates to:
  /// **'Your account is currently under verification by our team. YouÃ¢â‚¬â„¢ll receive a notification once the process is complete. Please check back later for updates.'**
  String get sd_accountVerificationDescription;

  /// No description provided for @setting.
  ///
  /// In en, this message translates to:
  /// **'Setting'**
  String get setting;

  /// No description provided for @productName.
  ///
  /// In en, this message translates to:
  /// **'Product Name'**
  String get productName;

  /// No description provided for @dr_pressAgainToExit.
  ///
  /// In en, this message translates to:
  /// **'Press again to exit'**
  String get dr_pressAgainToExit;

  /// No description provided for @inStock.
  ///
  /// In en, this message translates to:
  /// **'In Stock'**
  String get inStock;

  /// No description provided for @dr_hi.
  ///
  /// In en, this message translates to:
  /// **'Hi'**
  String get dr_hi;

  /// No description provided for @liquidProduct.
  ///
  /// In en, this message translates to:
  /// **'Liquid Product'**
  String get liquidProduct;

  /// No description provided for @sd_enterDrivingLicenseNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter driving license number'**
  String get sd_enterDrivingLicenseNumber;

  /// No description provided for @dr_senderName.
  ///
  /// In en, this message translates to:
  /// **'Sender Name'**
  String get dr_senderName;

  /// No description provided for @businessPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Business Phone Number'**
  String get businessPhoneNumber;

  /// No description provided for @startSellingToday.
  ///
  /// In en, this message translates to:
  /// **'Start Selling Today!'**
  String get startSellingToday;

  /// No description provided for @sd_otpSentToPhoneNotice.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit code sent to your phone number ending in *****1223'**
  String get sd_otpSentToPhoneNotice;

  /// No description provided for @vtrConfirmPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Please confirm your password'**
  String get vtrConfirmPasswordRequired;

  /// No description provided for @vtrInvalidFullName.
  ///
  /// In en, this message translates to:
  /// **'Full name must contain only letters and spaces (2-50 characters)'**
  String get vtrInvalidFullName;

  /// No description provided for @verifyViaAbsher.
  ///
  /// In en, this message translates to:
  /// **'Verify via Absher'**
  String get verifyViaAbsher;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @seeDetail.
  ///
  /// In en, this message translates to:
  /// **'See Detail'**
  String get seeDetail;

  /// No description provided for @errQuotaExceeded.
  ///
  /// In en, this message translates to:
  /// **'Quota exceeded. Please try again later.'**
  String get errQuotaExceeded;

  /// No description provided for @dr_currentPassword.
  ///
  /// In en, this message translates to:
  /// **'Current Password'**
  String get dr_currentPassword;

  /// No description provided for @sd_inDelivery.
  ///
  /// In en, this message translates to:
  /// **'In Delivery'**
  String get sd_inDelivery;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @pay.
  ///
  /// In en, this message translates to:
  /// **'Pay'**
  String get pay;

  /// No description provided for @sd_didntReceiveOtpResendOtp.
  ///
  /// In en, this message translates to:
  /// **'Didn\'t receive OTP? Resend OTP'**
  String get sd_didntReceiveOtpResendOtp;

  /// No description provided for @activeTripFound.
  ///
  /// In en, this message translates to:
  /// **'Active Trip Found'**
  String get activeTripFound;

  /// No description provided for @areYouSureLogout.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to logout?'**
  String get areYouSureLogout;

  /// No description provided for @dr_enable.
  ///
  /// In en, this message translates to:
  /// **'Enable'**
  String get dr_enable;

  /// No description provided for @sd_submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get sd_submit;

  /// No description provided for @explore.
  ///
  /// In en, this message translates to:
  /// **'Explore'**
  String get explore;

  /// No description provided for @chooseAnOption.
  ///
  /// In en, this message translates to:
  /// **'Choose an option'**
  String get chooseAnOption;

  /// No description provided for @dr_email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get dr_email;

  /// No description provided for @dr_orderType.
  ///
  /// In en, this message translates to:
  /// **'Order Type'**
  String get dr_orderType;

  /// No description provided for @addBidAmount.
  ///
  /// In en, this message translates to:
  /// **'Add Bid Amount'**
  String get addBidAmount;

  /// No description provided for @findTheBestDeals.
  ///
  /// In en, this message translates to:
  /// **'Find the best deals on home essentials'**
  String get findTheBestDeals;

  /// No description provided for @sd_vtrVehicleRegNumberRequired.
  ///
  /// In en, this message translates to:
  /// **'Vehicle Registration Number is required'**
  String get sd_vtrVehicleRegNumberRequired;

  /// No description provided for @registration.
  ///
  /// In en, this message translates to:
  /// **'Registration'**
  String get registration;

  /// No description provided for @bidAmount.
  ///
  /// In en, this message translates to:
  /// **'Bid Amount'**
  String get bidAmount;

  /// No description provided for @enableNotifications.
  ///
  /// In en, this message translates to:
  /// **'Enable Notifications'**
  String get enableNotifications;

  /// No description provided for @dr_errInvalidVerificationCode.
  ///
  /// In en, this message translates to:
  /// **'Invalid verification code.'**
  String get dr_errInvalidVerificationCode;

  /// No description provided for @bidPlacedOn.
  ///
  /// In en, this message translates to:
  /// **'Bid Placed On'**
  String get bidPlacedOn;

  /// No description provided for @myProfile.
  ///
  /// In en, this message translates to:
  /// **'My Profile'**
  String get myProfile;

  /// No description provided for @onboardingHeading1_1.
  ///
  /// In en, this message translates to:
  /// **'Reliable Booking'**
  String get onboardingHeading1_1;

  /// No description provided for @pullDownToRefresh.
  ///
  /// In en, this message translates to:
  /// **'Pull down to refresh'**
  String get pullDownToRefresh;

  /// No description provided for @sd_uploadVehiclePhoto.
  ///
  /// In en, this message translates to:
  /// **'Upload Vehicle Photo'**
  String get sd_uploadVehiclePhoto;

  /// No description provided for @dr_youAreCurrentlyOffline.
  ///
  /// In en, this message translates to:
  /// **'You are currently offline.'**
  String get dr_youAreCurrentlyOffline;

  /// No description provided for @price.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get price;

  /// No description provided for @sd_seeAll.
  ///
  /// In en, this message translates to:
  /// **'See All'**
  String get sd_seeAll;

  /// No description provided for @dr_onboardingDesc2.
  ///
  /// In en, this message translates to:
  /// **'Review available trips, bid your price, and manage multiple drop points with real-time navigation and status updates.'**
  String get dr_onboardingDesc2;

  /// No description provided for @dr_loading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get dr_loading;

  /// No description provided for @dr_errUnexpectedFormat.
  ///
  /// In en, this message translates to:
  /// **'An unexpected format error occurred. Please check your input.'**
  String get dr_errUnexpectedFormat;

  /// No description provided for @dr_inputAccept500.
  ///
  /// In en, this message translates to:
  /// **'Input should accept up to 500 characters'**
  String get dr_inputAccept500;

  /// No description provided for @errInvalidRequest.
  ///
  /// In en, this message translates to:
  /// **'Invalid Request'**
  String get errInvalidRequest;

  /// No description provided for @dr_changePassword.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get dr_changePassword;

  /// No description provided for @sd_tripCancelledByCustomer.
  ///
  /// In en, this message translates to:
  /// **'Trip Cancelled By Customer'**
  String get sd_tripCancelledByCustomer;

  /// No description provided for @sd_appName.
  ///
  /// In en, this message translates to:
  /// **'Seer Single Driver'**
  String get sd_appName;

  /// No description provided for @sd_enable.
  ///
  /// In en, this message translates to:
  /// **'Enable'**
  String get sd_enable;

  /// No description provided for @errWeakPassword.
  ///
  /// In en, this message translates to:
  /// **'The password is too weak. Please choose a stronger password.'**
  String get errWeakPassword;

  /// No description provided for @dr_signup.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get dr_signup;

  /// No description provided for @sd_tripDetails.
  ///
  /// In en, this message translates to:
  /// **'Trip Details'**
  String get sd_tripDetails;

  /// No description provided for @dr_no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get dr_no;

  /// No description provided for @addStop.
  ///
  /// In en, this message translates to:
  /// **'Add Stop'**
  String get addStop;

  /// No description provided for @dr_enableLocation.
  ///
  /// In en, this message translates to:
  /// **'Enable Location'**
  String get dr_enableLocation;

  /// No description provided for @sd_enterVehicleRegistrationNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter vehicle registration number'**
  String get sd_enterVehicleRegistrationNumber;

  /// No description provided for @vtrInvalidShopName.
  ///
  /// In en, this message translates to:
  /// **'Shop name must start with a letter and can include numbers and basic symbols'**
  String get vtrInvalidShopName;

  /// No description provided for @sd_receiverOtpNotice.
  ///
  /// In en, this message translates to:
  /// **'Enter 4 digit OTP sent to receiverÃ¢â‚¬â„¢s number'**
  String get sd_receiverOtpNotice;

  /// No description provided for @sd_next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get sd_next;

  /// No description provided for @sd_vtrOtpLength.
  ///
  /// In en, this message translates to:
  /// **'OTP must be 4 digits'**
  String get sd_vtrOtpLength;

  /// No description provided for @descriptionMustBeAtLeast5Characters.
  ///
  /// In en, this message translates to:
  /// **'Description must be at least 5 characters'**
  String get descriptionMustBeAtLeast5Characters;

  /// No description provided for @sd_onboardingHeading1_1.
  ///
  /// In en, this message translates to:
  /// **'Easy & Secure Registration'**
  String get sd_onboardingHeading1_1;

  /// No description provided for @sd_notificationsAreDisabledEnableNotificationPermissionToReceiveAlerts.
  ///
  /// In en, this message translates to:
  /// **'Notifications are disabled. Enable notification permission to receive alerts'**
  String
  get sd_notificationsAreDisabledEnableNotificationPermissionToReceiveAlerts;

  /// No description provided for @dr_somethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong.'**
  String get dr_somethingWentWrong;

  /// No description provided for @locationServicesAreDisabled.
  ///
  /// In en, this message translates to:
  /// **'Location services are disabled'**
  String get locationServicesAreDisabled;

  /// No description provided for @dr_dropOffTime.
  ///
  /// In en, this message translates to:
  /// **'Drop-Off Time'**
  String get dr_dropOffTime;

  /// No description provided for @sd_somethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong.'**
  String get sd_somethingWentWrong;

  /// No description provided for @dr_errCommunication.
  ///
  /// In en, this message translates to:
  /// **'Error During Communication'**
  String get dr_errCommunication;

  /// No description provided for @securePaymentProcessing.
  ///
  /// In en, this message translates to:
  /// **'Secure payment processing'**
  String get securePaymentProcessing;

  /// No description provided for @camera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get camera;

  /// No description provided for @sd_enableLocationPermissionFromSettings.
  ///
  /// In en, this message translates to:
  /// **'Please enable location permission from settings.'**
  String get sd_enableLocationPermissionFromSettings;

  /// No description provided for @dr_additionalComment.
  ///
  /// In en, this message translates to:
  /// **'Additional Comment'**
  String get dr_additionalComment;

  /// No description provided for @errCommunication.
  ///
  /// In en, this message translates to:
  /// **'Error During Communication'**
  String get errCommunication;

  /// No description provided for @sd_forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password?'**
  String get sd_forgotPassword;

  /// No description provided for @searchforproducts.
  ///
  /// In en, this message translates to:
  /// **'Search for products'**
  String get searchforproducts;

  /// No description provided for @dr_errUserDisabled.
  ///
  /// In en, this message translates to:
  /// **'This user has been disabled.'**
  String get dr_errUserDisabled;

  /// No description provided for @sd_privacyPolicyNotFound.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy Not Found'**
  String get sd_privacyPolicyNotFound;

  /// No description provided for @dr_enableLocationPermissionFromSettings.
  ///
  /// In en, this message translates to:
  /// **'Please enable location permission from settings.'**
  String get dr_enableLocationPermissionFromSettings;

  /// No description provided for @dr_privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get dr_privacyPolicy;

  /// No description provided for @sd_createNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Create New Password'**
  String get sd_createNewPassword;

  /// No description provided for @sd_language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get sd_language;

  /// No description provided for @dr_receiverOtpNotice.
  ///
  /// In en, this message translates to:
  /// **'Enter 4 digit OTP sent to receiverÃ¢â‚¬â„¢s number'**
  String get dr_receiverOtpNotice;

  /// No description provided for @onboardingHeading2_2.
  ///
  /// In en, this message translates to:
  /// **'Track Every Move, Live'**
  String get onboardingHeading2_2;

  /// No description provided for @enterProductName.
  ///
  /// In en, this message translates to:
  /// **'Enter Product Name'**
  String get enterProductName;

  /// No description provided for @reviewBooking.
  ///
  /// In en, this message translates to:
  /// **'Review Booking'**
  String get reviewBooking;

  /// No description provided for @logindescription.
  ///
  /// In en, this message translates to:
  /// **'Agree with terms \\u0026 conditions'**
  String get logindescription;

  /// No description provided for @availableBalance.
  ///
  /// In en, this message translates to:
  /// **'Available Balance'**
  String get availableBalance;

  /// No description provided for @sd_deliveryDetail.
  ///
  /// In en, this message translates to:
  /// **'Delivery Detail'**
  String get sd_deliveryDetail;

  /// No description provided for @dr_customer.
  ///
  /// In en, this message translates to:
  /// **'Customer'**
  String get dr_customer;

  /// No description provided for @addMoney.
  ///
  /// In en, this message translates to:
  /// **'Add Money'**
  String get addMoney;

  /// No description provided for @enterTaxIdentificationNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter Tax Identification Number'**
  String get enterTaxIdentificationNumber;

  /// No description provided for @sd_vtrFieldRequired.
  ///
  /// In en, this message translates to:
  /// **'Field is required'**
  String get sd_vtrFieldRequired;

  /// No description provided for @dr_otpVerificationDescription.
  ///
  /// In en, this message translates to:
  /// **'We\'ve sent a One-Time Password (OTP) to your phone number. Please enter the OTP to proceed with verifying your account.'**
  String get dr_otpVerificationDescription;

  /// No description provided for @sd_home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get sd_home;

  /// No description provided for @thereisnoprod.
  ///
  /// In en, this message translates to:
  /// **'There is no product'**
  String get thereisnoprod;

  /// No description provided for @dr_start.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get dr_start;

  /// No description provided for @enterUserFullName.
  ///
  /// In en, this message translates to:
  /// **'Enter user\\u0027s full name'**
  String get enterUserFullName;

  /// No description provided for @weightIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Weight is required'**
  String get weightIsRequired;

  /// No description provided for @dr_resendCodeIn.
  ///
  /// In en, this message translates to:
  /// **'You can resend the code in '**
  String get dr_resendCodeIn;

  /// No description provided for @sd_errQuotaExceeded.
  ///
  /// In en, this message translates to:
  /// **'Quota exceeded.'**
  String get sd_errQuotaExceeded;

  /// No description provided for @dr_startTrip.
  ///
  /// In en, this message translates to:
  /// **'Start Trip'**
  String get dr_startTrip;

  /// No description provided for @sd_vtrEnterPassword.
  ///
  /// In en, this message translates to:
  /// **'Please enter password'**
  String get sd_vtrEnterPassword;

  /// No description provided for @productDescriptionHint.
  ///
  /// In en, this message translates to:
  /// **'Product description'**
  String get productDescriptionHint;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @dr_errWeakPassword.
  ///
  /// In en, this message translates to:
  /// **'The password is too weak.'**
  String get dr_errWeakPassword;

  /// No description provided for @sd_you.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get sd_you;

  /// No description provided for @receiverNumber.
  ///
  /// In en, this message translates to:
  /// **'Receiver Number'**
  String get receiverNumber;

  /// No description provided for @sd_forgotOtpDescription.
  ///
  /// In en, this message translates to:
  /// **'Enter the 4-digit code sent to your registered contact number.'**
  String get sd_forgotOtpDescription;

  /// No description provided for @dr_returnToHome.
  ///
  /// In en, this message translates to:
  /// **'Return to Home'**
  String get dr_returnToHome;

  /// No description provided for @abshirAccountVerification.
  ///
  /// In en, this message translates to:
  /// **'Abshir Account Verification'**
  String get abshirAccountVerification;

  /// No description provided for @wallet.
  ///
  /// In en, this message translates to:
  /// **'Wallet'**
  String get wallet;

  /// No description provided for @noOrdersFoundDescription.
  ///
  /// In en, this message translates to:
  /// **'There are no orders available at the moment'**
  String get noOrdersFoundDescription;

  /// No description provided for @noVehicleFound.
  ///
  /// In en, this message translates to:
  /// **'No Vehicle Found'**
  String get noVehicleFound;

  /// No description provided for @sd_accidentOrCollision.
  ///
  /// In en, this message translates to:
  /// **'Accident or Collision'**
  String get sd_accidentOrCollision;

  /// No description provided for @nationalId.
  ///
  /// In en, this message translates to:
  /// **'National ID'**
  String get nationalId;

  /// No description provided for @sd_errPlatformUidExists.
  ///
  /// In en, this message translates to:
  /// **'User ID already exists.'**
  String get sd_errPlatformUidExists;

  /// No description provided for @noNotification.
  ///
  /// In en, this message translates to:
  /// **'No notification'**
  String get noNotification;

  /// No description provided for @sd_enterYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get sd_enterYourPassword;

  /// No description provided for @identityVerification.
  ///
  /// In en, this message translates to:
  /// **'Identity Verification'**
  String get identityVerification;

  /// No description provided for @sd_driver.
  ///
  /// In en, this message translates to:
  /// **'Driver'**
  String get sd_driver;

  /// No description provided for @dr_termsAndConditionNotFound.
  ///
  /// In en, this message translates to:
  /// **'Terms and Condition not found'**
  String get dr_termsAndConditionNotFound;

  /// No description provided for @receiverLocation.
  ///
  /// In en, this message translates to:
  /// **'Receiver Location'**
  String get receiverLocation;

  /// No description provided for @vtrEnterShopName.
  ///
  /// In en, this message translates to:
  /// **'Please enter shop name'**
  String get vtrEnterShopName;

  /// No description provided for @sd_errTimeout.
  ///
  /// In en, this message translates to:
  /// **'Request timeout.'**
  String get sd_errTimeout;

  /// No description provided for @w.
  ///
  /// In en, this message translates to:
  /// **'W'**
  String get w;

  /// No description provided for @vtrPasswordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters long'**
  String get vtrPasswordTooShort;

  /// No description provided for @dr_termsAndCondition.
  ///
  /// In en, this message translates to:
  /// **'Terms & Conditions'**
  String get dr_termsAndCondition;

  /// No description provided for @dr_q3AddedFeatures.
  ///
  /// In en, this message translates to:
  /// **'Q3: What features would you like to see added in future updates?'**
  String get dr_q3AddedFeatures;

  /// No description provided for @sd_gallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get sd_gallery;

  /// No description provided for @h.
  ///
  /// In en, this message translates to:
  /// **'H'**
  String get h;

  /// No description provided for @dr_enterYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get dr_enterYourPassword;

  /// No description provided for @commentIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Comment is required'**
  String get commentIsRequired;

  /// No description provided for @invalidTabIndex.
  ///
  /// In en, this message translates to:
  /// **'Invalid tab index'**
  String get invalidTabIndex;

  /// No description provided for @dr_errTooManyRequests.
  ///
  /// In en, this message translates to:
  /// **'Too many requests. Please try again later.'**
  String get dr_errTooManyRequests;

  /// No description provided for @order.
  ///
  /// In en, this message translates to:
  /// **'Order'**
  String get order;

  /// No description provided for @sd_getOtp.
  ///
  /// In en, this message translates to:
  /// **'Get OTP'**
  String get sd_getOtp;

  /// No description provided for @pickUp.
  ///
  /// In en, this message translates to:
  /// **'Pick Up'**
  String get pickUp;

  /// No description provided for @feedbackQuestion2.
  ///
  /// In en, this message translates to:
  /// **'Q2: Did you find the chat feature helpful for communication?'**
  String get feedbackQuestion2;

  /// No description provided for @dr_accountVerification.
  ///
  /// In en, this message translates to:
  /// **'Account Verification'**
  String get dr_accountVerification;

  /// No description provided for @noInternetTitle.
  ///
  /// In en, this message translates to:
  /// **'No Internet Connection'**
  String get noInternetTitle;

  /// No description provided for @dr_somethingWentWrongTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get dr_somethingWentWrongTryAgain;

  /// No description provided for @forgotOtpDescription.
  ///
  /// In en, this message translates to:
  /// **'We\\u0027ve sent a One-Time Password (OTP) to your Phone number. Please enter the OTP to proceed with resetting your password.'**
  String get forgotOtpDescription;

  /// No description provided for @engineAndTransmit.
  ///
  /// In en, this message translates to:
  /// **'Engine \\u0026 Transmit'**
  String get engineAndTransmit;

  /// No description provided for @therearenocategoriesavailableatthemoment.
  ///
  /// In en, this message translates to:
  /// **'There are no categories available at the moment.'**
  String get therearenocategoriesavailableatthemoment;

  /// No description provided for @createpass.
  ///
  /// In en, this message translates to:
  /// **'Create Password'**
  String get createpass;

  /// No description provided for @dr_accepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get dr_accepted;

  /// No description provided for @backToHome.
  ///
  /// In en, this message translates to:
  /// **'Back to Home'**
  String get backToHome;

  /// No description provided for @errInvalidDateFormat.
  ///
  /// In en, this message translates to:
  /// **'Invalid date format.'**
  String get errInvalidDateFormat;

  /// No description provided for @dr_helpAndFeedback.
  ///
  /// In en, this message translates to:
  /// **'Help & Feedback'**
  String get dr_helpAndFeedback;

  /// No description provided for @dr_errPlatformUidExists.
  ///
  /// In en, this message translates to:
  /// **'The provided user ID is already in use by another user.'**
  String get dr_errPlatformUidExists;

  /// No description provided for @selectVehicle.
  ///
  /// In en, this message translates to:
  /// **'Select Vehicle'**
  String get selectVehicle;

  /// No description provided for @dr_attachDeliveryDocs.
  ///
  /// In en, this message translates to:
  /// **'Attach Delivery Documents'**
  String get dr_attachDeliveryDocs;

  /// No description provided for @pleaseUploadBusinessLogo.
  ///
  /// In en, this message translates to:
  /// **'Please upload business logo'**
  String get pleaseUploadBusinessLogo;

  /// No description provided for @sd_pickupDate.
  ///
  /// In en, this message translates to:
  /// **'Pickup Date'**
  String get sd_pickupDate;

  /// No description provided for @vtrEnterVatNumber.
  ///
  /// In en, this message translates to:
  /// **'Please enter VAT registration number'**
  String get vtrEnterVatNumber;

  /// No description provided for @sd_signInToContinue.
  ///
  /// In en, this message translates to:
  /// **'Sign In to continue'**
  String get sd_signInToContinue;

  /// No description provided for @sd_enterNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter your new password'**
  String get sd_enterNewPassword;

  /// No description provided for @dr_next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get dr_next;

  /// No description provided for @buy.
  ///
  /// In en, this message translates to:
  /// **'Buy'**
  String get buy;

  /// No description provided for @accepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get accepted;

  /// No description provided for @onboardingHeading1_3.
  ///
  /// In en, this message translates to:
  /// **'In-App Chat \\u0026 Support'**
  String get onboardingHeading1_3;

  /// No description provided for @sd_attachDocs.
  ///
  /// In en, this message translates to:
  /// **'Attach Delivery Documents'**
  String get sd_attachDocs;

  /// No description provided for @onboardingDesc1.
  ///
  /// In en, this message translates to:
  /// **'Choose the vehicle, set your destination, and let us handle the rest.'**
  String get onboardingDesc1;

  /// No description provided for @sd_bookings.
  ///
  /// In en, this message translates to:
  /// **'Bookings'**
  String get sd_bookings;

  /// No description provided for @newSolvent.
  ///
  /// In en, this message translates to:
  /// **'New Solvent'**
  String get newSolvent;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @sd_transaction.
  ///
  /// In en, this message translates to:
  /// **'Transaction'**
  String get sd_transaction;

  /// No description provided for @dr_validationentercontactno.
  ///
  /// In en, this message translates to:
  /// **'Please enter valid contact no'**
  String get dr_validationentercontactno;

  /// No description provided for @sd_errInternalServer.
  ///
  /// In en, this message translates to:
  /// **'Internal server error.'**
  String get sd_errInternalServer;

  /// No description provided for @sd_vtrValidEmailAddress.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address'**
  String get sd_vtrValidEmailAddress;

  /// No description provided for @errInvalidInput.
  ///
  /// In en, this message translates to:
  /// **'Invalid Input Exception'**
  String get errInvalidInput;

  /// No description provided for @allNotification.
  ///
  /// In en, this message translates to:
  /// **'All Notification'**
  String get allNotification;

  /// No description provided for @businessType.
  ///
  /// In en, this message translates to:
  /// **'Business Type'**
  String get businessType;

  /// No description provided for @sd_roadBlockUnsafeRoute.
  ///
  /// In en, this message translates to:
  /// **'Road Block / Unsafe Route'**
  String get sd_roadBlockUnsafeRoute;

  /// No description provided for @dr_onboardingHeading1_3.
  ///
  /// In en, this message translates to:
  /// **'Safe & Verified Deliveries'**
  String get dr_onboardingHeading1_3;

  /// No description provided for @dr_cancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get dr_cancelled;

  /// No description provided for @sd_enterYourEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter your email'**
  String get sd_enterYourEmail;

  /// No description provided for @dr_q1Satisfied.
  ///
  /// In en, this message translates to:
  /// **'Q1: How satisfied are you with your overall experience using the App?'**
  String get dr_q1Satisfied;

  /// No description provided for @dr_errSignInFailed.
  ///
  /// In en, this message translates to:
  /// **'Sign-in failed. Please try again.'**
  String get dr_errSignInFailed;

  /// No description provided for @dropOffDate.
  ///
  /// In en, this message translates to:
  /// **'Drop-Off Date'**
  String get dropOffDate;

  /// No description provided for @dr_errInvalidDateFormat.
  ///
  /// In en, this message translates to:
  /// **'The date format is invalid. Please enter a valid date.'**
  String get dr_errInvalidDateFormat;

  /// No description provided for @sd_fullName.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get sd_fullName;

  /// No description provided for @dr_errInvalidRequest.
  ///
  /// In en, this message translates to:
  /// **'Invalid request parameter.'**
  String get dr_errInvalidRequest;

  /// No description provided for @dr_resendCode.
  ///
  /// In en, this message translates to:
  /// **'Resend Code'**
  String get dr_resendCode;

  /// No description provided for @dr_pickup.
  ///
  /// In en, this message translates to:
  /// **'Pick-Up'**
  String get dr_pickup;

  /// No description provided for @dr_howCanWeHelpYou.
  ///
  /// In en, this message translates to:
  /// **'How can we help you?'**
  String get dr_howCanWeHelpYou;

  /// No description provided for @findSearchProduct.
  ///
  /// In en, this message translates to:
  /// **'Find search Product'**
  String get findSearchProduct;

  /// No description provided for @dr_pickupDate.
  ///
  /// In en, this message translates to:
  /// **'Pickup Date'**
  String get dr_pickupDate;

  /// No description provided for @sd_vtrEnterNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Please enter new password'**
  String get sd_vtrEnterNewPassword;

  /// No description provided for @sd_truckFireOrSmokeDetected.
  ///
  /// In en, this message translates to:
  /// **'Truck Fire or Smoke Detected'**
  String get sd_truckFireOrSmokeDetected;

  /// No description provided for @dr_selectAddressDesc.
  ///
  /// In en, this message translates to:
  /// **'Select an address from below to start delivering on that address.'**
  String get dr_selectAddressDesc;

  /// No description provided for @joinOurPlatform.
  ///
  /// In en, this message translates to:
  /// **'Join our platform and start selling today!'**
  String get joinOurPlatform;

  /// No description provided for @vtrEnterTaxId.
  ///
  /// In en, this message translates to:
  /// **'Please enter tax identification number'**
  String get vtrEnterTaxId;

  /// No description provided for @notificationsAreDisabledEnableNotificationPermissionToReceiveAlerts.
  ///
  /// In en, this message translates to:
  /// **'Notifications are disabled. Enable notification permission to receive alerts'**
  String
  get notificationsAreDisabledEnableNotificationPermissionToReceiveAlerts;

  /// No description provided for @dr_fullname.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get dr_fullname;

  /// No description provided for @vtrInvalidContact.
  ///
  /// In en, this message translates to:
  /// **'Please enter valid contact no'**
  String get vtrInvalidContact;

  /// No description provided for @vtrStreetRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter street'**
  String get vtrStreetRequired;

  /// No description provided for @privacyPolicyNotFound.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy not found'**
  String get privacyPolicyNotFound;

  /// No description provided for @sd_addMore.
  ///
  /// In en, this message translates to:
  /// **'Add More'**
  String get sd_addMore;

  /// No description provided for @supportLegal.
  ///
  /// In en, this message translates to:
  /// **'Support \\u0026 Legal'**
  String get supportLegal;

  /// No description provided for @dr_validationfullnameinvalid.
  ///
  /// In en, this message translates to:
  /// **'Full name must contain only letters and spaces (2-50 characters)'**
  String get dr_validationfullnameinvalid;

  /// No description provided for @tankerTruck.
  ///
  /// In en, this message translates to:
  /// **'Tanker Truck'**
  String get tankerTruck;

  /// No description provided for @dr_tripIdNotFound.
  ///
  /// In en, this message translates to:
  /// **'Trip ID not found'**
  String get dr_tripIdNotFound;

  /// No description provided for @orderType.
  ///
  /// In en, this message translates to:
  /// **'Order Type'**
  String get orderType;

  /// No description provided for @dr_welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome Back'**
  String get dr_welcomeBack;

  /// No description provided for @createNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Create new password'**
  String get createNewPassword;

  /// No description provided for @dropOff.
  ///
  /// In en, this message translates to:
  /// **'Drop Off'**
  String get dropOff;

  /// No description provided for @signInToContinue.
  ///
  /// In en, this message translates to:
  /// **'Sign In to continue'**
  String get signInToContinue;

  /// No description provided for @dr_errInvalidUrlFormat.
  ///
  /// In en, this message translates to:
  /// **'The URL format is invalid. Please enter a valid URL.'**
  String get dr_errInvalidUrlFormat;

  /// No description provided for @noNotificationDescription.
  ///
  /// In en, this message translates to:
  /// **'You have no notification'**
  String get noNotificationDescription;

  /// No description provided for @vtrCityRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter city'**
  String get vtrCityRequired;

  /// No description provided for @vtrEnterEmail.
  ///
  /// In en, this message translates to:
  /// **'Please enter your email address'**
  String get vtrEnterEmail;

  /// No description provided for @dr_arrivedPickUp.
  ///
  /// In en, this message translates to:
  /// **'Arrived at Pickup Location'**
  String get dr_arrivedPickUp;

  /// No description provided for @sd_pleaseUploadAtLeastOneImage.
  ///
  /// In en, this message translates to:
  /// **'Please upload at least one image'**
  String get sd_pleaseUploadAtLeastOneImage;

  /// No description provided for @noReviewsForThisDriver.
  ///
  /// In en, this message translates to:
  /// **'No reviews for this driver'**
  String get noReviewsForThisDriver;

  /// No description provided for @enterYourName.
  ///
  /// In en, this message translates to:
  /// **'Enter your name'**
  String get enterYourName;

  /// No description provided for @sd_vehicleRegistrationNumber.
  ///
  /// In en, this message translates to:
  /// **'Vehicle Registration Number'**
  String get sd_vehicleRegistrationNumber;

  /// No description provided for @sd_vtrVehicleNumberRequired.
  ///
  /// In en, this message translates to:
  /// **'Vehicle Number is required'**
  String get sd_vtrVehicleNumberRequired;

  /// No description provided for @locationIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Location is required'**
  String get locationIsRequired;

  /// No description provided for @errInvalidVerificationCode.
  ///
  /// In en, this message translates to:
  /// **'Invalid verification code. Please enter a valid code.'**
  String get errInvalidVerificationCode;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @sd_totalTrips.
  ///
  /// In en, this message translates to:
  /// **'Total Trips'**
  String get sd_totalTrips;

  /// No description provided for @category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get category;

  /// No description provided for @sd_changePassword.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get sd_changePassword;

  /// No description provided for @pending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pending;

  /// No description provided for @sd_senderOtpNotice.
  ///
  /// In en, this message translates to:
  /// **'Please enter the 4 digit OTP sent to the senderÃ¢â‚¬â„¢s mobile number'**
  String get sd_senderOtpNotice;

  /// No description provided for @sd_tripId.
  ///
  /// In en, this message translates to:
  /// **'Trip ID'**
  String get sd_tripId;

  /// No description provided for @sd_chatNotifications.
  ///
  /// In en, this message translates to:
  /// **'Chat Notifications'**
  String get sd_chatNotifications;

  /// No description provided for @sd_noInternetConnection.
  ///
  /// In en, this message translates to:
  /// **'No Internet Connection'**
  String get sd_noInternetConnection;

  /// No description provided for @sendersName.
  ///
  /// In en, this message translates to:
  /// **'Sender\\u0027s Name'**
  String get sendersName;

  /// No description provided for @dr_pleaseEnterValidOtp.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid OTP'**
  String get dr_pleaseEnterValidOtp;

  /// No description provided for @sd_setting.
  ///
  /// In en, this message translates to:
  /// **'Setting'**
  String get sd_setting;

  /// No description provided for @businessShopName.
  ///
  /// In en, this message translates to:
  /// **'Business/Shop Name'**
  String get businessShopName;

  /// No description provided for @sd_deliveryProductDescription.
  ///
  /// In en, this message translates to:
  /// **'Delivery Product Description'**
  String get sd_deliveryProductDescription;

  /// No description provided for @noCategoryName.
  ///
  /// In en, this message translates to:
  /// **'No Category Name'**
  String get noCategoryName;

  /// No description provided for @enterCity.
  ///
  /// In en, this message translates to:
  /// **'Enter City'**
  String get enterCity;

  /// No description provided for @sd_login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get sd_login;

  /// No description provided for @dr_bookingDetail.
  ///
  /// In en, this message translates to:
  /// **'Booking Detail'**
  String get dr_bookingDetail;

  /// No description provided for @descriptionCannotBeOnlyNumbers.
  ///
  /// In en, this message translates to:
  /// **'Description cannot be only numbers'**
  String get descriptionCannotBeOnlyNumbers;

  /// No description provided for @dr_changeLanguage.
  ///
  /// In en, this message translates to:
  /// **'Change Language'**
  String get dr_changeLanguage;

  /// No description provided for @dr_createPassDescription.
  ///
  /// In en, this message translates to:
  /// **'Create a strong password to secure your account. Use at least 8 characters, including uppercase letters, numbers, and special symbols.'**
  String get dr_createPassDescription;

  /// No description provided for @sd_onboardingDesc1.
  ///
  /// In en, this message translates to:
  /// **'Sign up quickly with phone or email, complete your KYC with Absher verification to ensure compliance and get approved for trips.'**
  String get sd_onboardingDesc1;

  /// No description provided for @cannotExceed1000cm.
  ///
  /// In en, this message translates to:
  /// **'Cannot exceed 1000 cm'**
  String get cannotExceed1000cm;

  /// No description provided for @otpVerification.
  ///
  /// In en, this message translates to:
  /// **'OTP Verification'**
  String get otpVerification;

  /// No description provided for @vehicleSeviceType.
  ///
  /// In en, this message translates to:
  /// **'Vehicle Sevice Type : '**
  String get vehicleSeviceType;

  /// No description provided for @sd_contactNo.
  ///
  /// In en, this message translates to:
  /// **'Contact No'**
  String get sd_contactNo;

  /// No description provided for @enterValidWeight.
  ///
  /// In en, this message translates to:
  /// **'Enter valid weight'**
  String get enterValidWeight;

  /// No description provided for @deliver.
  ///
  /// In en, this message translates to:
  /// **'Deliver'**
  String get deliver;

  /// No description provided for @sd_newPassword.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get sd_newPassword;

  /// No description provided for @dr_noInternetDescription.
  ///
  /// In en, this message translates to:
  /// **'You are currently offline. Please check your internet connection and try again.'**
  String get dr_noInternetDescription;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @dr_youAreHere.
  ///
  /// In en, this message translates to:
  /// **'You are here'**
  String get dr_youAreHere;

  /// No description provided for @sd_errUnexpected.
  ///
  /// In en, this message translates to:
  /// **'An unexpected error occurred.'**
  String get sd_errUnexpected;

  /// No description provided for @sd_noCancelledTripsFound.
  ///
  /// In en, this message translates to:
  /// **'No Cancelled trips found.'**
  String get sd_noCancelledTripsFound;

  /// No description provided for @writeFeedback.
  ///
  /// In en, this message translates to:
  /// **'Write Feedback'**
  String get writeFeedback;

  /// No description provided for @dr_alert.
  ///
  /// In en, this message translates to:
  /// **'Alert'**
  String get dr_alert;

  /// No description provided for @withdraw.
  ///
  /// In en, this message translates to:
  /// **'Withdraw'**
  String get withdraw;

  /// No description provided for @deliveryDetails.
  ///
  /// In en, this message translates to:
  /// **'Delivery Details'**
  String get deliveryDetails;

  /// No description provided for @sd_q5Feedback.
  ///
  /// In en, this message translates to:
  /// **'Q5: Additional comments or suggestions.'**
  String get sd_q5Feedback;

  /// No description provided for @dr_validationenterfullname.
  ///
  /// In en, this message translates to:
  /// **'Please enter your full name'**
  String get dr_validationenterfullname;

  /// No description provided for @dr_enterEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter email'**
  String get dr_enterEmail;

  /// No description provided for @sd_changeLanguage.
  ///
  /// In en, this message translates to:
  /// **'Change Language'**
  String get sd_changeLanguage;

  /// No description provided for @activeTripDescription.
  ///
  /// In en, this message translates to:
  /// **'You already have a trip in progress. Please wait until bidding closes to create a new one.'**
  String get activeTripDescription;

  /// No description provided for @maximum250CharactersAllowed.
  ///
  /// In en, this message translates to:
  /// **'Maximum 250 characters allowed'**
  String get maximum250CharactersAllowed;

  /// No description provided for @dr_dropOffOtpInstruction.
  ///
  /// In en, this message translates to:
  /// **'Enter 4 digit OTP sent to receiverÃ¢â‚¬â„¢s number'**
  String get dr_dropOffOtpInstruction;

  /// No description provided for @sd_receiverName.
  ///
  /// In en, this message translates to:
  /// **'Receiver Name'**
  String get sd_receiverName;

  /// No description provided for @loremIpsumContent.
  ///
  /// In en, this message translates to:
  /// **'Lorem ipsum dolor sit amet consectetur.Tell us egestas vulputate enim risus auctor. At pellentesque integer eget aliquam molestie at tincidunt et tellus. Amet nibh massa nunc felis massa urna feugiat tincidunt pellentesque. Faucibus sapien ac tristique aliquet est. Proin imperdiet sed id nullam turpis et pretium. Magnis lacinia commodo malesuada nulla pulvinar. Et condimentum aliquam vitae commodo turpis vulputate molestie. Lacus ullamcorper elementum adipiscing amet. Mi leo pharetra et nullam amet dui sed vel urna. Id ultricies leo ac mauris sagittis nec libero erat vitae. Ornare sem arcu et posuere netus.Consequat elit amet ullamcorper cras nunc elit eleifend tristique lectus. Mollis quis habitant netus et mi. Feugiat lacinia venenatis hac id eget nunc consequat. Sed non pulvinar tincidunt semper odio felis. Pellentesque adipiscing est felis consectetur sollicitudin. Enim non faucibus odio aenean. Pellentesque dictum vel gravida feugiat nec proin. Tellus felis dolor euismod quisque amet quis est consectetur. Nunc hac viverra ultrices in pharetra. Facilisis elementum et fermentum viverra fermentum dignissim nascetur risus egestas. Enim porta pretium mi ipsum morbi. Diam erat in vulputate purus amet in. Vitae mi quis amet sodales amet orci sit.Dolor dignissim tincidunt ut fermentum nisi at id vulputate aliquam. Adipiscing integer mi aenean cursus ut vitae at ultrices urna. Pretium amet amet eget non velit neque. Lacus aenean fringilla in massa. Lectus massa scelerisque porta volutpat eu vivamus. Aenean est donec sodales dictum a. Elit ipsum quam augue eget duis ut. Vel nunc consequat faucibus fermentum a feugiat hac dis ac. Orci arcu est magnis ut. Sit quis erat sed tempor.'**
  String get loremIpsumContent;

  /// No description provided for @sd_bidDetails.
  ///
  /// In en, this message translates to:
  /// **'Bid Details'**
  String get sd_bidDetails;

  /// No description provided for @nutritionHeading.
  ///
  /// In en, this message translates to:
  /// **'Eat Smart, Drink Smart'**
  String get nutritionHeading;

  /// No description provided for @changePassword.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get changePassword;

  /// No description provided for @sd_vtrPasswordLength.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters long'**
  String get sd_vtrPasswordLength;

  /// No description provided for @enterNationalId.
  ///
  /// In en, this message translates to:
  /// **'Enter National ID'**
  String get enterNationalId;

  /// No description provided for @feedbackDriver.
  ///
  /// In en, this message translates to:
  /// **'Feedback Driver'**
  String get feedbackDriver;

  /// No description provided for @tripCompletedChatStatus.
  ///
  /// In en, this message translates to:
  /// **'Trip Complete: You cannot chat, only see old messages'**
  String get tripCompletedChatStatus;

  /// No description provided for @bidding.
  ///
  /// In en, this message translates to:
  /// **'Bidding'**
  String get bidding;

  /// No description provided for @contactPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get contactPhoneNumber;

  /// No description provided for @basicInformation.
  ///
  /// In en, this message translates to:
  /// **'Basic Information'**
  String get basicInformation;

  /// No description provided for @sd_pickupTime.
  ///
  /// In en, this message translates to:
  /// **'Pickup Time'**
  String get sd_pickupTime;

  /// No description provided for @dr_seconds.
  ///
  /// In en, this message translates to:
  /// **' seconds'**
  String get dr_seconds;

  /// No description provided for @logisticPartnerTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Logistic partner for seamless delivery'**
  String get logisticPartnerTitle;

  /// No description provided for @sd_availableBalance.
  ///
  /// In en, this message translates to:
  /// **'Available Balance'**
  String get sd_availableBalance;

  /// No description provided for @deleteProductDescription.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this product?'**
  String get deleteProductDescription;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See All'**
  String get seeAll;

  /// No description provided for @enterYourEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter your email'**
  String get enterYourEmail;

  /// No description provided for @kg.
  ///
  /// In en, this message translates to:
  /// **'kg'**
  String get kg;

  /// No description provided for @postCode.
  ///
  /// In en, this message translates to:
  /// **'Post Code'**
  String get postCode;

  /// No description provided for @errWrongPassword.
  ///
  /// In en, this message translates to:
  /// **'Incorrect password. Please check your password and try again.'**
  String get errWrongPassword;

  /// No description provided for @pickUpLocation.
  ///
  /// In en, this message translates to:
  /// **'Pick Up Location'**
  String get pickUpLocation;

  /// No description provided for @sd_participateInOtherBids.
  ///
  /// In en, this message translates to:
  /// **'Participate in other bids to secure delivery opportunities'**
  String get sd_participateInOtherBids;

  /// No description provided for @enterYourPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter your phone number'**
  String get enterYourPhoneNumber;

  /// No description provided for @theBiddingPeriodForThisTripHasEnded.
  ///
  /// In en, this message translates to:
  /// **'The bidding period for this trip has ended.'**
  String get theBiddingPeriodForThisTripHasEnded;

  /// No description provided for @sd_forgotScreenDescription.
  ///
  /// In en, this message translates to:
  /// **'We\'ve got you covered. Enter your registered contact number to reset your password. We will send an OTP code to your contact number for the next steps.'**
  String get sd_forgotScreenDescription;

  /// No description provided for @userReviews.
  ///
  /// In en, this message translates to:
  /// **'User Reviews'**
  String get userReviews;

  /// No description provided for @sd_vtrDrivingLicenseRequired.
  ///
  /// In en, this message translates to:
  /// **'Driving License Number is required'**
  String get sd_vtrDrivingLicenseRequired;

  /// No description provided for @accessLargeCustomerBase.
  ///
  /// In en, this message translates to:
  /// **'Access to a large customer base'**
  String get accessLargeCustomerBase;

  /// No description provided for @sd_vtrEnterEmailAddress.
  ///
  /// In en, this message translates to:
  /// **'Please enter your email address'**
  String get sd_vtrEnterEmailAddress;

  /// No description provided for @taxIdentificationNumber.
  ///
  /// In en, this message translates to:
  /// **'Tax Identification Number'**
  String get taxIdentificationNumber;

  /// No description provided for @enterProductDescription.
  ///
  /// In en, this message translates to:
  /// **'Enter Product Description'**
  String get enterProductDescription;

  /// No description provided for @sd_enableNotifications.
  ///
  /// In en, this message translates to:
  /// **'Enable Notifications'**
  String get sd_enableNotifications;

  /// No description provided for @dr_confirmLogout.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to log out?'**
  String get dr_confirmLogout;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @createPasswordDescription.
  ///
  /// In en, this message translates to:
  /// **'Create a strong password to secure your account. Use at least 8 characters, including uppercase letters, numbers, and special symbols.'**
  String get createPasswordDescription;

  /// No description provided for @forgotYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot Your Password?'**
  String get forgotYourPassword;

  /// No description provided for @dr_selectAddressDescription.
  ///
  /// In en, this message translates to:
  /// **'Select an address from below to start delivering on that address.'**
  String get dr_selectAddressDescription;

  /// No description provided for @errUnauthorized.
  ///
  /// In en, this message translates to:
  /// **'Unauthorized Request'**
  String get errUnauthorized;

  /// No description provided for @pleaseRateYourDriver.
  ///
  /// In en, this message translates to:
  /// **'Please rate your driver'**
  String get pleaseRateYourDriver;

  /// No description provided for @dr_tripCompletedDesc.
  ///
  /// In en, this message translates to:
  /// **'Your effort is greatly appreciated! The cargo has reached its destination.'**
  String get dr_tripCompletedDesc;

  /// No description provided for @sd_resendCode.
  ///
  /// In en, this message translates to:
  /// **'Resend Code'**
  String get sd_resendCode;

  /// No description provided for @enterReceiverFullName.
  ///
  /// In en, this message translates to:
  /// **'Enter Receiver\\u0027s Full Name'**
  String get enterReceiverFullName;

  /// No description provided for @sd_sorryYouWonT.
  ///
  /// In en, this message translates to:
  /// **'Sorry You WonÃ¢â‚¬â„¢t Won'**
  String get sd_sorryYouWonT;

  /// No description provided for @sd_noorLogistics.
  ///
  /// In en, this message translates to:
  /// **'Noor Logistics & Transport Co.'**
  String get sd_noorLogistics;

  /// No description provided for @sd_vtrEnterOtp.
  ///
  /// In en, this message translates to:
  /// **'Please enter OTP'**
  String get sd_vtrEnterOtp;

  /// No description provided for @sd_noBidYet.
  ///
  /// In en, this message translates to:
  /// **'No Bid Yet'**
  String get sd_noBidYet;

  /// No description provided for @sd_createPassword.
  ///
  /// In en, this message translates to:
  /// **'Create Password'**
  String get sd_createPassword;

  /// No description provided for @length.
  ///
  /// In en, this message translates to:
  /// **'Length'**
  String get length;

  /// No description provided for @enterPostCode.
  ///
  /// In en, this message translates to:
  /// **'Enter Post Code'**
  String get enterPostCode;

  /// No description provided for @bidClose.
  ///
  /// In en, this message translates to:
  /// **'Bid Close'**
  String get bidClose;

  /// No description provided for @dr_q4NavigateApp.
  ///
  /// In en, this message translates to:
  /// **'Q4: How easy was it to navigate the app?'**
  String get dr_q4NavigateApp;

  /// No description provided for @sd_enterVehicleNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter vehicle number'**
  String get sd_enterVehicleNumber;

  /// No description provided for @dr_validationcreateNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Please enter your new password'**
  String get dr_validationcreateNewPassword;

  /// No description provided for @cancleDescription.
  ///
  /// In en, this message translates to:
  /// **'Select the type of emergency you\\u0027re facing. Our team will be notified immediately and provide assistance.'**
  String get cancleDescription;

  /// No description provided for @vtrAgreeToTerms.
  ///
  /// In en, this message translates to:
  /// **'Please agree to terms and conditions'**
  String get vtrAgreeToTerms;

  /// No description provided for @chatNotifications.
  ///
  /// In en, this message translates to:
  /// **'Chat Notifications'**
  String get chatNotifications;

  /// No description provided for @dr_camera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get dr_camera;

  /// No description provided for @dr_arrivedDropOff.
  ///
  /// In en, this message translates to:
  /// **'Arrived at Delivery Location'**
  String get dr_arrivedDropOff;

  /// No description provided for @enterSenderFullName.
  ///
  /// In en, this message translates to:
  /// **'Enter Sender\\u0027s Full Name'**
  String get enterSenderFullName;

  /// No description provided for @sd_youWon.
  ///
  /// In en, this message translates to:
  /// **'You Won'**
  String get sd_youWon;

  /// No description provided for @dr_ohSnap.
  ///
  /// In en, this message translates to:
  /// **'Oh Snap!'**
  String get dr_ohSnap;

  /// No description provided for @dr_newPassword.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get dr_newPassword;

  /// No description provided for @oopsWeCouldntFindAnyCategories.
  ///
  /// In en, this message translates to:
  /// **'Oops! We couldn\\u0027t find any categories.'**
  String get oopsWeCouldntFindAnyCategories;

  /// No description provided for @dr_onTheWay.
  ///
  /// In en, this message translates to:
  /// **'On The Way'**
  String get dr_onTheWay;

  /// No description provided for @dr_skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get dr_skip;

  /// No description provided for @dr_driver.
  ///
  /// In en, this message translates to:
  /// **'Driver'**
  String get dr_driver;

  /// No description provided for @dr_noDataFound.
  ///
  /// In en, this message translates to:
  /// **'No Data Found!'**
  String get dr_noDataFound;

  /// No description provided for @sd_enterVehicleType.
  ///
  /// In en, this message translates to:
  /// **'Enter vehicle type'**
  String get sd_enterVehicleType;

  /// No description provided for @noDetailsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No details available'**
  String get noDetailsAvailable;

  /// No description provided for @sendOtp.
  ///
  /// In en, this message translates to:
  /// **'Send OTP'**
  String get sendOtp;

  /// No description provided for @sd_q1Feedback.
  ///
  /// In en, this message translates to:
  /// **'Q1: How satisfied are you with your overall experience using the App?'**
  String get sd_q1Feedback;

  /// No description provided for @sd_scheduled.
  ///
  /// In en, this message translates to:
  /// **'Scheduled'**
  String get sd_scheduled;

  /// No description provided for @dr_scheduledTrips.
  ///
  /// In en, this message translates to:
  /// **'Scheduled Trips'**
  String get dr_scheduledTrips;

  /// No description provided for @addProduct.
  ///
  /// In en, this message translates to:
  /// **'Add Product'**
  String get addProduct;

  /// No description provided for @dr_privacyPolicyNotFound.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy not found'**
  String get dr_privacyPolicyNotFound;

  /// No description provided for @dr_areYouSureChangeLanguage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to change the language?'**
  String get dr_areYouSureChangeLanguage;

  /// No description provided for @ensureSafeTransactions.
  ///
  /// In en, this message translates to:
  /// **'Ensure safe and reliable transactions.'**
  String get ensureSafeTransactions;

  /// No description provided for @errUnexpectedFormat.
  ///
  /// In en, this message translates to:
  /// **'Unexpected format. Please try again.'**
  String get errUnexpectedFormat;

  /// No description provided for @errPlatformOperationNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'Operation not allowed.'**
  String get errPlatformOperationNotAllowed;

  /// No description provided for @dr_validationfieldempty.
  ///
  /// In en, this message translates to:
  /// **'Field cannot be empty'**
  String get dr_validationfieldempty;

  /// No description provided for @dr_errInvalidEmailFormat.
  ///
  /// In en, this message translates to:
  /// **'The email address format is invalid. Please enter a valid email.'**
  String get dr_errInvalidEmailFormat;

  /// No description provided for @sd_viewFullDetails.
  ///
  /// In en, this message translates to:
  /// **'View Full Details'**
  String get sd_viewFullDetails;

  /// No description provided for @sd_withdraw.
  ///
  /// In en, this message translates to:
  /// **'Withdraw'**
  String get sd_withdraw;

  /// No description provided for @sd_cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get sd_cancel;

  /// No description provided for @sd_lengthWidthHeight.
  ///
  /// In en, this message translates to:
  /// **'Length / Width / Height'**
  String get sd_lengthWidthHeight;

  /// No description provided for @bookingDetailNotFound.
  ///
  /// In en, this message translates to:
  /// **'Booking details not found.'**
  String get bookingDetailNotFound;

  /// No description provided for @change.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get change;

  /// No description provided for @sd_errInvalidUrlFormat.
  ///
  /// In en, this message translates to:
  /// **'Invalid URL format.'**
  String get sd_errInvalidUrlFormat;

  /// No description provided for @vtrOtpInvalid.
  ///
  /// In en, this message translates to:
  /// **'OTP must contain only numbers'**
  String get vtrOtpInvalid;

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome Back'**
  String get welcomeBack;

  /// No description provided for @currentPassword.
  ///
  /// In en, this message translates to:
  /// **'Current Password'**
  String get currentPassword;

  /// No description provided for @lengthIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Length is required'**
  String get lengthIsRequired;

  /// No description provided for @sd_contactNumber.
  ///
  /// In en, this message translates to:
  /// **'Contact Number'**
  String get sd_contactNumber;

  /// No description provided for @areYouSureChangeLanguage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to change language?'**
  String get areYouSureChangeLanguage;

  /// No description provided for @marketPlace.
  ///
  /// In en, this message translates to:
  /// **'MarketPlace'**
  String get marketPlace;

  /// No description provided for @sd_unknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get sd_unknown;

  /// No description provided for @vtrPasswordSpecial.
  ///
  /// In en, this message translates to:
  /// **'Password must contain at least one special character'**
  String get vtrPasswordSpecial;

  /// No description provided for @dr_tripOrDeliveryDetailsMissing.
  ///
  /// In en, this message translates to:
  /// **'Trip or delivery details missing'**
  String get dr_tripOrDeliveryDetailsMissing;

  /// No description provided for @sd_vehiclePhotos.
  ///
  /// In en, this message translates to:
  /// **'Vehicle Photos'**
  String get sd_vehiclePhotos;

  /// No description provided for @noSubCategoriesFound.
  ///
  /// In en, this message translates to:
  /// **'No Sub Categories Found'**
  String get noSubCategoriesFound;

  /// No description provided for @sellerRegistration.
  ///
  /// In en, this message translates to:
  /// **'Seller Registration'**
  String get sellerRegistration;

  /// No description provided for @sd_retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get sd_retry;

  /// No description provided for @sd_enableLocationDescription.
  ///
  /// In en, this message translates to:
  /// **'To enable location services, we need to access your location.'**
  String get sd_enableLocationDescription;

  /// No description provided for @dr_forgotOtpVerification.
  ///
  /// In en, this message translates to:
  /// **'Forgot Otp Verification'**
  String get dr_forgotOtpVerification;

  /// No description provided for @sd_wallet.
  ///
  /// In en, this message translates to:
  /// **'Wallet'**
  String get sd_wallet;

  /// No description provided for @therearenoSubCategoriesavailableatthemoment.
  ///
  /// In en, this message translates to:
  /// **'There are no sub categories available at the moment.'**
  String get therearenoSubCategoriesavailableatthemoment;

  /// No description provided for @sd_selectAndStartDelivery.
  ///
  /// In en, this message translates to:
  /// **'Select and Start Delivery'**
  String get sd_selectAndStartDelivery;

  /// No description provided for @noMessagesYet.
  ///
  /// In en, this message translates to:
  /// **'No messages yet'**
  String get noMessagesYet;

  /// No description provided for @dr_forgotOtpDescription.
  ///
  /// In en, this message translates to:
  /// **'We\'ve sent a One-Time Password (OTP) to your Phone number. Please enter the OTP to proceed with resetting your password.'**
  String get dr_forgotOtpDescription;

  /// No description provided for @sd_start.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get sd_start;

  /// No description provided for @dr_end.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get dr_end;

  /// No description provided for @dr_inDelivery.
  ///
  /// In en, this message translates to:
  /// **'In Delivery'**
  String get dr_inDelivery;

  /// No description provided for @sd_errInvalidNumericFormat.
  ///
  /// In en, this message translates to:
  /// **'Invalid numeric format.'**
  String get sd_errInvalidNumericFormat;

  /// No description provided for @say.
  ///
  /// In en, this message translates to:
  /// **'Say'**
  String get say;

  /// No description provided for @sd_addMoney.
  ///
  /// In en, this message translates to:
  /// **'Add Money'**
  String get sd_addMoney;

  /// No description provided for @dr_say.
  ///
  /// In en, this message translates to:
  /// **'Say'**
  String get dr_say;

  /// No description provided for @sd_locationPermissionNotGranted.
  ///
  /// In en, this message translates to:
  /// **'Location permission not granted'**
  String get sd_locationPermissionNotGranted;

  /// No description provided for @dr_writeYourMessageHere.
  ///
  /// In en, this message translates to:
  /// **'Write your message here...'**
  String get dr_writeYourMessageHere;

  /// No description provided for @dr_errInvalidCreditCardFormat.
  ///
  /// In en, this message translates to:
  /// **'The credit card format is invalid. Please enter a valid credit card number.'**
  String get dr_errInvalidCreditCardFormat;

  /// No description provided for @width.
  ///
  /// In en, this message translates to:
  /// **'Width'**
  String get width;

  /// No description provided for @errUnexpected.
  ///
  /// In en, this message translates to:
  /// **'An unexpected error occurred. Please try again.'**
  String get errUnexpected;

  /// No description provided for @sd_cancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get sd_cancelled;

  /// No description provided for @dr_resendOtp.
  ///
  /// In en, this message translates to:
  /// **'Resend Code'**
  String get dr_resendOtp;

  /// No description provided for @dr_validationpasswordnumber.
  ///
  /// In en, this message translates to:
  /// **'Password must contain at least one number'**
  String get dr_validationpasswordnumber;

  /// No description provided for @orderTypeIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Order type is required'**
  String get orderTypeIsRequired;

  /// No description provided for @sd_resendCodeIn.
  ///
  /// In en, this message translates to:
  /// **'You can resend the code in '**
  String get sd_resendCodeIn;

  /// No description provided for @sd_errPlatformInvalidArgument.
  ///
  /// In en, this message translates to:
  /// **'Invalid argument provided.'**
  String get sd_errPlatformInvalidArgument;

  /// No description provided for @sd_selectDeliveryAddress.
  ///
  /// In en, this message translates to:
  /// **'Select a Delivery Address'**
  String get sd_selectDeliveryAddress;

  /// No description provided for @sd_q3Feedback.
  ///
  /// In en, this message translates to:
  /// **'Q3: What features would you like to see added in future updates?'**
  String get sd_q3Feedback;

  /// No description provided for @approximateWeight.
  ///
  /// In en, this message translates to:
  /// **'Approximate Weight'**
  String get approximateWeight;

  /// No description provided for @dr_completedTrips.
  ///
  /// In en, this message translates to:
  /// **'Completed Trips'**
  String get dr_completedTrips;

  /// No description provided for @confirmAndProceed.
  ///
  /// In en, this message translates to:
  /// **'Confirm And Proceed'**
  String get confirmAndProceed;

  /// No description provided for @yesDelete.
  ///
  /// In en, this message translates to:
  /// **'Yes, Delete'**
  String get yesDelete;

  /// No description provided for @selectDriver.
  ///
  /// In en, this message translates to:
  /// **'Select Driver'**
  String get selectDriver;

  /// No description provided for @dr_enterYourPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter your phone number'**
  String get dr_enterYourPhoneNumber;

  /// No description provided for @sd_vtrConfirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Please confirm your password'**
  String get sd_vtrConfirmPassword;

  /// No description provided for @noInternetConnection.
  ///
  /// In en, this message translates to:
  /// **'No Internet Connection'**
  String get noInternetConnection;

  /// No description provided for @dr_validationvalidemail.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email address'**
  String get dr_validationvalidemail;

  /// No description provided for @dr_cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get dr_cancel;

  /// No description provided for @createYourAccountdesc.
  ///
  /// In en, this message translates to:
  /// **'Start booking reliable deliveries in just a few taps.'**
  String get createYourAccountdesc;

  /// No description provided for @noDesription.
  ///
  /// In en, this message translates to:
  /// **'No desription'**
  String get noDesription;

  /// No description provided for @gallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get gallery;

  /// No description provided for @sd_feedback.
  ///
  /// In en, this message translates to:
  /// **'Feedback'**
  String get sd_feedback;

  /// No description provided for @dr_chooseAnOption.
  ///
  /// In en, this message translates to:
  /// **'Choose an option'**
  String get dr_chooseAnOption;

  /// No description provided for @dr_getOtp.
  ///
  /// In en, this message translates to:
  /// **'Get OTP'**
  String get dr_getOtp;

  /// No description provided for @dr_approximateWeight.
  ///
  /// In en, this message translates to:
  /// **'Approximate Weight'**
  String get dr_approximateWeight;

  /// No description provided for @dr_helpSupport.
  ///
  /// In en, this message translates to:
  /// **'Help & Support'**
  String get dr_helpSupport;

  /// No description provided for @recycledOil.
  ///
  /// In en, this message translates to:
  /// **'Recycled Oil'**
  String get recycledOil;

  /// No description provided for @haveAnyQuery.
  ///
  /// In en, this message translates to:
  /// **'Have any query?'**
  String get haveAnyQuery;

  /// No description provided for @dr_validationotplength.
  ///
  /// In en, this message translates to:
  /// **'OTP must be 4 digits'**
  String get dr_validationotplength;

  /// No description provided for @sd_licensePhotoFront.
  ///
  /// In en, this message translates to:
  /// **'License Photo (Front Side)'**
  String get sd_licensePhotoFront;

  /// No description provided for @dr_pickupTime.
  ///
  /// In en, this message translates to:
  /// **'Pickup Time'**
  String get dr_pickupTime;

  /// No description provided for @sd_date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get sd_date;

  /// No description provided for @sd_errInvalidVerificationCode.
  ///
  /// In en, this message translates to:
  /// **'Invalid verification code.'**
  String get sd_errInvalidVerificationCode;

  /// No description provided for @update.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get update;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @physicsProduct.
  ///
  /// In en, this message translates to:
  /// **'Physical Product'**
  String get physicsProduct;

  /// No description provided for @delivery.
  ///
  /// In en, this message translates to:
  /// **'Delivery'**
  String get delivery;

  /// No description provided for @searchHintDefault.
  ///
  /// In en, this message translates to:
  /// **'Search for food, meals, or ingredients...'**
  String get searchHintDefault;

  /// No description provided for @sd_onboardingHeading1_2.
  ///
  /// In en, this message translates to:
  /// **'Smart Trip Management'**
  String get sd_onboardingHeading1_2;

  /// No description provided for @dontHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\\u0027t have an account?'**
  String get dontHaveAccount;

  /// No description provided for @noInternetMessage.
  ///
  /// In en, this message translates to:
  /// **'You are currently offline. Please check your internet connection and try again.'**
  String get noInternetMessage;

  /// No description provided for @locationPermissionPermanentlyDenied.
  ///
  /// In en, this message translates to:
  /// **'Location permission permanently denied'**
  String get locationPermissionPermanentlyDenied;

  /// No description provided for @sd_enterEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter email'**
  String get sd_enterEmail;

  /// No description provided for @sd_areYouSureLogout.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to logout?'**
  String get sd_areYouSureLogout;

  /// No description provided for @sd_onboardingDesc3.
  ///
  /// In en, this message translates to:
  /// **'Start trips and confirm deliveries securely with OTPs. Capture parcel photos for proof at pickup and delivery to keep everything transparent.'**
  String get sd_onboardingDesc3;

  /// No description provided for @businessLogo.
  ///
  /// In en, this message translates to:
  /// **'Business Logo'**
  String get businessLogo;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completed;

  /// No description provided for @dr_arrivedAtDrop.
  ///
  /// In en, this message translates to:
  /// **'Arrived at Delivery Location'**
  String get dr_arrivedAtDrop;

  /// No description provided for @sd_errInvalidPhoneFormat.
  ///
  /// In en, this message translates to:
  /// **'Invalid phone number format.'**
  String get sd_errInvalidPhoneFormat;

  /// No description provided for @errPlatformInvalidArgument.
  ///
  /// In en, this message translates to:
  /// **'Invalid argument provided.'**
  String get errPlatformInvalidArgument;

  /// No description provided for @giveFeedback.
  ///
  /// In en, this message translates to:
  /// **'Give Feedback'**
  String get giveFeedback;

  /// No description provided for @enterProductPrice.
  ///
  /// In en, this message translates to:
  /// **'Enter Product Price'**
  String get enterProductPrice;

  /// No description provided for @createNewDelivery.
  ///
  /// In en, this message translates to:
  /// **'Create New Delivery'**
  String get createNewDelivery;

  /// No description provided for @addLocation.
  ///
  /// In en, this message translates to:
  /// **'Add Location'**
  String get addLocation;

  /// No description provided for @sd_accepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get sd_accepted;

  /// No description provided for @resendOtp.
  ///
  /// In en, this message translates to:
  /// **'Resend Code'**
  String get resendOtp;

  /// No description provided for @taxAndCompliances.
  ///
  /// In en, this message translates to:
  /// **'Tax \\u0026 Compliances'**
  String get taxAndCompliances;

  /// No description provided for @dr_vtrInvalidContact.
  ///
  /// In en, this message translates to:
  /// **'Invalid contact phone number.'**
  String get dr_vtrInvalidContact;

  /// No description provided for @dr_signInToContinue.
  ///
  /// In en, this message translates to:
  /// **'Sign In to continue'**
  String get dr_signInToContinue;

  /// No description provided for @senderLocation.
  ///
  /// In en, this message translates to:
  /// **'Sender Location'**
  String get senderLocation;

  /// No description provided for @dr_dropOffDate.
  ///
  /// In en, this message translates to:
  /// **'Drop-Off Date'**
  String get dr_dropOffDate;

  /// No description provided for @sd_passwordChangedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Password changed successfully !'**
  String get sd_passwordChangedSuccessfully;

  /// No description provided for @vtrInvalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address'**
  String get vtrInvalidEmail;

  /// No description provided for @subcategory.
  ///
  /// In en, this message translates to:
  /// **'Sub Category'**
  String get subcategory;

  /// No description provided for @sd_dropoffTime.
  ///
  /// In en, this message translates to:
  /// **'Drop-Off Time'**
  String get sd_dropoffTime;

  /// No description provided for @feedbackQuestion3.
  ///
  /// In en, this message translates to:
  /// **'Q3: What features would you like to see added in future updates?'**
  String get feedbackQuestion3;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @sd_time.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get sd_time;

  /// No description provided for @sd_errPlatformSessionExpired.
  ///
  /// In en, this message translates to:
  /// **'Session expired. Please log in again.'**
  String get sd_errPlatformSessionExpired;

  /// No description provided for @sd_absherAccountVerification.
  ///
  /// In en, this message translates to:
  /// **'Absher Account Verification'**
  String get sd_absherAccountVerification;

  /// No description provided for @howCanWeHelpYou.
  ///
  /// In en, this message translates to:
  /// **'How can we help you?'**
  String get howCanWeHelpYou;

  /// No description provided for @vtrPasswordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get vtrPasswordsDoNotMatch;

  /// No description provided for @dr_notification.
  ///
  /// In en, this message translates to:
  /// **'Notification'**
  String get dr_notification;

  /// No description provided for @feedback.
  ///
  /// In en, this message translates to:
  /// **'Feedback'**
  String get feedback;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @sd_errPlatformOperationNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'Operation not allowed.'**
  String get sd_errPlatformOperationNotAllowed;

  /// No description provided for @sd_selectAddressDesc.
  ///
  /// In en, this message translates to:
  /// **'Select an address from below to start delivering on that address.'**
  String get sd_selectAddressDesc;

  /// No description provided for @enterConfirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter your confirm password'**
  String get enterConfirmPassword;

  /// No description provided for @vtrInvalidVatNumber.
  ///
  /// In en, this message translates to:
  /// **'VAT number must be 15 digits'**
  String get vtrInvalidVatNumber;

  /// No description provided for @sd_q2Feedback.
  ///
  /// In en, this message translates to:
  /// **'Q2: Did you find the chat feature helpful for communication?'**
  String get sd_q2Feedback;

  /// No description provided for @sd_q4Feedback.
  ///
  /// In en, this message translates to:
  /// **'Q4: How easy was it to navigate the app?'**
  String get sd_q4Feedback;

  /// No description provided for @height.
  ///
  /// In en, this message translates to:
  /// **'Height'**
  String get height;

  /// No description provided for @descriptionIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Description is required'**
  String get descriptionIsRequired;

  /// No description provided for @sd_selectSource.
  ///
  /// In en, this message translates to:
  /// **'Select Source'**
  String get sd_selectSource;

  /// No description provided for @sd_allNotification.
  ///
  /// In en, this message translates to:
  /// **'All Notification'**
  String get sd_allNotification;

  /// No description provided for @dr_writeUs.
  ///
  /// In en, this message translates to:
  /// **'Write Us :'**
  String get dr_writeUs;

  /// No description provided for @sd_pleaseProvideVehicleDetails.
  ///
  /// In en, this message translates to:
  /// **'Please provide your vehicle details to continue registration.'**
  String get sd_pleaseProvideVehicleDetails;

  /// No description provided for @sd_tripCompleted.
  ///
  /// In en, this message translates to:
  /// **'Trip Completed Successfully!'**
  String get sd_tripCompleted;

  /// No description provided for @nameIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Name is required'**
  String get nameIsRequired;

  /// No description provided for @dr_errPlatformSessionExpired.
  ///
  /// In en, this message translates to:
  /// **'The Firebase session cookie has expired. Please sign in again.'**
  String get dr_errPlatformSessionExpired;

  /// No description provided for @outOfStock.
  ///
  /// In en, this message translates to:
  /// **'Out Stock'**
  String get outOfStock;

  /// No description provided for @truckSpecs.
  ///
  /// In en, this message translates to:
  /// **'Up to 5 tons, 15mÃ‚Â³\\\\n6m x 2.5m x 2m'**
  String get truckSpecs;

  /// No description provided for @selectVehicleToContinue.
  ///
  /// In en, this message translates to:
  /// **'Please select a vehicle to continue'**
  String get selectVehicleToContinue;

  /// No description provided for @vtrPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Password is required'**
  String get vtrPasswordRequired;

  /// No description provided for @sd_termsAndConditionsNotFound.
  ///
  /// In en, this message translates to:
  /// **'Terms and Conditions Not Found'**
  String get sd_termsAndConditionsNotFound;

  /// No description provided for @brand.
  ///
  /// In en, this message translates to:
  /// **'Brand : '**
  String get brand;

  /// No description provided for @sd_profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get sd_profile;

  /// No description provided for @dr_profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get dr_profile;

  /// No description provided for @sd_errInvalidCreditCardFormat.
  ///
  /// In en, this message translates to:
  /// **'Invalid credit card format.'**
  String get sd_errInvalidCreditCardFormat;

  /// No description provided for @dr_passwordChangedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Password changed successfully!'**
  String get dr_passwordChangedSuccessfully;

  /// No description provided for @getStartedByAddingYourFirstProduct.
  ///
  /// In en, this message translates to:
  /// **'Get started by adding your first product to your store and reach customers'**
  String get getStartedByAddingYourFirstProduct;

  /// No description provided for @enterValid.
  ///
  /// In en, this message translates to:
  /// **'Enter valid'**
  String get enterValid;

  /// No description provided for @agreeWith.
  ///
  /// In en, this message translates to:
  /// **'Agree with'**
  String get agreeWith;

  /// No description provided for @vtrInvalidBusinessName.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid business name'**
  String get vtrInvalidBusinessName;

  /// No description provided for @dr_maybeLater.
  ///
  /// In en, this message translates to:
  /// **'May be Later'**
  String get dr_maybeLater;

  /// No description provided for @sd_verifyViaAbsher.
  ///
  /// In en, this message translates to:
  /// **'Verify via Absher'**
  String get sd_verifyViaAbsher;

  /// No description provided for @sd_phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get sd_phoneNumber;

  /// No description provided for @sd_senderName.
  ///
  /// In en, this message translates to:
  /// **'Sender Name'**
  String get sd_senderName;

  /// No description provided for @dr_contactPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Contact Phone Number'**
  String get dr_contactPhoneNumber;

  /// No description provided for @dr_errTimeout.
  ///
  /// In en, this message translates to:
  /// **'Request timed out. Please try again later.'**
  String get dr_errTimeout;

  /// No description provided for @noChatAvailable.
  ///
  /// In en, this message translates to:
  /// **'No Chat Available'**
  String get noChatAvailable;

  /// No description provided for @verifyOtp.
  ///
  /// In en, this message translates to:
  /// **'Verify OTP'**
  String get verifyOtp;

  /// No description provided for @dr_phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get dr_phoneNumber;

  /// No description provided for @emptyBidding.
  ///
  /// In en, this message translates to:
  /// **'Looks like no bid has been placed yet. Please create the delivery first'**
  String get emptyBidding;

  /// No description provided for @dr_passwordChangedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Password changed successfully!'**
  String get dr_passwordChangedSuccess;

  /// No description provided for @dr_errUnexpected.
  ///
  /// In en, this message translates to:
  /// **'An unexpected error occurred. Please try again.'**
  String get dr_errUnexpected;

  /// No description provided for @sd_licensePhotoBack.
  ///
  /// In en, this message translates to:
  /// **'License Photo (Back Side)'**
  String get sd_licensePhotoBack;

  /// No description provided for @dr_didntReceiveOtpResendOtp.
  ///
  /// In en, this message translates to:
  /// **'Didn\'t receive OTP? Resend OTP'**
  String get dr_didntReceiveOtpResendOtp;

  /// No description provided for @noInternetSubTitle.
  ///
  /// In en, this message translates to:
  /// **'You are currently offline. Please check your internet connection and try again.'**
  String get noInternetSubTitle;

  /// No description provided for @dr_login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get dr_login;

  /// No description provided for @sd_pickUp.
  ///
  /// In en, this message translates to:
  /// **'Pick Up'**
  String get sd_pickUp;

  /// No description provided for @selectLanguage.
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get selectLanguage;

  /// No description provided for @sd_privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get sd_privacyPolicy;

  /// No description provided for @seconds.
  ///
  /// In en, this message translates to:
  /// **'seconds'**
  String get seconds;

  /// No description provided for @dr_forgotpass.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password?'**
  String get dr_forgotpass;

  /// No description provided for @sd_chatNotificationsDesc.
  ///
  /// In en, this message translates to:
  /// **'Receive notifications when a new message arrives.'**
  String get sd_chatNotificationsDesc;

  /// No description provided for @dr_bookings.
  ///
  /// In en, this message translates to:
  /// **'Bookings'**
  String get dr_bookings;

  /// No description provided for @iAlreadyHaveAnAccount.
  ///
  /// In en, this message translates to:
  /// **'I already have an account?'**
  String get iAlreadyHaveAnAccount;

  /// No description provided for @sd_chooseAnOption.
  ///
  /// In en, this message translates to:
  /// **'Choose an option'**
  String get sd_chooseAnOption;

  /// No description provided for @dr_arrivedAtPickup.
  ///
  /// In en, this message translates to:
  /// **'Arrived at Pickup Location'**
  String get dr_arrivedAtPickup;

  /// No description provided for @sd_success.
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get sd_success;

  /// No description provided for @sd_errUnexpectedFormat.
  ///
  /// In en, this message translates to:
  /// **'Unexpected format error.'**
  String get sd_errUnexpectedFormat;

  /// No description provided for @dr_enableLocationDescription.
  ///
  /// In en, this message translates to:
  /// **'To enable location, show we will know your location.'**
  String get dr_enableLocationDescription;

  /// No description provided for @vehicleType.
  ///
  /// In en, this message translates to:
  /// **'Vehicle Type'**
  String get vehicleType;

  /// No description provided for @vtrDateRequired.
  ///
  /// In en, this message translates to:
  /// **'Date of birth is required'**
  String get vtrDateRequired;

  /// No description provided for @pleaseUploadAtLeastOneImage.
  ///
  /// In en, this message translates to:
  /// **'Please upload at least one image'**
  String get pleaseUploadAtLeastOneImage;

  /// No description provided for @dr_accountVerificationDescription.
  ///
  /// In en, this message translates to:
  /// **'Your account is currently under verification by our team. YouÃ¢â‚¬â„¢ll receive a notification once the process is complete. Please check back later for updates.'**
  String get dr_accountVerificationDescription;

  /// No description provided for @cancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get cancelled;

  /// No description provided for @dr_logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get dr_logout;

  /// No description provided for @termsAndConditions.
  ///
  /// In en, this message translates to:
  /// **'Terms \\u0026 Conditions'**
  String get termsAndConditions;

  /// No description provided for @dr_onboardingHeading1_2.
  ///
  /// In en, this message translates to:
  /// **'Smart Trip Management'**
  String get dr_onboardingHeading1_2;

  /// No description provided for @dr_notificationsAreDisabledEnableNotificationPermissionToReceiveAlerts.
  ///
  /// In en, this message translates to:
  /// **'Notifications are disabled. Enable notification permission to receive alerts.'**
  String
  get dr_notificationsAreDisabledEnableNotificationPermissionToReceiveAlerts;

  /// No description provided for @sd_enterYourName.
  ///
  /// In en, this message translates to:
  /// **'Enter your name'**
  String get sd_enterYourName;

  /// No description provided for @sd_noCompletedTripsFound.
  ///
  /// In en, this message translates to:
  /// **'No Completed trips found.'**
  String get sd_noCompletedTripsFound;

  /// No description provided for @sd_subVehicleType.
  ///
  /// In en, this message translates to:
  /// **'Sub Vehicle Type'**
  String get sd_subVehicleType;

  /// No description provided for @street.
  ///
  /// In en, this message translates to:
  /// **'Street'**
  String get street;

  /// No description provided for @dr_errNoInternet.
  ///
  /// In en, this message translates to:
  /// **'No Internet Connection.'**
  String get dr_errNoInternet;

  /// No description provided for @date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  /// No description provided for @sd_youAreHere.
  ///
  /// In en, this message translates to:
  /// **'You are here'**
  String get sd_youAreHere;

  /// No description provided for @sd_errCommunication.
  ///
  /// In en, this message translates to:
  /// **'Error During Communication: '**
  String get sd_errCommunication;

  /// No description provided for @dr_createNewPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Create New Password'**
  String get dr_createNewPasswordHint;

  /// No description provided for @mealDinner.
  ///
  /// In en, this message translates to:
  /// **'Dinner'**
  String get mealDinner;

  /// No description provided for @dr_errPlatformInvalidArgument.
  ///
  /// In en, this message translates to:
  /// **'Invalid argument provided to the authentication method.'**
  String get dr_errPlatformInvalidArgument;

  /// No description provided for @sd_verifyOtp.
  ///
  /// In en, this message translates to:
  /// **'Verify OTP'**
  String get sd_verifyOtp;

  /// No description provided for @sd_vtrValidContactNo.
  ///
  /// In en, this message translates to:
  /// **'Please enter valid contact no'**
  String get sd_vtrValidContactNo;

  /// No description provided for @chat.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get chat;

  /// No description provided for @sd_enterVehicleInsuranceNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter vehicle insurance number'**
  String get sd_enterVehicleInsuranceNumber;

  /// No description provided for @dr_chat.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get dr_chat;

  /// No description provided for @noOrdersFound.
  ///
  /// In en, this message translates to:
  /// **'No Orders Found'**
  String get noOrdersFound;

  /// No description provided for @errInvalidCreditCardFormat.
  ///
  /// In en, this message translates to:
  /// **'Invalid credit card format.'**
  String get errInvalidCreditCardFormat;

  /// No description provided for @noKeepIt.
  ///
  /// In en, this message translates to:
  /// **'No, Keep it'**
  String get noKeepIt;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @vtrEnterBusinessName.
  ///
  /// In en, this message translates to:
  /// **'Please enter business name'**
  String get vtrEnterBusinessName;

  /// No description provided for @electronics.
  ///
  /// In en, this message translates to:
  /// **'Electronics'**
  String get electronics;

  /// No description provided for @sd_password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get sd_password;

  /// No description provided for @sd_offline.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get sd_offline;

  /// No description provided for @driverBids.
  ///
  /// In en, this message translates to:
  /// **'Driver Bids'**
  String get driverBids;

  /// No description provided for @helpSupport.
  ///
  /// In en, this message translates to:
  /// **'Help \\u0026 Support'**
  String get helpSupport;

  /// No description provided for @dr_arrived.
  ///
  /// In en, this message translates to:
  /// **'Arrived'**
  String get dr_arrived;

  /// No description provided for @dr_logoutConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to logout?'**
  String get dr_logoutConfirm;

  /// No description provided for @mealLunch.
  ///
  /// In en, this message translates to:
  /// **'Lunch'**
  String get mealLunch;

  /// No description provided for @city.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get city;

  /// No description provided for @dr_errInvalidPhoneFormat.
  ///
  /// In en, this message translates to:
  /// **'The provided phone number format is invalid. Please enter a valid number.'**
  String get dr_errInvalidPhoneFormat;

  /// No description provided for @feedbackQuestion1.
  ///
  /// In en, this message translates to:
  /// **'Q1: How satisfied are you with your overall experience using the App?'**
  String get feedbackQuestion1;

  /// No description provided for @dr_locationPermissionRequired.
  ///
  /// In en, this message translates to:
  /// **'Location permission is required to continue.'**
  String get dr_locationPermissionRequired;

  /// No description provided for @sd_failedToRequestLocationPermission.
  ///
  /// In en, this message translates to:
  /// **'Failed to request location permission.'**
  String get sd_failedToRequestLocationPermission;

  /// No description provided for @dr_attachDocs.
  ///
  /// In en, this message translates to:
  /// **'Attach Documents'**
  String get dr_attachDocs;

  /// No description provided for @sd_otpVerification.
  ///
  /// In en, this message translates to:
  /// **'OTP Verification'**
  String get sd_otpVerification;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Log Out'**
  String get logout;

  /// No description provided for @otpVerificationDescription.
  ///
  /// In en, this message translates to:
  /// **'Enter the 4-digit code sent to your phone number ending with '**
  String get otpVerificationDescription;

  /// No description provided for @hi.
  ///
  /// In en, this message translates to:
  /// **'Hi'**
  String get hi;

  /// No description provided for @sd_email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get sd_email;

  /// No description provided for @sd_errUserNotFound.
  ///
  /// In en, this message translates to:
  /// **'User not found.'**
  String get sd_errUserNotFound;

  /// No description provided for @dr_receiverName.
  ///
  /// In en, this message translates to:
  /// **'Receiver Name'**
  String get dr_receiverName;

  /// No description provided for @dr_validationenteremail.
  ///
  /// In en, this message translates to:
  /// **'Please enter your email address'**
  String get dr_validationenteremail;

  /// No description provided for @dr_onboardingDesc1.
  ///
  /// In en, this message translates to:
  /// **'Sign up quickly with phone or email, complete your KYC with Absher verification to ensure compliance and get approved for trips.'**
  String get dr_onboardingDesc1;

  /// No description provided for @sd_errUserDisabled.
  ///
  /// In en, this message translates to:
  /// **'This user account has been disabled.'**
  String get sd_errUserDisabled;

  /// No description provided for @sd_profileUpdatedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Profile Updated successfully!'**
  String get sd_profileUpdatedSuccessfully;

  /// No description provided for @dr_saveAddresses.
  ///
  /// In en, this message translates to:
  /// **'Save Addresses'**
  String get dr_saveAddresses;

  /// No description provided for @sd_pressAgainToExit.
  ///
  /// In en, this message translates to:
  /// **'Press again to exit'**
  String get sd_pressAgainToExit;

  /// No description provided for @deliveryProductDescription.
  ///
  /// In en, this message translates to:
  /// **'Delivery Product Description'**
  String get deliveryProductDescription;

  /// No description provided for @dr_otpVerification.
  ///
  /// In en, this message translates to:
  /// **'OTP Verification'**
  String get dr_otpVerification;

  /// No description provided for @sd_enterYourConfirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter your confirm password'**
  String get sd_enterYourConfirmPassword;

  /// No description provided for @sd_vtrOtpNumbers.
  ///
  /// In en, this message translates to:
  /// **'OTP must contain only numbers'**
  String get sd_vtrOtpNumbers;

  /// No description provided for @vtrPostCodeRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter post code'**
  String get vtrPostCodeRequired;

  /// No description provided for @enterContactPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter phone number'**
  String get enterContactPhoneNumber;

  /// No description provided for @dr_attention.
  ///
  /// In en, this message translates to:
  /// **'Attention!'**
  String get dr_attention;

  /// No description provided for @sd_orderType.
  ///
  /// In en, this message translates to:
  /// **'Order Type'**
  String get sd_orderType;

  /// No description provided for @dr_tripCompleted.
  ///
  /// In en, this message translates to:
  /// **'Trip Completed Successfully!'**
  String get dr_tripCompleted;

  /// No description provided for @bidPrice.
  ///
  /// In en, this message translates to:
  /// **'Bid Price'**
  String get bidPrice;

  /// No description provided for @myProduct.
  ///
  /// In en, this message translates to:
  /// **'My Product'**
  String get myProduct;

  /// No description provided for @allProducts.
  ///
  /// In en, this message translates to:
  /// **'All Products'**
  String get allProducts;

  /// No description provided for @sd_vtrPasswordLowercase.
  ///
  /// In en, this message translates to:
  /// **'Password must contain at least one lowercase letter'**
  String get sd_vtrPasswordLowercase;

  /// No description provided for @sd_bookingDetail.
  ///
  /// In en, this message translates to:
  /// **'Booking Detail'**
  String get sd_bookingDetail;

  /// No description provided for @chatting.
  ///
  /// In en, this message translates to:
  /// **'Chatting'**
  String get chatting;

  /// No description provided for @dr_noTripFound.
  ///
  /// In en, this message translates to:
  /// **'No Trip Found'**
  String get dr_noTripFound;

  /// No description provided for @pickUpTime.
  ///
  /// In en, this message translates to:
  /// **'Pick-Up Time'**
  String get pickUpTime;

  /// No description provided for @customerChat.
  ///
  /// In en, this message translates to:
  /// **'Customer Chat'**
  String get customerChat;

  /// No description provided for @dr_validationenterpassword.
  ///
  /// In en, this message translates to:
  /// **'Please enter your password'**
  String get dr_validationenterpassword;

  /// No description provided for @dr_locationPermissionNotGranted.
  ///
  /// In en, this message translates to:
  /// **'Location permission not granted'**
  String get dr_locationPermissionNotGranted;

  /// No description provided for @sd_areYouSureChangeLanguage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to change the language?'**
  String get sd_areYouSureChangeLanguage;

  /// No description provided for @sd_errInvalidRequest.
  ///
  /// In en, this message translates to:
  /// **'Invalid request.'**
  String get sd_errInvalidRequest;

  /// No description provided for @vatRegistrationNumber.
  ///
  /// In en, this message translates to:
  /// **'VAT registration number'**
  String get vatRegistrationNumber;

  /// No description provided for @dr_supportAndLegal.
  ///
  /// In en, this message translates to:
  /// **'Support & Legal'**
  String get dr_supportAndLegal;

  /// No description provided for @vtrEnterNationalId.
  ///
  /// In en, this message translates to:
  /// **'Please enter national ID'**
  String get vtrEnterNationalId;

  /// No description provided for @lengthXWidthXHeight.
  ///
  /// In en, this message translates to:
  /// **'Length X Width X Height'**
  String get lengthXWidthXHeight;

  /// No description provided for @dateOfBirth.
  ///
  /// In en, this message translates to:
  /// **'Date of Birth'**
  String get dateOfBirth;

  /// No description provided for @sd_pleaseEnterAValid4DigitOtp.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid 4 digit OTP'**
  String get sd_pleaseEnterAValid4DigitOtp;

  /// No description provided for @sd_supportAndLegal.
  ///
  /// In en, this message translates to:
  /// **'Support & Legal'**
  String get sd_supportAndLegal;

  /// No description provided for @dr_errInternalServer.
  ///
  /// In en, this message translates to:
  /// **'Internal server error. Please try again later.'**
  String get dr_errInternalServer;

  /// No description provided for @enterStreet.
  ///
  /// In en, this message translates to:
  /// **'Enter Street'**
  String get enterStreet;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @vtrFieldRequired.
  ///
  /// In en, this message translates to:
  /// **'Required field'**
  String get vtrFieldRequired;

  /// No description provided for @dr_gallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get dr_gallery;

  /// No description provided for @sd_otpVerificationDescription.
  ///
  /// In en, this message translates to:
  /// **'Enter the 4-digit code sent to your phone number ending with '**
  String get sd_otpVerificationDescription;

  /// No description provided for @time.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get time;

  /// No description provided for @dr_deliveryProductDescription.
  ///
  /// In en, this message translates to:
  /// **'Delivery Product Description'**
  String get dr_deliveryProductDescription;

  /// No description provided for @dr_yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get dr_yes;

  /// No description provided for @helpFeedback.
  ///
  /// In en, this message translates to:
  /// **'Help \\u0026 Feedback'**
  String get helpFeedback;

  /// No description provided for @sd_pleaseEnterABidAmount.
  ///
  /// In en, this message translates to:
  /// **'Please enter a bid amount'**
  String get sd_pleaseEnterABidAmount;

  /// No description provided for @nutritionSubHeading.
  ///
  /// In en, this message translates to:
  /// **'Optimise your nutrition and hydration for a healthier you.'**
  String get nutritionSubHeading;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active;

  /// No description provided for @myAvailableBalance.
  ///
  /// In en, this message translates to:
  /// **'My Available Balance'**
  String get myAvailableBalance;

  /// No description provided for @dr_goToBookings.
  ///
  /// In en, this message translates to:
  /// **'Go to Bookings'**
  String get dr_goToBookings;

  /// No description provided for @sd_addImage.
  ///
  /// In en, this message translates to:
  /// **'Add Image'**
  String get sd_addImage;

  /// No description provided for @sd_no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get sd_no;

  /// No description provided for @productID.
  ///
  /// In en, this message translates to:
  /// **'Product ID'**
  String get productID;

  /// No description provided for @productPrice.
  ///
  /// In en, this message translates to:
  /// **'Product Price'**
  String get productPrice;

  /// No description provided for @dr_validationconfirmpassword.
  ///
  /// In en, this message translates to:
  /// **'Please confirm your password'**
  String get dr_validationconfirmpassword;

  /// No description provided for @sd_confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get sd_confirmPassword;

  /// No description provided for @sd_pending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get sd_pending;

  /// No description provided for @completedOrders.
  ///
  /// In en, this message translates to:
  /// **'Completed Orders'**
  String get completedOrders;

  /// No description provided for @experience.
  ///
  /// In en, this message translates to:
  /// **'Experience'**
  String get experience;

  /// No description provided for @sd_noDataFound.
  ///
  /// In en, this message translates to:
  /// **'No Data Found!'**
  String get sd_noDataFound;

  /// No description provided for @vtrEnterFullName.
  ///
  /// In en, this message translates to:
  /// **'Please enter your full name'**
  String get vtrEnterFullName;

  /// No description provided for @sd_onboardingDesc2.
  ///
  /// In en, this message translates to:
  /// **'Review available trips, bid your price, and manage multiple drop points with real-time navigation and status updates.'**
  String get sd_onboardingDesc2;

  /// No description provided for @sd_notification.
  ///
  /// In en, this message translates to:
  /// **'Notification'**
  String get sd_notification;

  /// No description provided for @signup.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get signup;

  /// No description provided for @enterSenderPhone.
  ///
  /// In en, this message translates to:
  /// **'Enter Sender\\u0027s Phone'**
  String get enterSenderPhone;

  /// No description provided for @sd_enterConfirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter your confirm password'**
  String get sd_enterConfirmPassword;

  /// No description provided for @sd_errEmailInUse.
  ///
  /// In en, this message translates to:
  /// **'Email is already in use.'**
  String get sd_errEmailInUse;

  /// No description provided for @sd_bidPlaced.
  ///
  /// In en, this message translates to:
  /// **'Bid Placed'**
  String get sd_bidPlaced;

  /// No description provided for @vtrMsgRequired.
  ///
  /// In en, this message translates to:
  /// **'Message is required'**
  String get vtrMsgRequired;

  /// No description provided for @vtrPasswordNumber.
  ///
  /// In en, this message translates to:
  /// **'Password must contain at least one number'**
  String get vtrPasswordNumber;

  /// No description provided for @totalDelivery.
  ///
  /// In en, this message translates to:
  /// **'Total Delivery'**
  String get totalDelivery;

  /// No description provided for @businessInformation.
  ///
  /// In en, this message translates to:
  /// **'Business Information'**
  String get businessInformation;

  /// No description provided for @biddingEnded.
  ///
  /// In en, this message translates to:
  /// **'Bidding Ended'**
  String get biddingEnded;

  /// No description provided for @realTimeOrderTracking.
  ///
  /// In en, this message translates to:
  /// **'Real-time order tracking'**
  String get realTimeOrderTracking;

  /// No description provided for @errInvalidUrlFormat.
  ///
  /// In en, this message translates to:
  /// **'Invalid URL format.'**
  String get errInvalidUrlFormat;

  /// No description provided for @bookYour.
  ///
  /// In en, this message translates to:
  /// **'Book Your'**
  String get bookYour;

  /// No description provided for @sd_arrivedAtPickup.
  ///
  /// In en, this message translates to:
  /// **'Arrived at Pickup Location'**
  String get sd_arrivedAtPickup;

  /// No description provided for @totalPrice.
  ///
  /// In en, this message translates to:
  /// **'Total Price'**
  String get totalPrice;

  /// No description provided for @sd_uploadLicensePhoto.
  ///
  /// In en, this message translates to:
  /// **'Upload License Photo'**
  String get sd_uploadLicensePhoto;

  /// No description provided for @totalProduct.
  ///
  /// In en, this message translates to:
  /// **'Total Product'**
  String get totalProduct;

  /// No description provided for @sd_earning.
  ///
  /// In en, this message translates to:
  /// **'Earning'**
  String get sd_earning;

  /// No description provided for @dr_getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get dr_getStarted;

  /// No description provided for @transaction.
  ///
  /// In en, this message translates to:
  /// **'Transaction'**
  String get transaction;

  /// No description provided for @sd_enterContactNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter Your Contact Number'**
  String get sd_enterContactNumber;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @sd_acceptTerms.
  ///
  /// In en, this message translates to:
  /// **'Please accept the terms and conditions'**
  String get sd_acceptTerms;

  /// No description provided for @dr_lengthWidthHeight.
  ///
  /// In en, this message translates to:
  /// **'Length x Width x Height'**
  String get dr_lengthWidthHeight;

  /// No description provided for @enterDescription.
  ///
  /// In en, this message translates to:
  /// **'Enter Description'**
  String get enterDescription;

  /// No description provided for @feedbackQuestion5.
  ///
  /// In en, this message translates to:
  /// **'Q5: Additional comments or suggestions.'**
  String get feedbackQuestion5;

  /// No description provided for @sd_addBid.
  ///
  /// In en, this message translates to:
  /// **'Add Bid'**
  String get sd_addBid;

  /// No description provided for @vtrPasswordLowercase.
  ///
  /// In en, this message translates to:
  /// **'Password must contain at least one lowercase letter'**
  String get vtrPasswordLowercase;

  /// No description provided for @sd_totalBids.
  ///
  /// In en, this message translates to:
  /// **'Total Bids'**
  String get sd_totalBids;

  /// No description provided for @vtrUploadOneImage.
  ///
  /// In en, this message translates to:
  /// **'Please upload at least one image'**
  String get vtrUploadOneImage;

  /// No description provided for @sd_locationPermissionRequired.
  ///
  /// In en, this message translates to:
  /// **'Location permission is required to continue.'**
  String get sd_locationPermissionRequired;

  /// No description provided for @enterBusinessEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter Business Email'**
  String get enterBusinessEmail;

  /// No description provided for @dr_q5Comments.
  ///
  /// In en, this message translates to:
  /// **'Q5: Additional comments or suggestions.'**
  String get dr_q5Comments;

  /// No description provided for @sd_yourAccountIsCurrentlyUnderVerificationByOurTeamyouLlReceiveANotificationOnceTheProcessIsCompletePleaseCheckBackLaterForUpdates.
  ///
  /// In en, this message translates to:
  /// **'Your account is currently under verification by our team. YouÃ¢â‚¬â„¢ll receive a notification once the process is complete. Please check back later for updates.'**
  String
  get sd_yourAccountIsCurrentlyUnderVerificationByOurTeamyouLlReceiveANotificationOnceTheProcessIsCompletePleaseCheckBackLaterForUpdates;

  /// No description provided for @sd_errWrongPassword.
  ///
  /// In en, this message translates to:
  /// **'Incorrect password.'**
  String get sd_errWrongPassword;

  /// No description provided for @sd_customer.
  ///
  /// In en, this message translates to:
  /// **'Customer'**
  String get sd_customer;

  /// No description provided for @dr_enterYourEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter your email'**
  String get dr_enterYourEmail;

  /// No description provided for @dr_you.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get dr_you;

  /// No description provided for @dr_errInvalidNumericFormat.
  ///
  /// In en, this message translates to:
  /// **'The input should be a valid numeric format.'**
  String get dr_errInvalidNumericFormat;

  /// No description provided for @sd_editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get sd_editProfile;

  /// No description provided for @sd_totalDistance.
  ///
  /// In en, this message translates to:
  /// **'Total Distance'**
  String get sd_totalDistance;

  /// No description provided for @sd_pleaseEnterValidOtp.
  ///
  /// In en, this message translates to:
  /// **'Please enter valid OTP'**
  String get sd_pleaseEnterValidOtp;

  /// No description provided for @dashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get dashboard;

  /// No description provided for @dr_chatNotifications.
  ///
  /// In en, this message translates to:
  /// **'Chat Notifications'**
  String get dr_chatNotifications;

  /// No description provided for @dr_onboardingDesc3.
  ///
  /// In en, this message translates to:
  /// **'Start trips and confirm deliveries securely with OTPs. Capture parcel photos for proof at pickup and delivery to keep everything transparent.'**
  String get dr_onboardingDesc3;

  /// No description provided for @sd_myProfile.
  ///
  /// In en, this message translates to:
  /// **'My Profile'**
  String get sd_myProfile;

  /// No description provided for @dr_errInvalidEmail.
  ///
  /// In en, this message translates to:
  /// **'The email address is invalid.'**
  String get dr_errInvalidEmail;

  /// No description provided for @sd_selectLanguage.
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get sd_selectLanguage;

  /// No description provided for @loremIpsumTitle.
  ///
  /// In en, this message translates to:
  /// **'Lorem ipsum dolor sit amet consectetur.'**
  String get loremIpsumTitle;

  /// No description provided for @dr_validationpasswordlowercase.
  ///
  /// In en, this message translates to:
  /// **'Password must contain at least one lowercase letter'**
  String get dr_validationpasswordlowercase;

  /// No description provided for @sd_selectTheTypeOfEmergencyYoureFacingOurTeamWillBeNotifiedImmediatelyAndProvideAssistance.
  ///
  /// In en, this message translates to:
  /// **'Select the type of emergency you\'re facing. Our team will be notified immediately and provide assistance.'**
  String
  get sd_selectTheTypeOfEmergencyYoureFacingOurTeamWillBeNotifiedImmediatelyAndProvideAssistance;

  /// No description provided for @errPlatformUidExists.
  ///
  /// In en, this message translates to:
  /// **'User ID already exists.'**
  String get errPlatformUidExists;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get deleteAccount;

  /// No description provided for @seller.
  ///
  /// In en, this message translates to:
  /// **'Seller'**
  String get seller;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @sd_howCanWeHelpYou.
  ///
  /// In en, this message translates to:
  /// **'How can we help you ?'**
  String get sd_howCanWeHelpYou;

  /// No description provided for @sd_forgotOtpVerification.
  ///
  /// In en, this message translates to:
  /// **'OTP Verification'**
  String get sd_forgotOtpVerification;

  /// No description provided for @chatNotificationDescription.
  ///
  /// In en, this message translates to:
  /// **'Receive notifications when a new message arrives.'**
  String get chatNotificationDescription;

  /// No description provided for @dr_errInvalidInput.
  ///
  /// In en, this message translates to:
  /// **'Invalid Input'**
  String get dr_errInvalidInput;

  /// No description provided for @sd_earningScreen.
  ///
  /// In en, this message translates to:
  /// **'Earning Screen'**
  String get sd_earningScreen;

  /// No description provided for @dr_success.
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get dr_success;

  /// No description provided for @dr_setting.
  ///
  /// In en, this message translates to:
  /// **'Setting'**
  String get dr_setting;

  /// No description provided for @sd_hi.
  ///
  /// In en, this message translates to:
  /// **'Hi'**
  String get sd_hi;

  /// No description provided for @createBid.
  ///
  /// In en, this message translates to:
  /// **'Create Bid'**
  String get createBid;

  /// No description provided for @changeLanguage.
  ///
  /// In en, this message translates to:
  /// **'Change Language'**
  String get changeLanguage;

  /// No description provided for @enterWeightOfPackageInKgs.
  ///
  /// In en, this message translates to:
  /// **'Enter weight of package in kgs'**
  String get enterWeightOfPackageInKgs;

  /// No description provided for @dr_q2ChatHelpful.
  ///
  /// In en, this message translates to:
  /// **'Q2: Did you find the chat feature helpful for communication?'**
  String get dr_q2ChatHelpful;

  /// No description provided for @confirmpassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmpassword;

  /// No description provided for @sd_errInvalidInput.
  ///
  /// In en, this message translates to:
  /// **'Invalid Input: '**
  String get sd_errInvalidInput;

  /// No description provided for @sd_vtrPasswordNumber.
  ///
  /// In en, this message translates to:
  /// **'Password must contain at least one number'**
  String get sd_vtrPasswordNumber;

  /// No description provided for @fullname.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get fullname;

  /// No description provided for @dr_forgetDescription.
  ///
  /// In en, this message translates to:
  /// **'We\'ve got you covered. Enter your registered email to reset your password. We will send an OTP code to your email for the next steps.'**
  String get dr_forgetDescription;

  /// No description provided for @sd_enterUserFullName.
  ///
  /// In en, this message translates to:
  /// **'Enter user full name'**
  String get sd_enterUserFullName;

  /// No description provided for @sd_noInternetMessage.
  ///
  /// In en, this message translates to:
  /// **'You are currently offline. Please check your internet connection and try again.'**
  String get sd_noInternetMessage;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @sd_selectAnOption.
  ///
  /// In en, this message translates to:
  /// **'Select an option'**
  String get sd_selectAnOption;

  /// No description provided for @sd_availableJobs.
  ///
  /// In en, this message translates to:
  /// **'Available Jobs'**
  String get sd_availableJobs;

  /// No description provided for @sd_errInvalidDateFormat.
  ///
  /// In en, this message translates to:
  /// **'Invalid date format.'**
  String get sd_errInvalidDateFormat;

  /// No description provided for @errPlatformSessionExpired.
  ///
  /// In en, this message translates to:
  /// **'Session expired. Please login again.'**
  String get errPlatformSessionExpired;

  /// No description provided for @vtrPasswordUppercase.
  ///
  /// In en, this message translates to:
  /// **'Password must contain at least one uppercase letter'**
  String get vtrPasswordUppercase;

  /// No description provided for @errUserNotFound.
  ///
  /// In en, this message translates to:
  /// **'Invalid login details. User not found.'**
  String get errUserNotFound;

  /// No description provided for @dr_createPassword.
  ///
  /// In en, this message translates to:
  /// **'Create Password'**
  String get dr_createPassword;

  /// No description provided for @forgotOtpVerification.
  ///
  /// In en, this message translates to:
  /// **'Forgot Otp Verification'**
  String get forgotOtpVerification;

  /// No description provided for @thisCategory.
  ///
  /// In en, this message translates to:
  /// **'this category'**
  String get thisCategory;

  /// No description provided for @selectAnOption.
  ///
  /// In en, this message translates to:
  /// **'Select an option'**
  String get selectAnOption;

  /// No description provided for @dr_chatNotificationsDesc.
  ///
  /// In en, this message translates to:
  /// **'Receive notifications when a new message arrives.'**
  String get dr_chatNotificationsDesc;

  /// No description provided for @totalDeliveries.
  ///
  /// In en, this message translates to:
  /// **'Total Deliveries'**
  String get totalDeliveries;

  /// No description provided for @sd_enableLocation.
  ///
  /// In en, this message translates to:
  /// **'Enable Location'**
  String get sd_enableLocation;

  /// No description provided for @sd_tripDetailNotFound.
  ///
  /// In en, this message translates to:
  /// **'Trip Detail Not Found'**
  String get sd_tripDetailNotFound;

  /// No description provided for @vtrInvalidNationalId.
  ///
  /// In en, this message translates to:
  /// **'Invalid National ID'**
  String get vtrInvalidNationalId;

  /// No description provided for @dr_pickUpOtpInstruction.
  ///
  /// In en, this message translates to:
  /// **'Please enter the 4 digit OTP sent to the senderÃ¢â‚¬â„¢s mobile number'**
  String get dr_pickUpOtpInstruction;

  /// No description provided for @dr_noTripFoundDescription.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have any trips yet.'**
  String get dr_noTripFoundDescription;

  /// No description provided for @dr_unknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get dr_unknown;

  /// No description provided for @sd_vehicleBreakdown.
  ///
  /// In en, this message translates to:
  /// **'Vehicle Breakdown'**
  String get sd_vehicleBreakdown;

  /// No description provided for @aboutThisItem.
  ///
  /// In en, this message translates to:
  /// **'About this item'**
  String get aboutThisItem;

  /// No description provided for @dr_enterYourConfirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter your confirm password'**
  String get dr_enterYourConfirmPassword;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @dr_editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get dr_editProfile;

  /// No description provided for @heyCanYouGiveMeMoreInformation.
  ///
  /// In en, this message translates to:
  /// **'Hey can you give me more information'**
  String get heyCanYouGiveMeMoreInformation;

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// No description provided for @sd_camera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get sd_camera;

  /// No description provided for @sd_seconds.
  ///
  /// In en, this message translates to:
  /// **'seconds'**
  String get sd_seconds;

  /// No description provided for @sd_tripIdNotFound.
  ///
  /// In en, this message translates to:
  /// **'Trip ID not found'**
  String get sd_tripIdNotFound;

  /// No description provided for @you.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get you;

  /// No description provided for @locationNotFound.
  ///
  /// In en, this message translates to:
  /// **'Location Not Found'**
  String get locationNotFound;

  /// No description provided for @shareYourFeedback.
  ///
  /// In en, this message translates to:
  /// **'Share Your Feedback'**
  String get shareYourFeedback;

  /// No description provided for @sd_receiverNumber.
  ///
  /// In en, this message translates to:
  /// **'Receiver Number'**
  String get sd_receiverNumber;

  /// No description provided for @noBannersAvailable.
  ///
  /// In en, this message translates to:
  /// **'No banners available'**
  String get noBannersAvailable;

  /// No description provided for @sd_errNoInternet.
  ///
  /// In en, this message translates to:
  /// **'No internet connection.'**
  String get sd_errNoInternet;

  /// No description provided for @sd_arrived.
  ///
  /// In en, this message translates to:
  /// **'Arrived'**
  String get sd_arrived;

  /// No description provided for @oilRage.
  ///
  /// In en, this message translates to:
  /// **'Oil Rage'**
  String get oilRage;

  /// No description provided for @dr_enterContactPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter contact phone number'**
  String get dr_enterContactPhoneNumber;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get editProfile;

  /// No description provided for @sd_returnToHome.
  ///
  /// In en, this message translates to:
  /// **'Return to Home'**
  String get sd_returnToHome;

  /// No description provided for @dr_feedback.
  ///
  /// In en, this message translates to:
  /// **'Feedback'**
  String get dr_feedback;

  /// No description provided for @dr_errPlatformOperationNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'The sign-in provider is disabled for your Firebase project.'**
  String get dr_errPlatformOperationNotAllowed;

  /// No description provided for @sd_arrivedAtDrop.
  ///
  /// In en, this message translates to:
  /// **'Arrived at Delivery Location'**
  String get sd_arrivedAtDrop;

  /// No description provided for @passwordCreatedSuccessfullyLoginAgain.
  ///
  /// In en, this message translates to:
  /// **'Password created successfully login again'**
  String get passwordCreatedSuccessfullyLoginAgain;

  /// No description provided for @sd_tripCompletedDesc.
  ///
  /// In en, this message translates to:
  /// **'Your effort is greatly appreciated! The cargo has reached its destination.'**
  String get sd_tripCompletedDesc;

  /// No description provided for @sd_loading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get sd_loading;

  /// No description provided for @vtrOtpLength.
  ///
  /// In en, this message translates to:
  /// **'OTP must be 4 digits'**
  String get vtrOtpLength;

  /// No description provided for @sd_yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get sd_yes;

  /// No description provided for @categories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get categories;

  /// No description provided for @uploadImage.
  ///
  /// In en, this message translates to:
  /// **'Upload Image'**
  String get uploadImage;

  /// No description provided for @sd_vtrEnterFullName.
  ///
  /// In en, this message translates to:
  /// **'Please enter your full name'**
  String get sd_vtrEnterFullName;

  /// No description provided for @dr_dropoff.
  ///
  /// In en, this message translates to:
  /// **'Drop-Off'**
  String get dr_dropoff;

  /// No description provided for @getStart.
  ///
  /// In en, this message translates to:
  /// **'Get Start'**
  String get getStart;

  /// No description provided for @dr_error.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get dr_error;

  /// No description provided for @joinSellerTitle.
  ///
  /// In en, this message translates to:
  /// **'Join as a Seller and Start Selling Your Products Today!'**
  String get joinSellerTitle;

  /// No description provided for @dr_errEmailInUse.
  ///
  /// In en, this message translates to:
  /// **'The email address is already in use by another account.'**
  String get dr_errEmailInUse;

  /// No description provided for @sd_currentPassword.
  ///
  /// In en, this message translates to:
  /// **'Current Password'**
  String get sd_currentPassword;

  /// No description provided for @dr_submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get dr_submit;

  /// No description provided for @capacity.
  ///
  /// In en, this message translates to:
  /// **'Capacity'**
  String get capacity;

  /// No description provided for @pickUpDate.
  ///
  /// In en, this message translates to:
  /// **'Pick-Up Date'**
  String get pickUpDate;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @sd_vtrInvalidContact.
  ///
  /// In en, this message translates to:
  /// **'Invalid contact number.'**
  String get sd_vtrInvalidContact;

  /// No description provided for @dr_appTitle.
  ///
  /// In en, this message translates to:
  /// **'Seer Driver'**
  String get dr_appTitle;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'Ok'**
  String get ok;

  /// No description provided for @maximumWeightIs50000kg.
  ///
  /// In en, this message translates to:
  /// **'Maximum weight is 50,000 kg'**
  String get maximumWeightIs50000kg;

  /// No description provided for @deleteProduct.
  ///
  /// In en, this message translates to:
  /// **'Delete Product'**
  String get deleteProduct;

  /// No description provided for @select.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get select;

  /// No description provided for @vtrEnterOtp.
  ///
  /// In en, this message translates to:
  /// **'Please enter OTP'**
  String get vtrEnterOtp;

  /// No description provided for @businessEmail.
  ///
  /// In en, this message translates to:
  /// **'Business Email'**
  String get businessEmail;

  /// No description provided for @packageDimensions.
  ///
  /// In en, this message translates to:
  /// **'Package Dimensions'**
  String get packageDimensions;

  /// No description provided for @pleaseAddProductDetails.
  ///
  /// In en, this message translates to:
  /// **'Please add product details'**
  String get pleaseAddProductDetails;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStarted;

  /// No description provided for @forgotpass.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password ?'**
  String get forgotpass;

  /// No description provided for @cm.
  ///
  /// In en, this message translates to:
  /// **'cm'**
  String get cm;

  /// No description provided for @sd_getStart.
  ///
  /// In en, this message translates to:
  /// **'Get Start'**
  String get sd_getStart;

  /// No description provided for @sd_noTripFoundDescription.
  ///
  /// In en, this message translates to:
  /// **'There are no trips available at the moment'**
  String get sd_noTripFoundDescription;

  /// No description provided for @dropOffTime.
  ///
  /// In en, this message translates to:
  /// **'Drop-Off Time'**
  String get dropOffTime;

  /// No description provided for @sd_onboardingHeading1_3.
  ///
  /// In en, this message translates to:
  /// **'Safe & Verified Deliveries'**
  String get sd_onboardingHeading1_3;

  /// No description provided for @dr_serverError.
  ///
  /// In en, this message translates to:
  /// **'Server Error'**
  String get dr_serverError;

  /// No description provided for @searchFor.
  ///
  /// In en, this message translates to:
  /// **'Search for'**
  String get searchFor;

  /// No description provided for @dr_retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get dr_retry;

  /// No description provided for @sendersPhone.
  ///
  /// In en, this message translates to:
  /// **'Sender\\u0027s Phone'**
  String get sendersPhone;

  /// No description provided for @productImages.
  ///
  /// In en, this message translates to:
  /// **'Product Images'**
  String get productImages;

  /// No description provided for @dr_validationpassworduppercase.
  ///
  /// In en, this message translates to:
  /// **'Password must contain at least one uppercase letter'**
  String get dr_validationpassworduppercase;

  /// No description provided for @dr_pleaseEnterAValid4DigitOtp.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid 4 digit OTP'**
  String get dr_pleaseEnterAValid4DigitOtp;

  /// No description provided for @dr_completed.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get dr_completed;

  /// No description provided for @sd_helpAndFeedback.
  ///
  /// In en, this message translates to:
  /// **'Help & Feedback'**
  String get sd_helpAndFeedback;

  /// No description provided for @sd_createPasswordDesc.
  ///
  /// In en, this message translates to:
  /// **'Create a strong password to secure your account. Use at least 8 characters, including uppercase letters, numbers, and special symbols.'**
  String get sd_createPasswordDesc;

  /// No description provided for @sd_startTrip.
  ///
  /// In en, this message translates to:
  /// **'Start Trip'**
  String get sd_startTrip;

  /// No description provided for @onboardingDesc2.
  ///
  /// In en, this message translates to:
  /// **'Stay informed with real-time location updates from pickup to delivery'**
  String get onboardingDesc2;

  /// No description provided for @senderName.
  ///
  /// In en, this message translates to:
  /// **'Sender Name'**
  String get senderName;

  /// No description provided for @sd_logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get sd_logout;

  /// No description provided for @dr_contactNumber.
  ///
  /// In en, this message translates to:
  /// **'Contact Number'**
  String get dr_contactNumber;

  /// No description provided for @sd_dropOff.
  ///
  /// In en, this message translates to:
  /// **'Drop Off'**
  String get sd_dropOff;

  /// No description provided for @sd_cancelTheJob.
  ///
  /// In en, this message translates to:
  /// **'Cancel the Job'**
  String get sd_cancelTheJob;

  /// No description provided for @sd_noInternetDescription.
  ///
  /// In en, this message translates to:
  /// **'Please check your internet connection and try again.'**
  String get sd_noInternetDescription;

  /// No description provided for @createYourAccount.
  ///
  /// In en, this message translates to:
  /// **'Create Your Account'**
  String get createYourAccount;

  /// No description provided for @sd_vehicleNumber.
  ///
  /// In en, this message translates to:
  /// **'Vehicle Number'**
  String get sd_vehicleNumber;

  /// No description provided for @errSignInFailed.
  ///
  /// In en, this message translates to:
  /// **'Sign-in failed. Please try again.'**
  String get errSignInFailed;

  /// No description provided for @sd_stoppedByPoliceOrAuthorities.
  ///
  /// In en, this message translates to:
  /// **'Stopped by Police or Authorities'**
  String get sd_stoppedByPoliceOrAuthorities;

  /// No description provided for @sd_vehicleInformation.
  ///
  /// In en, this message translates to:
  /// **'Vehicle Information'**
  String get sd_vehicleInformation;

  /// No description provided for @yourLocation.
  ///
  /// In en, this message translates to:
  /// **'Your Location'**
  String get yourLocation;

  /// No description provided for @keepCustomersInformed.
  ///
  /// In en, this message translates to:
  /// **'Keep customers informed with live updates.'**
  String get keepCustomersInformed;

  /// No description provided for @sd_approximateWeight.
  ///
  /// In en, this message translates to:
  /// **'Approximate Weight'**
  String get sd_approximateWeight;

  /// No description provided for @errInternalServer.
  ///
  /// In en, this message translates to:
  /// **'Internal server error. Please try again.'**
  String get errInternalServer;

  /// No description provided for @dr_okay.
  ///
  /// In en, this message translates to:
  /// **'Okay'**
  String get dr_okay;

  /// No description provided for @sd_vtrValidFullName.
  ///
  /// In en, this message translates to:
  /// **'Full name must contain only letters and spaces (2-50 characters)'**
  String get sd_vtrValidFullName;

  /// No description provided for @mustBeGreaterThan0.
  ///
  /// In en, this message translates to:
  /// **'Must be greater than 0'**
  String get mustBeGreaterThan0;

  /// No description provided for @sd_vtrPasswordSpecialChar.
  ///
  /// In en, this message translates to:
  /// **'Password must contain at least one special character'**
  String get sd_vtrPasswordSpecialChar;

  /// No description provided for @sd_writeYourMessageHere.
  ///
  /// In en, this message translates to:
  /// **'Write your message here...'**
  String get sd_writeYourMessageHere;

  /// No description provided for @sd_vtrSubVehicleTypeRequired.
  ///
  /// In en, this message translates to:
  /// **'Sub Vehicle Type is required'**
  String get sd_vtrSubVehicleTypeRequired;

  /// No description provided for @pleaseAddALocation.
  ///
  /// In en, this message translates to:
  /// **'Please add a location'**
  String get pleaseAddALocation;

  /// No description provided for @householdEssentials.
  ///
  /// In en, this message translates to:
  /// **'Household \\u0026 Essentials'**
  String get householdEssentials;

  /// No description provided for @widthIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Width is required'**
  String get widthIsRequired;

  /// No description provided for @sd_inputLimit500Chars.
  ///
  /// In en, this message translates to:
  /// **'Input should accept up to 500 characters'**
  String get sd_inputLimit500Chars;

  /// No description provided for @dr_validationpasswordspecialchar.
  ///
  /// In en, this message translates to:
  /// **'Password must contain at least one special character'**
  String get dr_validationpasswordspecialchar;

  /// No description provided for @sd_noScheduledTripsFound.
  ///
  /// In en, this message translates to:
  /// **'No Scheduled trips found.'**
  String get sd_noScheduledTripsFound;

  /// No description provided for @enterBidAmmount.
  ///
  /// In en, this message translates to:
  /// **'Enter Bid Amount'**
  String get enterBidAmmount;

  /// No description provided for @sd_routeInformation.
  ///
  /// In en, this message translates to:
  /// **'Route Information'**
  String get sd_routeInformation;

  /// No description provided for @sd_dropoffDate.
  ///
  /// In en, this message translates to:
  /// **'Drop-Off Date'**
  String get sd_dropoffDate;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @dr_senderOtpNotice.
  ///
  /// In en, this message translates to:
  /// **'Please enter the 4 digit OTP sent to the senderÃ¢â‚¬â„¢s mobile number'**
  String get dr_senderOtpNotice;

  /// No description provided for @sd_skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get sd_skip;

  /// No description provided for @sd_vehicleInsuranceNumber.
  ///
  /// In en, this message translates to:
  /// **'Vehicle Insurance Number'**
  String get sd_vehicleInsuranceNumber;

  /// No description provided for @buyNow.
  ///
  /// In en, this message translates to:
  /// **'Buy Now'**
  String get buyNow;

  /// No description provided for @dr_enterYourName.
  ///
  /// In en, this message translates to:
  /// **'Enter your name'**
  String get dr_enterYourName;

  /// No description provided for @onboardingHeading2_3.
  ///
  /// In en, this message translates to:
  /// **'Stay Connected'**
  String get onboardingHeading2_3;

  /// No description provided for @dr_enableNotifications.
  ///
  /// In en, this message translates to:
  /// **'Enable Notifications'**
  String get dr_enableNotifications;

  /// No description provided for @onboardingDesc3.
  ///
  /// In en, this message translates to:
  /// **'Chat with your driver or reach out to support directly from the app.'**
  String get onboardingDesc3;

  /// No description provided for @dr_myProfile.
  ///
  /// In en, this message translates to:
  /// **'My Profile'**
  String get dr_myProfile;

  /// No description provided for @inDelivery.
  ///
  /// In en, this message translates to:
  /// **'In Delivery'**
  String get inDelivery;

  /// No description provided for @sd_errUnauthorized.
  ///
  /// In en, this message translates to:
  /// **'Unauthorized access.'**
  String get sd_errUnauthorized;

  /// No description provided for @dr_selectAndStartDelivery.
  ///
  /// In en, this message translates to:
  /// **'Select and Start Delivery'**
  String get dr_selectAndStartDelivery;

  /// No description provided for @vtrMin10Characters.
  ///
  /// In en, this message translates to:
  /// **'Message must be at least 10 characters long'**
  String get vtrMin10Characters;

  /// No description provided for @sd_agreeWith.
  ///
  /// In en, this message translates to:
  /// **'Agree with'**
  String get sd_agreeWith;

  /// No description provided for @receiverName.
  ///
  /// In en, this message translates to:
  /// **'Receiver Name'**
  String get receiverName;

  /// No description provided for @sd_onTheWay.
  ///
  /// In en, this message translates to:
  /// **'On The Way'**
  String get sd_onTheWay;

  /// No description provided for @sd_errInvalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Invalid email address.'**
  String get sd_errInvalidEmail;

  /// No description provided for @somethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong.'**
  String get somethingWentWrong;

  /// No description provided for @dr_errQuotaExceeded.
  ///
  /// In en, this message translates to:
  /// **'Quota exceeded. Please contact support.'**
  String get dr_errQuotaExceeded;

  /// No description provided for @cancelBooking.
  ///
  /// In en, this message translates to:
  /// **'Cancel Booking'**
  String get cancelBooking;

  /// No description provided for @coreMaterial.
  ///
  /// In en, this message translates to:
  /// **'Core Material : '**
  String get coreMaterial;

  /// No description provided for @dr_forgotYourPass.
  ///
  /// In en, this message translates to:
  /// **'Forgot Your Password?'**
  String get dr_forgotYourPass;

  /// No description provided for @saveAddresses.
  ///
  /// In en, this message translates to:
  /// **'Save Addresses'**
  String get saveAddresses;

  /// No description provided for @errInvalidNumericFormat.
  ///
  /// In en, this message translates to:
  /// **'Invalid numeric format.'**
  String get errInvalidNumericFormat;

  /// No description provided for @availableVehicle.
  ///
  /// In en, this message translates to:
  /// **'Available Vehicle'**
  String get availableVehicle;

  /// No description provided for @sd_sendOtp.
  ///
  /// In en, this message translates to:
  /// **'Send OTP'**
  String get sd_sendOtp;

  /// No description provided for @dr_receiverNumber.
  ///
  /// In en, this message translates to:
  /// **'Receiver Number'**
  String get dr_receiverNumber;

  /// No description provided for @sd_termsAndConditions.
  ///
  /// In en, this message translates to:
  /// **'Terms & Conditions'**
  String get sd_termsAndConditions;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phoneNumber;

  /// No description provided for @sd_end.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get sd_end;

  /// No description provided for @sd_additionalComment.
  ///
  /// In en, this message translates to:
  /// **'Additional Comment'**
  String get sd_additionalComment;

  /// No description provided for @dr_haveAnyQuery.
  ///
  /// In en, this message translates to:
  /// **'Have any query?'**
  String get dr_haveAnyQuery;

  /// No description provided for @enterDate.
  ///
  /// In en, this message translates to:
  /// **'DD/MM/YYYY'**
  String get enterDate;

  /// No description provided for @sd_vtrPasswordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get sd_vtrPasswordsDoNotMatch;

  /// No description provided for @dr_validationpasswordlength.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters long'**
  String get dr_validationpasswordlength;

  /// No description provided for @sd_vtrVehicleInsuranceRequired.
  ///
  /// In en, this message translates to:
  /// **'Vehicle Insurance Number is required'**
  String get sd_vtrVehicleInsuranceRequired;

  /// No description provided for @sd_enterYourBidAmount.
  ///
  /// In en, this message translates to:
  /// **'Enter Your Bid Amount'**
  String get sd_enterYourBidAmount;

  /// No description provided for @sd_tripOrDeliveryDetailsMissing.
  ///
  /// In en, this message translates to:
  /// **'Trip or delivery details missing'**
  String get sd_tripOrDeliveryDetailsMissing;

  /// No description provided for @sd_createYourAccount.
  ///
  /// In en, this message translates to:
  /// **'Create Your Account'**
  String get sd_createYourAccount;

  /// No description provided for @notificationPermissionMessage.
  ///
  /// In en, this message translates to:
  /// **'Notifications are disabled. Enable notification permission to receive alerts'**
  String get notificationPermissionMessage;

  /// No description provided for @sd_maybeLater.
  ///
  /// In en, this message translates to:
  /// **'May be Later'**
  String get sd_maybeLater;

  /// No description provided for @acceptTerms.
  ///
  /// In en, this message translates to:
  /// **'Please accept the terms and conditions'**
  String get acceptTerms;

  /// No description provided for @dr_tripId.
  ///
  /// In en, this message translates to:
  /// **'Trip ID'**
  String get dr_tripId;

  /// No description provided for @size.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get size;

  /// No description provided for @licensePlateNumber.
  ///
  /// In en, this message translates to:
  /// **'License Plate Number'**
  String get licensePlateNumber;

  /// No description provided for @dr_onboardingHeading1_1.
  ///
  /// In en, this message translates to:
  /// **'Easy & Secure Registration'**
  String get dr_onboardingHeading1_1;

  /// No description provided for @welcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get welcome;

  /// No description provided for @sd_myAvailableBalance.
  ///
  /// In en, this message translates to:
  /// **'My Available Balance'**
  String get sd_myAvailableBalance;

  /// No description provided for @pleaseTryAgainLaterOrBrowseAllItems.
  ///
  /// In en, this message translates to:
  /// **'Please try again later or browse all items.'**
  String get pleaseTryAgainLaterOrBrowseAllItems;

  /// No description provided for @expired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get expired;

  /// No description provided for @dr_confirmPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get dr_confirmPasswordHint;

  /// No description provided for @dr_allNotification.
  ///
  /// In en, this message translates to:
  /// **'All Notification'**
  String get dr_allNotification;

  /// No description provided for @dr_errUserNotFound.
  ///
  /// In en, this message translates to:
  /// **'User not found.'**
  String get dr_errUserNotFound;

  /// No description provided for @faq.
  ///
  /// In en, this message translates to:
  /// **'FAQ'**
  String get faq;

  /// No description provided for @feedbackHint.
  ///
  /// In en, this message translates to:
  /// **'Input should accept up to 500 characters'**
  String get feedbackHint;

  /// No description provided for @sd_resendCodeNotice.
  ///
  /// In en, this message translates to:
  /// **'You can resend the code in 30 seconds'**
  String get sd_resendCodeNotice;

  /// No description provided for @thereisnoprodDesc.
  ///
  /// In en, this message translates to:
  /// **'There are no products in this subcategory yet.'**
  String get thereisnoprodDesc;

  /// No description provided for @errEmailInUse.
  ///
  /// In en, this message translates to:
  /// **'The email address is already registered. Please use a different email.'**
  String get errEmailInUse;

  /// No description provided for @sd_bidClosed.
  ///
  /// In en, this message translates to:
  /// **'Bid Closed'**
  String get sd_bidClosed;

  /// No description provided for @bidCloseDescription.
  ///
  /// In en, this message translates to:
  /// **'Bidding timer is over. Please create a new delivery to proceed'**
  String get bidCloseDescription;

  /// No description provided for @dr_errUnauthorized.
  ///
  /// In en, this message translates to:
  /// **'Operation not allowed. Please contact support.'**
  String get dr_errUnauthorized;

  /// No description provided for @writeYourMessageHere.
  ///
  /// In en, this message translates to:
  /// **'Write your message here...'**
  String get writeYourMessageHere;

  /// No description provided for @yourAccountIsCurrentlyUnderVerificationByOurTeamyouLlReceiveANotificationOnceTheProcessIsCompletePleaseCheckBackLaterForUpdates.
  ///
  /// In en, this message translates to:
  /// **'Your account is currently under verification by our team. YouÃ¢â‚¬â„¢ll receive a notification once the process is complete. Please check back later for updates.'**
  String
  get yourAccountIsCurrentlyUnderVerificationByOurTeamyouLlReceiveANotificationOnceTheProcessIsCompletePleaseCheckBackLaterForUpdates;

  /// No description provided for @sd_startJob.
  ///
  /// In en, this message translates to:
  /// **'Start Job'**
  String get sd_startJob;

  /// No description provided for @sd_helpSupport.
  ///
  /// In en, this message translates to:
  /// **'Help & Support'**
  String get sd_helpSupport;

  /// No description provided for @pleaseTakeAMomentToRateYourExperienceAndProvideFeedbackAboutTheDriver.
  ///
  /// In en, this message translates to:
  /// **'Please take a moment to rate your experience\\nand provide feedback about the Driver'**
  String
  get pleaseTakeAMomentToRateYourExperienceAndProvideFeedbackAboutTheDriver;

  /// No description provided for @enterYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get enterYourPassword;

  /// No description provided for @saveDetails.
  ///
  /// In en, this message translates to:
  /// **'Save Details'**
  String get saveDetails;

  /// No description provided for @dr_pleaseUploadAtLeastOneImage.
  ///
  /// In en, this message translates to:
  /// **'Please upload at least one image'**
  String get dr_pleaseUploadAtLeastOneImage;

  /// No description provided for @totalChats.
  ///
  /// In en, this message translates to:
  /// **'Total Chats'**
  String get totalChats;

  /// No description provided for @dr_pickUp.
  ///
  /// In en, this message translates to:
  /// **'Pick Up'**
  String get dr_pickUp;

  /// No description provided for @dr_dropOff.
  ///
  /// In en, this message translates to:
  /// **'Drop Off'**
  String get dr_dropOff;

  /// No description provided for @sd_pickup.
  ///
  /// In en, this message translates to:
  /// **'Pick Up'**
  String get sd_pickup;

  /// No description provided for @sd_dropoff.
  ///
  /// In en, this message translates to:
  /// **'Drop Off'**
  String get sd_dropoff;

  /// No description provided for @pressAgainToExit.
  ///
  /// In en, this message translates to:
  /// **'Press again to exit'**
  String get pressAgainToExit;

  /// No description provided for @noInternetDescription.
  ///
  /// In en, this message translates to:
  /// **'Please check your internet connection and try again'**
  String get noInternetDescription;

  /// No description provided for @selectTheTypeOfEmergencyYoureFacingOurTeamWillBeNotifiedImmediatelyAndProvideAssistance.
  ///
  /// In en, this message translates to:
  /// **'Select the type of emergency you\'re facing. Our team will be notified immediately and provide assistance.'**
  String
  get selectTheTypeOfEmergencyYoureFacingOurTeamWillBeNotifiedImmediatelyAndProvideAssistance;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en', 'ur'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'ur':
      return AppLocalizationsUr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
