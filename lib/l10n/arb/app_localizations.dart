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

  /// No description provided for @welcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome'**
  String get welcome;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @onboardingHeading1_1.
  ///
  /// In en, this message translates to:
  /// **'Reliable Booking'**
  String get onboardingHeading1_1;

  /// No description provided for @onboardingHeading1_2.
  ///
  /// In en, this message translates to:
  /// **'Real-Time Tracking'**
  String get onboardingHeading1_2;

  /// No description provided for @onboardingHeading1_3.
  ///
  /// In en, this message translates to:
  /// **'In-App Chat & Support'**
  String get onboardingHeading1_3;

  /// No description provided for @onboardingHeading2_1.
  ///
  /// In en, this message translates to:
  /// **'Book Your Delivery in Seconds'**
  String get onboardingHeading2_1;

  /// No description provided for @onboardingHeading2_2.
  ///
  /// In en, this message translates to:
  /// **'Track Every Move, Live'**
  String get onboardingHeading2_2;

  /// No description provided for @onboardingHeading2_3.
  ///
  /// In en, this message translates to:
  /// **'Stay Connected'**
  String get onboardingHeading2_3;

  /// No description provided for @logisticPartnerTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Logistic partner for seamless delivery'**
  String get logisticPartnerTitle;

  /// No description provided for @logisticPartnerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Our logistics service provides end-to-end solutions for all your shipping needs'**
  String get logisticPartnerSubtitle;

  /// No description provided for @onboardingDesc1.
  ///
  /// In en, this message translates to:
  /// **'Choose the vehicle, set your destination, and let us handle the rest.'**
  String get onboardingDesc1;

  /// No description provided for @onboardingDesc2.
  ///
  /// In en, this message translates to:
  /// **'Stay informed with real-time location updates from pickup to delivery'**
  String get onboardingDesc2;

  /// No description provided for @onboardingDesc3.
  ///
  /// In en, this message translates to:
  /// **'Chat with your driver or reach out to support directly from the app.'**
  String get onboardingDesc3;

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome Back'**
  String get welcomeBack;

  /// No description provided for @signInToContinue.
  ///
  /// In en, this message translates to:
  /// **'Sign In to continue'**
  String get signInToContinue;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @getStart.
  ///
  /// In en, this message translates to:
  /// **'Get Start'**
  String get getStart;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStarted;

  /// No description provided for @otpVerification.
  ///
  /// In en, this message translates to:
  /// **'OTP Verification'**
  String get otpVerification;

  /// No description provided for @resendOtp.
  ///
  /// In en, this message translates to:
  /// **'Resend Code'**
  String get resendOtp;

  /// No description provided for @verifyOtp.
  ///
  /// In en, this message translates to:
  /// **'Verify OTP'**
  String get verifyOtp;

  /// No description provided for @createpass.
  ///
  /// In en, this message translates to:
  /// **'Create Password'**
  String get createpass;

  /// No description provided for @changepassdesc.
  ///
  /// In en, this message translates to:
  /// **'Enter your new password'**
  String get changepassdesc;

  /// No description provided for @newpassword.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get newpassword;

  /// No description provided for @confirmpassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmpassword;

  /// No description provided for @createYourAccount.
  ///
  /// In en, this message translates to:
  /// **'Create Your Account'**
  String get createYourAccount;

  /// No description provided for @createYourAccountdesc.
  ///
  /// In en, this message translates to:
  /// **'Start booking reliable deliveries in just a few taps.'**
  String get createYourAccountdesc;

  /// No description provided for @agreeWith.
  ///
  /// In en, this message translates to:
  /// **'Agree with'**
  String get agreeWith;

  /// No description provided for @acceptTerms.
  ///
  /// In en, this message translates to:
  /// **'Please accept the terms and conditions'**
  String get acceptTerms;

  /// No description provided for @termsAndConditions.
  ///
  /// In en, this message translates to:
  /// **'Terms & Conditions'**
  String get termsAndConditions;

  /// No description provided for @iAlreadyHaveAnAccount.
  ///
  /// In en, this message translates to:
  /// **'I already have an account?'**
  String get iAlreadyHaveAnAccount;

  /// No description provided for @sendOtp.
  ///
  /// In en, this message translates to:
  /// **'Send OTP'**
  String get sendOtp;

  /// No description provided for @signup.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get signup;

  /// No description provided for @fullname.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get fullname;

  /// No description provided for @contactPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get contactPhoneNumber;

  /// No description provided for @forgotpass.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password ?'**
  String get forgotpass;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @dontHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get dontHaveAccount;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @myProfile.
  ///
  /// In en, this message translates to:
  /// **'My Profile'**
  String get myProfile;

  /// No description provided for @saveDetails.
  ///
  /// In en, this message translates to:
  /// **'Save Details'**
  String get saveDetails;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @currentPassword.
  ///
  /// In en, this message translates to:
  /// **'Current Password'**
  String get currentPassword;

  /// No description provided for @changePassword.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get changePassword;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacyPolicy;

  /// No description provided for @notification.
  ///
  /// In en, this message translates to:
  /// **'Notification'**
  String get notification;

  /// No description provided for @helpSupport.
  ///
  /// In en, this message translates to:
  /// **'Help & Support'**
  String get helpSupport;

  /// No description provided for @feedback.
  ///
  /// In en, this message translates to:
  /// **'Feedback'**
  String get feedback;

  /// No description provided for @howCanWeHelpYou.
  ///
  /// In en, this message translates to:
  /// **'How can we help you?'**
  String get howCanWeHelpYou;

  /// No description provided for @reviewBooking.
  ///
  /// In en, this message translates to:
  /// **'Review Booking'**
  String get reviewBooking;

  /// No description provided for @enterContactPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter phone number'**
  String get enterContactPhoneNumber;

  /// No description provided for @enterYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get enterYourPassword;

  /// No description provided for @enterUserFullName.
  ///
  /// In en, this message translates to:
  /// **'Enter user\'s full name'**
  String get enterUserFullName;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get editProfile;

  /// No description provided for @saveAddresses.
  ///
  /// In en, this message translates to:
  /// **'Save Addresses'**
  String get saveAddresses;

  /// No description provided for @supportLegal.
  ///
  /// In en, this message translates to:
  /// **'Support & Legal'**
  String get supportLegal;

  /// No description provided for @helpFeedback.
  ///
  /// In en, this message translates to:
  /// **'Help & Feedback'**
  String get helpFeedback;

  /// No description provided for @setting.
  ///
  /// In en, this message translates to:
  /// **'Setting'**
  String get setting;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Log Out'**
  String get logout;

  /// No description provided for @enterYourName.
  ///
  /// In en, this message translates to:
  /// **'Enter your name'**
  String get enterYourName;

  /// No description provided for @enterYourPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter your phone number'**
  String get enterYourPhoneNumber;

  /// No description provided for @enterYourEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter your email'**
  String get enterYourEmail;

  /// No description provided for @createNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Create new password'**
  String get createNewPassword;

  /// No description provided for @enterConfirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter your confirm password'**
  String get enterConfirmPassword;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @feedbackQuestion1.
  ///
  /// In en, this message translates to:
  /// **'Q1: How satisfied are you with your overall experience using the App?'**
  String get feedbackQuestion1;

  /// No description provided for @feedbackQuestion2.
  ///
  /// In en, this message translates to:
  /// **'Q2: Did you find the chat feature helpful for communication?'**
  String get feedbackQuestion2;

  /// No description provided for @feedbackQuestion3.
  ///
  /// In en, this message translates to:
  /// **'Q3: What features would you like to see added in future updates?'**
  String get feedbackQuestion3;

  /// No description provided for @feedbackQuestion4.
  ///
  /// In en, this message translates to:
  /// **'Q4: How easy was it to navigate the app?'**
  String get feedbackQuestion4;

  /// No description provided for @feedbackQuestion5.
  ///
  /// In en, this message translates to:
  /// **'Q5: Additional comments or suggestions.'**
  String get feedbackQuestion5;

  /// No description provided for @feedbackHint.
  ///
  /// In en, this message translates to:
  /// **'Input should accept up to 500 characters'**
  String get feedbackHint;

  /// No description provided for @writeUs.
  ///
  /// In en, this message translates to:
  /// **'Write Us:'**
  String get writeUs;

  /// No description provided for @haveAnyQuery.
  ///
  /// In en, this message translates to:
  /// **'Have any query?'**
  String get haveAnyQuery;

  /// No description provided for @allNotification.
  ///
  /// In en, this message translates to:
  /// **'All Notification'**
  String get allNotification;

  /// No description provided for @chatNotifications.
  ///
  /// In en, this message translates to:
  /// **'Chat Notifications'**
  String get chatNotifications;

  /// No description provided for @chatNotificationDescription.
  ///
  /// In en, this message translates to:
  /// **'Receive notifications when a new message arrives.'**
  String get chatNotificationDescription;

  /// No description provided for @loremIpsumTitle.
  ///
  /// In en, this message translates to:
  /// **'Lorem ipsum dolor sit amet consectetur.'**
  String get loremIpsumTitle;

  /// No description provided for @loremIpsumContent.
  ///
  /// In en, this message translates to:
  /// **'Lorem ipsum dolor sit amet consectetur.Tell us egestas vulputate enim risus auctor. At pellentesque integer eget aliquam molestie at tincidunt et tellus. Amet nibh massa nunc felis massa urna feugiat tincidunt pellentesque. Faucibus sapien ac tristique aliquet est. Proin imperdiet sed id nullam turpis et pretium. Magnis lacinia commodo malesuada nulla pulvinar. Et condimentum aliquam vitae commodo turpis vulputate molestie. Lacus ullamcorper elementum adipiscing amet. Mi leo pharetra et nullam amet dui sed vel urna. Id ultricies leo ac mauris sagittis nec libero erat vitae. Ornare sem arcu et posuere netus.Consequat elit amet ullamcorper cras nunc elit eleifend tristique lectus. Mollis quis habitant netus et mi. Feugiat lacinia venenatis hac id eget nunc consequat. Sed non pulvinar tincidunt semper odio felis. Pellentesque adipiscing est felis consectetur sollicitudin. Enim non faucibus odio aenean. Pellentesque dictum vel gravida feugiat nec proin. Tellus felis dolor euismod quisque amet quis est consectetur. Nunc hac viverra ultrices in pharetra. Facilisis elementum et fermentum viverra fermentum dignissim nascetur risus egestas. Enim porta pretium mi ipsum morbi. Diam erat in vulputate purus amet in. Vitae mi quis amet sodales amet orci sit.Dolor dignissim tincidunt ut fermentum nisi at id vulputate aliquam. Adipiscing integer mi aenean cursus ut vitae at ultrices urna. Pretium amet amet eget non velit neque. Lacus aenean fringilla in massa. Lectus massa scelerisque porta volutpat eu vivamus. Aenean est donec sodales dictum a. Elit ipsum quam augue eget duis ut. Vel nunc consequat faucibus fermentum a feugiat hac dis ac. Orci arcu est magnis ut. Sit quis erat sed tempor.'**
  String get loremIpsumContent;

  /// No description provided for @changeLanguage.
  ///
  /// In en, this message translates to:
  /// **'Change Language'**
  String get changeLanguage;

  /// No description provided for @selectLanguage.
  ///
  /// In en, this message translates to:
  /// **'Select Language'**
  String get selectLanguage;

  /// No description provided for @areYouSureChangeLanguage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to change language?'**
  String get areYouSureChangeLanguage;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @changepassdesc2.
  ///
  /// In en, this message translates to:
  /// **'Enter your new password'**
  String get changepassdesc2;

  /// No description provided for @nutritionHeading.
  ///
  /// In en, this message translates to:
  /// **'Eat Smart, Drink Smart'**
  String get nutritionHeading;

  /// No description provided for @nutritionSubHeading.
  ///
  /// In en, this message translates to:
  /// **'Optimise your nutrition and hydration for a healthier you.'**
  String get nutritionSubHeading;

  /// No description provided for @searchHintFocused.
  ///
  /// In en, this message translates to:
  /// **'Search products...'**
  String get searchHintFocused;

  /// No description provided for @searchHintDefault.
  ///
  /// In en, this message translates to:
  /// **'Search for food, meals, or ingredients...'**
  String get searchHintDefault;

  /// No description provided for @mealBreakfast.
  ///
  /// In en, this message translates to:
  /// **'Breakfast'**
  String get mealBreakfast;

  /// No description provided for @mealLunch.
  ///
  /// In en, this message translates to:
  /// **'Lunch'**
  String get mealLunch;

  /// No description provided for @mealDinner.
  ///
  /// In en, this message translates to:
  /// **'Dinner'**
  String get mealDinner;

  /// No description provided for @noInternetMessage.
  ///
  /// In en, this message translates to:
  /// **'You are currently offline. Please check your internet connection and try again.'**
  String get noInternetMessage;

  /// No description provided for @noInternetTitle.
  ///
  /// In en, this message translates to:
  /// **'No Internet Connection'**
  String get noInternetTitle;

  /// No description provided for @noInternetSubTitle.
  ///
  /// In en, this message translates to:
  /// **'You are currently offline. Please check your internet connection and try again.'**
  String get noInternetSubTitle;

  /// No description provided for @bookYour.
  ///
  /// In en, this message translates to:
  /// **'Book Your'**
  String get bookYour;

  /// No description provided for @delivery.
  ///
  /// In en, this message translates to:
  /// **'Delivery'**
  String get delivery;

  /// No description provided for @activeTripFound.
  ///
  /// In en, this message translates to:
  /// **'Active Trip Found'**
  String get activeTripFound;

  /// No description provided for @activeTripDescription.
  ///
  /// In en, this message translates to:
  /// **'You already have a trip in progress. Please wait until bidding closes to create a new one.'**
  String get activeTripDescription;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'Ok'**
  String get ok;

  /// No description provided for @explore.
  ///
  /// In en, this message translates to:
  /// **'Explore'**
  String get explore;

  /// No description provided for @marketPlace.
  ///
  /// In en, this message translates to:
  /// **'MarketPlace'**
  String get marketPlace;

  /// No description provided for @joinAsA.
  ///
  /// In en, this message translates to:
  /// **'Join As a'**
  String get joinAsA;

  /// No description provided for @seller.
  ///
  /// In en, this message translates to:
  /// **'Seller'**
  String get seller;

  /// No description provided for @startSellingToday.
  ///
  /// In en, this message translates to:
  /// **'Start Selling Today!'**
  String get startSellingToday;

  /// No description provided for @joinSellerTitle.
  ///
  /// In en, this message translates to:
  /// **'Join as a Seller and Start Selling Your Products Today!'**
  String get joinSellerTitle;

  /// No description provided for @forgotOtpVerification.
  ///
  /// In en, this message translates to:
  /// **'Forgot Otp Verification'**
  String get forgotOtpVerification;

  /// No description provided for @logindescription.
  ///
  /// In en, this message translates to:
  /// **'Agree with terms & conditions'**
  String get logindescription;

  /// No description provided for @emptyBidding.
  ///
  /// In en, this message translates to:
  /// **'Looks like no bid has been placed yet. Please create the delivery first'**
  String get emptyBidding;

  /// No description provided for @sellerRegistration.
  ///
  /// In en, this message translates to:
  /// **'Seller Registration'**
  String get sellerRegistration;

  /// No description provided for @basicInformation.
  ///
  /// In en, this message translates to:
  /// **'Basic Information'**
  String get basicInformation;

  /// No description provided for @dateOfBirth.
  ///
  /// In en, this message translates to:
  /// **'Date of Birth'**
  String get dateOfBirth;

  /// No description provided for @businessInformation.
  ///
  /// In en, this message translates to:
  /// **'Business Information'**
  String get businessInformation;

  /// No description provided for @businessShopName.
  ///
  /// In en, this message translates to:
  /// **'Business/Shop Name'**
  String get businessShopName;

  /// No description provided for @businessType.
  ///
  /// In en, this message translates to:
  /// **'Business Type'**
  String get businessType;

  /// No description provided for @enterVatRegistrationNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter your 15-digit VAT registration number'**
  String get enterVatRegistrationNumber;

  /// No description provided for @vatRegistrationNumber.
  ///
  /// In en, this message translates to:
  /// **'VAT registration number'**
  String get vatRegistrationNumber;

  /// No description provided for @city.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get city;

  /// No description provided for @enterCity.
  ///
  /// In en, this message translates to:
  /// **'Enter City'**
  String get enterCity;

  /// No description provided for @street.
  ///
  /// In en, this message translates to:
  /// **'Street'**
  String get street;

  /// No description provided for @enterStreet.
  ///
  /// In en, this message translates to:
  /// **'Enter Street'**
  String get enterStreet;

  /// No description provided for @postCode.
  ///
  /// In en, this message translates to:
  /// **'Post Code'**
  String get postCode;

  /// No description provided for @enterPostCode.
  ///
  /// In en, this message translates to:
  /// **'Enter Post Code'**
  String get enterPostCode;

  /// No description provided for @businessPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Business Phone Number'**
  String get businessPhoneNumber;

  /// No description provided for @enterBusinessPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter Business Phone Number'**
  String get enterBusinessPhoneNumber;

  /// No description provided for @identityVerification.
  ///
  /// In en, this message translates to:
  /// **'Identity Verification'**
  String get identityVerification;

  /// No description provided for @nationalId.
  ///
  /// In en, this message translates to:
  /// **'National ID'**
  String get nationalId;

  /// No description provided for @uploadImage.
  ///
  /// In en, this message translates to:
  /// **'Upload Image'**
  String get uploadImage;

  /// No description provided for @taxAndCompliances.
  ///
  /// In en, this message translates to:
  /// **'Tax & Compliances'**
  String get taxAndCompliances;

  /// No description provided for @taxIdentificationNumber.
  ///
  /// In en, this message translates to:
  /// **'Tax Identification Number'**
  String get taxIdentificationNumber;

  /// No description provided for @enterTaxIdentificationNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter Tax Identification Number'**
  String get enterTaxIdentificationNumber;

  /// No description provided for @joinOurPlatform.
  ///
  /// In en, this message translates to:
  /// **'Join our platform and start selling today!'**
  String get joinOurPlatform;

  /// No description provided for @accessLargeCustomerBase.
  ///
  /// In en, this message translates to:
  /// **'Access to a large customer base'**
  String get accessLargeCustomerBase;

  /// No description provided for @connectMillionsBuyers.
  ///
  /// In en, this message translates to:
  /// **'Connect with millions of potential buyers.'**
  String get connectMillionsBuyers;

  /// No description provided for @realTimeOrderTracking.
  ///
  /// In en, this message translates to:
  /// **'Real-time order tracking'**
  String get realTimeOrderTracking;

  /// No description provided for @keepCustomersInformed.
  ///
  /// In en, this message translates to:
  /// **'Keep customers informed with live updates.'**
  String get keepCustomersInformed;

  /// No description provided for @securePaymentProcessing.
  ///
  /// In en, this message translates to:
  /// **'Secure payment processing'**
  String get securePaymentProcessing;

  /// No description provided for @ensureSafeTransactions.
  ///
  /// In en, this message translates to:
  /// **'Ensure safe and reliable transactions.'**
  String get ensureSafeTransactions;

  /// No description provided for @registration.
  ///
  /// In en, this message translates to:
  /// **'Registration'**
  String get registration;

  /// No description provided for @faq.
  ///
  /// In en, this message translates to:
  /// **'FAQ'**
  String get faq;

  /// No description provided for @locationNotFound.
  ///
  /// In en, this message translates to:
  /// **'Location Not Found'**
  String get locationNotFound;

  /// No description provided for @tankerTruck.
  ///
  /// In en, this message translates to:
  /// **'Tanker Truck'**
  String get tankerTruck;

  /// No description provided for @truckSpecs.
  ///
  /// In en, this message translates to:
  /// **'Up to 5 tons, 15m³\\n6m x 2.5m x 2m'**
  String get truckSpecs;

  /// No description provided for @deliveryDetails.
  ///
  /// In en, this message translates to:
  /// **'Delivery Details'**
  String get deliveryDetails;

  /// No description provided for @pickUp.
  ///
  /// In en, this message translates to:
  /// **'Pick Up'**
  String get pickUp;

  /// No description provided for @senderName.
  ///
  /// In en, this message translates to:
  /// **'Sender Name'**
  String get senderName;

  /// No description provided for @pickUpDate.
  ///
  /// In en, this message translates to:
  /// **'Pick-Up Date'**
  String get pickUpDate;

  /// No description provided for @phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phoneNumber;

  /// No description provided for @pickUpTime.
  ///
  /// In en, this message translates to:
  /// **'Pick-Up Time'**
  String get pickUpTime;

  /// No description provided for @dropOff.
  ///
  /// In en, this message translates to:
  /// **'Drop Off'**
  String get dropOff;

  /// No description provided for @receiverName.
  ///
  /// In en, this message translates to:
  /// **'Receiver Name'**
  String get receiverName;

  /// No description provided for @receiverNumber.
  ///
  /// In en, this message translates to:
  /// **'Receiver Number'**
  String get receiverNumber;

  /// No description provided for @dropOffDate.
  ///
  /// In en, this message translates to:
  /// **'Drop-Off Date'**
  String get dropOffDate;

  /// No description provided for @dropOffTime.
  ///
  /// In en, this message translates to:
  /// **'Drop-Off Time'**
  String get dropOffTime;

  /// No description provided for @deliveryProductDescription.
  ///
  /// In en, this message translates to:
  /// **'Delivery Product Description'**
  String get deliveryProductDescription;

  /// No description provided for @productDescriptionHint.
  ///
  /// In en, this message translates to:
  /// **'Product description'**
  String get productDescriptionHint;

  /// No description provided for @createBid.
  ///
  /// In en, this message translates to:
  /// **'Create Bid'**
  String get createBid;

  /// No description provided for @bidding.
  ///
  /// In en, this message translates to:
  /// **'Bidding'**
  String get bidding;

  /// No description provided for @driverBids.
  ///
  /// In en, this message translates to:
  /// **'Driver Bids'**
  String get driverBids;

  /// No description provided for @forgotOtpDescription.
  ///
  /// In en, this message translates to:
  /// **'We\'ve sent a One-Time Password (OTP) to your Phone number. Please enter the OTP to proceed with resetting your password.'**
  String get forgotOtpDescription;

  /// No description provided for @resendCodeIn.
  ///
  /// In en, this message translates to:
  /// **'You can resend the code in '**
  String get resendCodeIn;

  /// No description provided for @seconds.
  ///
  /// In en, this message translates to:
  /// **'seconds'**
  String get seconds;

  /// No description provided for @otpVerificationDescription.
  ///
  /// In en, this message translates to:
  /// **'Enter the 4-digit code sent to your phone number ending with '**
  String get otpVerificationDescription;

  /// No description provided for @createPasswordDescription.
  ///
  /// In en, this message translates to:
  /// **'Create a strong password to secure your account. Use at least 8 characters, including uppercase letters, numbers, and special symbols.'**
  String get createPasswordDescription;

  /// No description provided for @confirmPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get confirmPasswordHint;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @chatting.
  ///
  /// In en, this message translates to:
  /// **'Chatting'**
  String get chatting;

  /// No description provided for @categories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get categories;

  /// No description provided for @product.
  ///
  /// In en, this message translates to:
  /// **'Product'**
  String get product;

  /// No description provided for @invalidTabIndex.
  ///
  /// In en, this message translates to:
  /// **'Invalid tab index'**
  String get invalidTabIndex;

  /// No description provided for @vtrEnterEmail.
  ///
  /// In en, this message translates to:
  /// **'Please enter your email address'**
  String get vtrEnterEmail;

  /// No description provided for @vtrInvalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address'**
  String get vtrInvalidEmail;

  /// No description provided for @vtrPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Password is required'**
  String get vtrPasswordRequired;

  /// No description provided for @vtrPasswordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 8 characters long'**
  String get vtrPasswordTooShort;

  /// No description provided for @vtrPasswordUppercase.
  ///
  /// In en, this message translates to:
  /// **'Password must contain at least one uppercase letter'**
  String get vtrPasswordUppercase;

  /// No description provided for @vtrPasswordLowercase.
  ///
  /// In en, this message translates to:
  /// **'Password must contain at least one lowercase letter'**
  String get vtrPasswordLowercase;

  /// No description provided for @vtrPasswordNumber.
  ///
  /// In en, this message translates to:
  /// **'Password must contain at least one number'**
  String get vtrPasswordNumber;

  /// No description provided for @vtrPasswordSpecial.
  ///
  /// In en, this message translates to:
  /// **'Password must contain at least one special character'**
  String get vtrPasswordSpecial;

  /// No description provided for @vtrEnterFullName.
  ///
  /// In en, this message translates to:
  /// **'Please enter your full name'**
  String get vtrEnterFullName;

  /// No description provided for @vtrInvalidFullName.
  ///
  /// In en, this message translates to:
  /// **'Full name must contain only letters and spaces (2-50 characters)'**
  String get vtrInvalidFullName;

  /// No description provided for @vtrInvalidContact.
  ///
  /// In en, this message translates to:
  /// **'Please enter valid contact no'**
  String get vtrInvalidContact;

  /// No description provided for @vtrConfirmPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Please confirm your password'**
  String get vtrConfirmPasswordRequired;

  /// No description provided for @vtrPasswordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get vtrPasswordsDoNotMatch;

  /// No description provided for @vtrEnterOtp.
  ///
  /// In en, this message translates to:
  /// **'Please enter OTP'**
  String get vtrEnterOtp;

  /// No description provided for @vtrOtpLength.
  ///
  /// In en, this message translates to:
  /// **'OTP must be 4 digits'**
  String get vtrOtpLength;

  /// No description provided for @vtrOtpInvalid.
  ///
  /// In en, this message translates to:
  /// **'OTP must contain only numbers'**
  String get vtrOtpInvalid;

  /// No description provided for @vtrFieldRequired.
  ///
  /// In en, this message translates to:
  /// **'Required field'**
  String get vtrFieldRequired;

  /// No description provided for @errNoInternet.
  ///
  /// In en, this message translates to:
  /// **'No Internet Connection'**
  String get errNoInternet;

  /// No description provided for @errTimeout.
  ///
  /// In en, this message translates to:
  /// **'Request timed out. Please try again later.'**
  String get errTimeout;

  /// No description provided for @errUnexpected.
  ///
  /// In en, this message translates to:
  /// **'An unexpected error occurred. Please try again.'**
  String get errUnexpected;

  /// No description provided for @errInternalServer.
  ///
  /// In en, this message translates to:
  /// **'Internal server error. Please try again.'**
  String get errInternalServer;

  /// No description provided for @errUnauthorized.
  ///
  /// In en, this message translates to:
  /// **'Unauthorized Request'**
  String get errUnauthorized;

  /// No description provided for @errInvalidRequest.
  ///
  /// In en, this message translates to:
  /// **'Invalid Request'**
  String get errInvalidRequest;

  /// No description provided for @errInvalidInput.
  ///
  /// In en, this message translates to:
  /// **'Invalid Input Exception'**
  String get errInvalidInput;

  /// No description provided for @errCommunication.
  ///
  /// In en, this message translates to:
  /// **'Error During Communication'**
  String get errCommunication;

  /// No description provided for @errEmailInUse.
  ///
  /// In en, this message translates to:
  /// **'The email address is already registered. Please use a different email.'**
  String get errEmailInUse;

  /// No description provided for @errInvalidEmail.
  ///
  /// In en, this message translates to:
  /// **'The email address provided is invalid. Please enter a valid email.'**
  String get errInvalidEmail;

  /// No description provided for @errWeakPassword.
  ///
  /// In en, this message translates to:
  /// **'The password is too weak. Please choose a stronger password.'**
  String get errWeakPassword;

  /// No description provided for @errUserDisabled.
  ///
  /// In en, this message translates to:
  /// **'This user account has been disabled. Please contact support for assistance.'**
  String get errUserDisabled;

  /// No description provided for @errUserNotFound.
  ///
  /// In en, this message translates to:
  /// **'Invalid login details. User not found.'**
  String get errUserNotFound;

  /// No description provided for @errWrongPassword.
  ///
  /// In en, this message translates to:
  /// **'Incorrect password. Please check your password and try again.'**
  String get errWrongPassword;

  /// No description provided for @errTooManyRequests.
  ///
  /// In en, this message translates to:
  /// **'Too many requests. Please try again later.'**
  String get errTooManyRequests;

  /// No description provided for @errSignInFailed.
  ///
  /// In en, this message translates to:
  /// **'Sign-in failed. Please try again.'**
  String get errSignInFailed;

  /// No description provided for @errInvalidVerificationCode.
  ///
  /// In en, this message translates to:
  /// **'Invalid verification code. Please enter a valid code.'**
  String get errInvalidVerificationCode;

  /// No description provided for @errQuotaExceeded.
  ///
  /// In en, this message translates to:
  /// **'Quota exceeded. Please try again later.'**
  String get errQuotaExceeded;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @addStop.
  ///
  /// In en, this message translates to:
  /// **'Add Stop'**
  String get addStop;

  /// No description provided for @availableVehicle.
  ///
  /// In en, this message translates to:
  /// **'Available Vehicle'**
  String get availableVehicle;

  /// No description provided for @findTheBestDeals.
  ///
  /// In en, this message translates to:
  /// **'Find the best deals on home essentials'**
  String get findTheBestDeals;

  /// No description provided for @householdEssentials.
  ///
  /// In en, this message translates to:
  /// **'Household & Essentials'**
  String get householdEssentials;

  /// No description provided for @electronics.
  ///
  /// In en, this message translates to:
  /// **'Electronics'**
  String get electronics;

  /// No description provided for @findSearchProduct.
  ///
  /// In en, this message translates to:
  /// **'Find search Product'**
  String get findSearchProduct;

  /// No description provided for @allProducts.
  ///
  /// In en, this message translates to:
  /// **'All Products'**
  String get allProducts;

  /// No description provided for @buyNow.
  ///
  /// In en, this message translates to:
  /// **'Buy Now'**
  String get buyNow;

  /// No description provided for @aboutThisItem.
  ///
  /// In en, this message translates to:
  /// **'About this item'**
  String get aboutThisItem;

  /// No description provided for @productDetail.
  ///
  /// In en, this message translates to:
  /// **'Product Detail'**
  String get productDetail;

  /// No description provided for @brand.
  ///
  /// In en, this message translates to:
  /// **'Brand : '**
  String get brand;

  /// No description provided for @coreMaterial.
  ///
  /// In en, this message translates to:
  /// **'Core Material : '**
  String get coreMaterial;

  /// No description provided for @vehicleSeviceType.
  ///
  /// In en, this message translates to:
  /// **'Vehicle Sevice Type : '**
  String get vehicleSeviceType;

  /// No description provided for @dashboard.
  ///
  /// In en, this message translates to:
  /// **'Dashboard'**
  String get dashboard;

  /// No description provided for @totalDelivery.
  ///
  /// In en, this message translates to:
  /// **'Total Delivery'**
  String get totalDelivery;

  /// No description provided for @totalProduct.
  ///
  /// In en, this message translates to:
  /// **'Total Product'**
  String get totalProduct;

  /// No description provided for @customerChat.
  ///
  /// In en, this message translates to:
  /// **'Customer Chat'**
  String get customerChat;

  /// No description provided for @addProduct.
  ///
  /// In en, this message translates to:
  /// **'Add Product'**
  String get addProduct;

  /// No description provided for @productName.
  ///
  /// In en, this message translates to:
  /// **'Product Name'**
  String get productName;

  /// No description provided for @enterProductName.
  ///
  /// In en, this message translates to:
  /// **'Enter Product Name'**
  String get enterProductName;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @enterDescription.
  ///
  /// In en, this message translates to:
  /// **'Enter Description'**
  String get enterDescription;

  /// No description provided for @category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get category;

  /// No description provided for @price.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get price;

  /// No description provided for @enterProductPrice.
  ///
  /// In en, this message translates to:
  /// **'Enter Product Price'**
  String get enterProductPrice;

  /// No description provided for @productImages.
  ///
  /// In en, this message translates to:
  /// **'Product Images'**
  String get productImages;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @buy.
  ///
  /// In en, this message translates to:
  /// **'Buy'**
  String get buy;

  /// No description provided for @myProduct.
  ///
  /// In en, this message translates to:
  /// **'My Product'**
  String get myProduct;

  /// No description provided for @noProductsAddedYet.
  ///
  /// In en, this message translates to:
  /// **'No Products Added Yet'**
  String get noProductsAddedYet;

  /// No description provided for @getStartedByAddingYourFirstProduct.
  ///
  /// In en, this message translates to:
  /// **'Get started by adding your first product to your store and reach customers'**
  String get getStartedByAddingYourFirstProduct;

  /// No description provided for @passwordCreatedSuccessfullyLoginAgain.
  ///
  /// In en, this message translates to:
  /// **'Password created successfully login again'**
  String get passwordCreatedSuccessfullyLoginAgain;

  /// No description provided for @forgotYourPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot Your Password?'**
  String get forgotYourPassword;

  /// No description provided for @weGotYouCovered.
  ///
  /// In en, this message translates to:
  /// **'We\'ve got you covered. Enter your registered email to reset your password. We will send an OTP code to your email for the next steps.'**
  String get weGotYouCovered;

  /// No description provided for @getOTP.
  ///
  /// In en, this message translates to:
  /// **'Get OTP'**
  String get getOTP;

  /// No description provided for @selectVehicle.
  ///
  /// In en, this message translates to:
  /// **'Select Vehicle'**
  String get selectVehicle;

  /// No description provided for @change.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get change;

  /// No description provided for @select.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get select;

  /// No description provided for @confirmAndProceed.
  ///
  /// In en, this message translates to:
  /// **'Confirm And Proceed'**
  String get confirmAndProceed;

  /// No description provided for @addLocation.
  ///
  /// In en, this message translates to:
  /// **'Add Location'**
  String get addLocation;

  /// No description provided for @senderLocation.
  ///
  /// In en, this message translates to:
  /// **'Sender Location'**
  String get senderLocation;

  /// No description provided for @pickUpLocation.
  ///
  /// In en, this message translates to:
  /// **'Pick Up Location'**
  String get pickUpLocation;

  /// No description provided for @date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  /// No description provided for @time.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get time;

  /// No description provided for @enterDate.
  ///
  /// In en, this message translates to:
  /// **'DD/MM/YYYY'**
  String get enterDate;

  /// No description provided for @enterSenderFullName.
  ///
  /// In en, this message translates to:
  /// **'Enter Sender\'s Full Name'**
  String get enterSenderFullName;

  /// No description provided for @sendersName.
  ///
  /// In en, this message translates to:
  /// **'Sender\'s Name'**
  String get sendersName;

  /// No description provided for @sendersPhone.
  ///
  /// In en, this message translates to:
  /// **'Sender\'s Phone'**
  String get sendersPhone;

  /// No description provided for @enterSenderPhone.
  ///
  /// In en, this message translates to:
  /// **'Enter Sender\'s Phone'**
  String get enterSenderPhone;

  /// No description provided for @addProductDetails.
  ///
  /// In en, this message translates to:
  /// **'Add Product Details'**
  String get addProductDetails;

  /// No description provided for @minWeightNote.
  ///
  /// In en, this message translates to:
  /// **'Note: Minimum weight is 0.50 kg'**
  String get minWeightNote;

  /// No description provided for @packageDimensions.
  ///
  /// In en, this message translates to:
  /// **'Package Dimensions'**
  String get packageDimensions;

  /// No description provided for @length.
  ///
  /// In en, this message translates to:
  /// **'Length'**
  String get length;

  /// No description provided for @width.
  ///
  /// In en, this message translates to:
  /// **'Width'**
  String get width;

  /// No description provided for @height.
  ///
  /// In en, this message translates to:
  /// **'Height'**
  String get height;

  /// No description provided for @verifyViaAbsher.
  ///
  /// In en, this message translates to:
  /// **'Verify via Absher'**
  String get verifyViaAbsher;

  /// No description provided for @abshirAccountVerification.
  ///
  /// In en, this message translates to:
  /// **'Abshir Account Verification'**
  String get abshirAccountVerification;

  /// No description provided for @yourAccountIsCurrentlyUnderVerificationByOurTeamyouLlReceiveANotificationOnceTheProcessIsCompletePleaseCheckBackLaterForUpdates.
  ///
  /// In en, this message translates to:
  /// **'Your account is currently under verification by our team. You’ll receive a notification once the process is complete. Please check back later for updates.'**
  String
  get yourAccountIsCurrentlyUnderVerificationByOurTeamyouLlReceiveANotificationOnceTheProcessIsCompletePleaseCheckBackLaterForUpdates;

  /// No description provided for @approximateWeight.
  ///
  /// In en, this message translates to:
  /// **'Approximate Weight'**
  String get approximateWeight;

  /// No description provided for @cm.
  ///
  /// In en, this message translates to:
  /// **'cm'**
  String get cm;

  /// No description provided for @enterNationalId.
  ///
  /// In en, this message translates to:
  /// **'Enter National ID'**
  String get enterNationalId;

  /// No description provided for @enterProductDescription.
  ///
  /// In en, this message translates to:
  /// **'Enter Product Description'**
  String get enterProductDescription;

  /// No description provided for @enterWeightOfPackageInKgs.
  ///
  /// In en, this message translates to:
  /// **'Enter weight of package in kgs'**
  String get enterWeightOfPackageInKgs;

  /// No description provided for @h.
  ///
  /// In en, this message translates to:
  /// **'H'**
  String get h;

  /// No description provided for @kg.
  ///
  /// In en, this message translates to:
  /// **'kg'**
  String get kg;

  /// No description provided for @l.
  ///
  /// In en, this message translates to:
  /// **'L'**
  String get l;

  /// No description provided for @liquidProduct.
  ///
  /// In en, this message translates to:
  /// **'Liquid Product'**
  String get liquidProduct;

  /// No description provided for @orderType.
  ///
  /// In en, this message translates to:
  /// **'Order Type'**
  String get orderType;

  /// No description provided for @physicsProduct.
  ///
  /// In en, this message translates to:
  /// **'Physical Product'**
  String get physicsProduct;

  /// No description provided for @w.
  ///
  /// In en, this message translates to:
  /// **'W'**
  String get w;

  /// No description provided for @addBidAmount.
  ///
  /// In en, this message translates to:
  /// **'Add Bid Amount'**
  String get addBidAmount;

  /// No description provided for @enterBidAmmount.
  ///
  /// In en, this message translates to:
  /// **'Enter Bid Amount'**
  String get enterBidAmmount;

  /// No description provided for @bidClose.
  ///
  /// In en, this message translates to:
  /// **'Bid Close'**
  String get bidClose;

  /// No description provided for @bidAmount.
  ///
  /// In en, this message translates to:
  /// **'Bid Amount'**
  String get bidAmount;

  /// No description provided for @bidPlacedOn.
  ///
  /// In en, this message translates to:
  /// **'Bid Placed On'**
  String get bidPlacedOn;

  /// No description provided for @bidCloseDescription.
  ///
  /// In en, this message translates to:
  /// **'Bidding timer is over. Please create a new delivery to proceed'**
  String get bidCloseDescription;

  /// No description provided for @createNewDelivery.
  ///
  /// In en, this message translates to:
  /// **'Create New Delivery'**
  String get createNewDelivery;

  /// No description provided for @seeDetail.
  ///
  /// In en, this message translates to:
  /// **'See Detail'**
  String get seeDetail;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @totalPrice.
  ///
  /// In en, this message translates to:
  /// **'Total Price'**
  String get totalPrice;

  /// No description provided for @errUnexpectedFormat.
  ///
  /// In en, this message translates to:
  /// **'Unexpected format. Please try again.'**
  String get errUnexpectedFormat;

  /// No description provided for @errInvalidDateFormat.
  ///
  /// In en, this message translates to:
  /// **'Invalid date format.'**
  String get errInvalidDateFormat;

  /// No description provided for @errInvalidUrlFormat.
  ///
  /// In en, this message translates to:
  /// **'Invalid URL format.'**
  String get errInvalidUrlFormat;

  /// No description provided for @errInvalidCreditCardFormat.
  ///
  /// In en, this message translates to:
  /// **'Invalid credit card format.'**
  String get errInvalidCreditCardFormat;

  /// No description provided for @errInvalidNumericFormat.
  ///
  /// In en, this message translates to:
  /// **'Invalid numeric format.'**
  String get errInvalidNumericFormat;

  /// No description provided for @errPlatformInvalidArgument.
  ///
  /// In en, this message translates to:
  /// **'Invalid argument provided.'**
  String get errPlatformInvalidArgument;

  /// No description provided for @errPlatformOperationNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'Operation not allowed.'**
  String get errPlatformOperationNotAllowed;

  /// No description provided for @errPlatformSessionExpired.
  ///
  /// In en, this message translates to:
  /// **'Session expired. Please login again.'**
  String get errPlatformSessionExpired;

  /// No description provided for @errPlatformUidExists.
  ///
  /// In en, this message translates to:
  /// **'User ID already exists.'**
  String get errPlatformUidExists;

  /// No description provided for @finalizeAmount.
  ///
  /// In en, this message translates to:
  /// **'Finalize Amount'**
  String get finalizeAmount;

  /// No description provided for @pay.
  ///
  /// In en, this message translates to:
  /// **'Pay'**
  String get pay;

  /// No description provided for @giveFeedback.
  ///
  /// In en, this message translates to:
  /// **'Give Feedback'**
  String get giveFeedback;

  /// No description provided for @notificationsAreDisabledEnableNotificationPermissionToReceiveAlerts.
  ///
  /// In en, this message translates to:
  /// **'Notifications are disabled. Enable notification permission to receive alerts'**
  String
  get notificationsAreDisabledEnableNotificationPermissionToReceiveAlerts;

  /// No description provided for @enableNotifications.
  ///
  /// In en, this message translates to:
  /// **'Enable Notifications'**
  String get enableNotifications;

  /// No description provided for @vtrMsgRequired.
  ///
  /// In en, this message translates to:
  /// **'Message is required'**
  String get vtrMsgRequired;

  /// No description provided for @vtrMin10Characters.
  ///
  /// In en, this message translates to:
  /// **'Message must be at least 10 characters long'**
  String get vtrMin10Characters;

  /// No description provided for @locationServicesAreDisabled.
  ///
  /// In en, this message translates to:
  /// **'Location services are disabled'**
  String get locationServicesAreDisabled;

  /// No description provided for @locationPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Location permission denied'**
  String get locationPermissionDenied;

  /// No description provided for @locationPermissionPermanentlyDenied.
  ///
  /// In en, this message translates to:
  /// **'Location permission permanently denied'**
  String get locationPermissionPermanentlyDenied;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get loading;

  /// No description provided for @areYouSureLogout.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to logout?'**
  String get areYouSureLogout;

  /// No description provided for @wallet.
  ///
  /// In en, this message translates to:
  /// **'Wallet'**
  String get wallet;

  /// No description provided for @withdraw.
  ///
  /// In en, this message translates to:
  /// **'Withdraw'**
  String get withdraw;

  /// No description provided for @myAvailableBalance.
  ///
  /// In en, this message translates to:
  /// **'My Available Balance'**
  String get myAvailableBalance;

  /// No description provided for @transaction.
  ///
  /// In en, this message translates to:
  /// **'Transaction'**
  String get transaction;

  /// No description provided for @addMoney.
  ///
  /// In en, this message translates to:
  /// **'Add Money'**
  String get addMoney;

  /// No description provided for @chat.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get chat;

  /// No description provided for @order.
  ///
  /// In en, this message translates to:
  /// **'Order'**
  String get order;

  /// No description provided for @completedOrders.
  ///
  /// In en, this message translates to:
  /// **'Completed Orders'**
  String get completedOrders;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active;

  /// No description provided for @completed.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get completed;

  /// No description provided for @yourLocation.
  ///
  /// In en, this message translates to:
  /// **'Your Location'**
  String get yourLocation;

  /// No description provided for @noCategoriesFound.
  ///
  /// In en, this message translates to:
  /// **'No Categories Found'**
  String get noCategoriesFound;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See All'**
  String get seeAll;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get deleteAccount;

  /// No description provided for @selectAnOption.
  ///
  /// In en, this message translates to:
  /// **'Select an option'**
  String get selectAnOption;

  /// No description provided for @inStock.
  ///
  /// In en, this message translates to:
  /// **'In Stock'**
  String get inStock;

  /// No description provided for @outOfStock.
  ///
  /// In en, this message translates to:
  /// **'Out Stock'**
  String get outOfStock;

  /// No description provided for @editProduct.
  ///
  /// In en, this message translates to:
  /// **'Edit Product'**
  String get editProduct;

  /// No description provided for @update.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get update;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @yesDelete.
  ///
  /// In en, this message translates to:
  /// **'Yes, Delete'**
  String get yesDelete;

  /// No description provided for @deleteProduct.
  ///
  /// In en, this message translates to:
  /// **'Delete Product'**
  String get deleteProduct;

  /// No description provided for @deleteProductDescription.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this product?'**
  String get deleteProductDescription;

  /// No description provided for @alert.
  ///
  /// In en, this message translates to:
  /// **'Alert'**
  String get alert;

  /// No description provided for @noKeepIt.
  ///
  /// In en, this message translates to:
  /// **'No, Keep it'**
  String get noKeepIt;

  /// No description provided for @noInternetConnection.
  ///
  /// In en, this message translates to:
  /// **'No Internet Connection'**
  String get noInternetConnection;

  /// No description provided for @pleaseCheckYourInternetConnectionAndTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Please check your internet connection and try again'**
  String get pleaseCheckYourInternetConnectionAndTryAgain;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @noVehicleFound.
  ///
  /// In en, this message translates to:
  /// **'No Vehicle Found'**
  String get noVehicleFound;

  /// No description provided for @size.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get size;

  /// No description provided for @capacity.
  ///
  /// In en, this message translates to:
  /// **'Capacity'**
  String get capacity;

  /// No description provided for @vtrEnterShopName.
  ///
  /// In en, this message translates to:
  /// **'Please enter shop name'**
  String get vtrEnterShopName;

  /// No description provided for @vtrInvalidShopName.
  ///
  /// In en, this message translates to:
  /// **'Shop name must start with a letter and can include numbers and basic symbols'**
  String get vtrInvalidShopName;

  /// No description provided for @vtrDateRequired.
  ///
  /// In en, this message translates to:
  /// **'Date of birth is required'**
  String get vtrDateRequired;

  /// No description provided for @vtrBusinessTypeRequired.
  ///
  /// In en, this message translates to:
  /// **'Please select business type'**
  String get vtrBusinessTypeRequired;

  /// No description provided for @vtrEnterVatNumber.
  ///
  /// In en, this message translates to:
  /// **'Please enter VAT registration number'**
  String get vtrEnterVatNumber;

  /// No description provided for @vtrInvalidVatNumber.
  ///
  /// In en, this message translates to:
  /// **'VAT number must be 15 digits'**
  String get vtrInvalidVatNumber;

  /// No description provided for @vtrCityRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter city'**
  String get vtrCityRequired;

  /// No description provided for @vtrStreetRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter street'**
  String get vtrStreetRequired;

  /// No description provided for @vtrPostCodeRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter post code'**
  String get vtrPostCodeRequired;

  /// No description provided for @vtrEnterNationalId.
  ///
  /// In en, this message translates to:
  /// **'Please enter national ID'**
  String get vtrEnterNationalId;

  /// No description provided for @vtrInvalidNationalId.
  ///
  /// In en, this message translates to:
  /// **'Invalid National ID'**
  String get vtrInvalidNationalId;

  /// No description provided for @vtrEnterTaxId.
  ///
  /// In en, this message translates to:
  /// **'Please enter tax identification number'**
  String get vtrEnterTaxId;

  /// No description provided for @vtrUploadOneImage.
  ///
  /// In en, this message translates to:
  /// **'Please upload at least one image'**
  String get vtrUploadOneImage;

  /// No description provided for @vtrAgreeToTerms.
  ///
  /// In en, this message translates to:
  /// **'Please agree to terms and conditions'**
  String get vtrAgreeToTerms;

  /// No description provided for @vtrEnterBusinessName.
  ///
  /// In en, this message translates to:
  /// **'Please enter business name'**
  String get vtrEnterBusinessName;

  /// No description provided for @vtrInvalidBusinessName.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid business name'**
  String get vtrInvalidBusinessName;

  /// No description provided for @pleaseUploadAtLeastOneImage.
  ///
  /// In en, this message translates to:
  /// **'Please upload at least one image'**
  String get pleaseUploadAtLeastOneImage;

  /// No description provided for @pleaseUploadBusinessLogo.
  ///
  /// In en, this message translates to:
  /// **'Please upload business logo'**
  String get pleaseUploadBusinessLogo;

  /// No description provided for @businessLogo.
  ///
  /// In en, this message translates to:
  /// **'Business Logo'**
  String get businessLogo;

  /// No description provided for @subcategory.
  ///
  /// In en, this message translates to:
  /// **'Sub Category'**
  String get subcategory;

  /// No description provided for @businessEmail.
  ///
  /// In en, this message translates to:
  /// **'Business Email'**
  String get businessEmail;

  /// No description provided for @enterBusinessEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter Business Email'**
  String get enterBusinessEmail;

  /// No description provided for @notificationPermissionMessage.
  ///
  /// In en, this message translates to:
  /// **'Notifications are disabled. Enable notification permission to receive alerts'**
  String get notificationPermissionMessage;

  /// No description provided for @noNotification.
  ///
  /// In en, this message translates to:
  /// **'No notification'**
  String get noNotification;

  /// No description provided for @noNotificationDescription.
  ///
  /// In en, this message translates to:
  /// **'You have no notification'**
  String get noNotificationDescription;

  /// No description provided for @receiverLocation.
  ///
  /// In en, this message translates to:
  /// **'Receiver Location'**
  String get receiverLocation;

  /// No description provided for @enterReceiverFullName.
  ///
  /// In en, this message translates to:
  /// **'Enter Receiver\'s Full Name'**
  String get enterReceiverFullName;

  /// No description provided for @pleaseAddALocation.
  ///
  /// In en, this message translates to:
  /// **'Please add a location'**
  String get pleaseAddALocation;

  /// No description provided for @pleaseAddProductDetails.
  ///
  /// In en, this message translates to:
  /// **'Please add product details'**
  String get pleaseAddProductDetails;

  /// No description provided for @orderTypeIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Order type is required'**
  String get orderTypeIsRequired;

  /// No description provided for @weightIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Weight is required'**
  String get weightIsRequired;

  /// No description provided for @lengthIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Length is required'**
  String get lengthIsRequired;

  /// No description provided for @widthIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Width is required'**
  String get widthIsRequired;

  /// No description provided for @heightIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Height is required'**
  String get heightIsRequired;

  /// No description provided for @descriptionIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Description is required'**
  String get descriptionIsRequired;

  /// No description provided for @locationIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Location is required'**
  String get locationIsRequired;

  /// No description provided for @nameIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Name is required'**
  String get nameIsRequired;

  /// No description provided for @thereisnoprod.
  ///
  /// In en, this message translates to:
  /// **'There is no product'**
  String get thereisnoprod;

  /// No description provided for @searchforproducts.
  ///
  /// In en, this message translates to:
  /// **'Search for products'**
  String get searchforproducts;

  /// No description provided for @oopsWeCouldntFindAnyCategories.
  ///
  /// In en, this message translates to:
  /// **'Oops! We couldn\'t find any categories.'**
  String get oopsWeCouldntFindAnyCategories;

  /// No description provided for @pleaseTryAgainLaterOrBrowseAllItems.
  ///
  /// In en, this message translates to:
  /// **'Please try again later or browse all items.'**
  String get pleaseTryAgainLaterOrBrowseAllItems;

  /// No description provided for @available.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get available;

  /// No description provided for @therearenocategoriesavailableatthemoment.
  ///
  /// In en, this message translates to:
  /// **'There are no categories available at the moment.'**
  String get therearenocategoriesavailableatthemoment;

  /// No description provided for @thereisnoprodDesc.
  ///
  /// In en, this message translates to:
  /// **'There are no products in this subcategory yet.'**
  String get thereisnoprodDesc;

  /// No description provided for @noSubCategoriesFound.
  ///
  /// In en, this message translates to:
  /// **'No Sub Categories Found'**
  String get noSubCategoriesFound;

  /// No description provided for @therearenoSubCategoriesavailableatthemoment.
  ///
  /// In en, this message translates to:
  /// **'There are no sub categories available at the moment.'**
  String get therearenoSubCategoriesavailableatthemoment;

  /// No description provided for @cancelBooking.
  ///
  /// In en, this message translates to:
  /// **'Cancel Booking'**
  String get cancelBooking;

  /// No description provided for @noOrdersFound.
  ///
  /// In en, this message translates to:
  /// **'No Orders Found'**
  String get noOrdersFound;

  /// No description provided for @noOrdersFoundDescription.
  ///
  /// In en, this message translates to:
  /// **'There are no orders available at the moment'**
  String get noOrdersFoundDescription;

  /// No description provided for @track.
  ///
  /// In en, this message translates to:
  /// **'Track'**
  String get track;

  /// No description provided for @somethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong.'**
  String get somethingWentWrong;

  /// No description provided for @bookingDetailNotFound.
  ///
  /// In en, this message translates to:
  /// **'Booking details not found.'**
  String get bookingDetailNotFound;

  /// No description provided for @pullDownToRefresh.
  ///
  /// In en, this message translates to:
  /// **'Pull down to refresh'**
  String get pullDownToRefresh;

  /// No description provided for @shareYourFeedback.
  ///
  /// In en, this message translates to:
  /// **'Share Your Feedback'**
  String get shareYourFeedback;

  /// No description provided for @pleaseTakeAMomentToRateYourExperienceAndProvideFeedbackAboutTheDriver.
  ///
  /// In en, this message translates to:
  /// **'Please take a moment to rate your experience\nand provide feedback about the Driver'**
  String
  get pleaseTakeAMomentToRateYourExperienceAndProvideFeedbackAboutTheDriver;

  /// No description provided for @writeFeedback.
  ///
  /// In en, this message translates to:
  /// **'Write Feedback'**
  String get writeFeedback;

  /// No description provided for @feedbackDriver.
  ///
  /// In en, this message translates to:
  /// **'Feedback Driver'**
  String get feedbackDriver;

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// No description provided for @noItemsIn.
  ///
  /// In en, this message translates to:
  /// **'No items in'**
  String get noItemsIn;

  /// No description provided for @thisCategory.
  ///
  /// In en, this message translates to:
  /// **'this category'**
  String get thisCategory;

  /// No description provided for @deliver.
  ///
  /// In en, this message translates to:
  /// **'Deliver'**
  String get deliver;

  /// No description provided for @pending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pending;

  /// No description provided for @additionalComment.
  ///
  /// In en, this message translates to:
  /// **'Additional Comment'**
  String get additionalComment;

  /// No description provided for @cancleDescription.
  ///
  /// In en, this message translates to:
  /// **'Select the type of emergency you\'re facing. Our team will be notified immediately and provide assistance.'**
  String get cancleDescription;

  /// No description provided for @termsAndConditionsNotFound.
  ///
  /// In en, this message translates to:
  /// **'Terms and conditions not found'**
  String get termsAndConditionsNotFound;

  /// No description provided for @privacyPolicyNotFound.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy not found'**
  String get privacyPolicyNotFound;

  /// No description provided for @deleteAccountDescription.
  ///
  /// In en, this message translates to:
  /// **'Deleting your account will permanently remove all your data and information. This action cannot be undone.'**
  String get deleteAccountDescription;

  /// No description provided for @accepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get accepted;

  /// No description provided for @inDelivery.
  ///
  /// In en, this message translates to:
  /// **'In Delivery'**
  String get inDelivery;

  /// No description provided for @cancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get cancelled;

  /// No description provided for @expired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get expired;

  /// No description provided for @oilRage.
  ///
  /// In en, this message translates to:
  /// **'Oil Rage'**
  String get oilRage;

  /// No description provided for @engineAndTransmit.
  ///
  /// In en, this message translates to:
  /// **'Engine & Transmit'**
  String get engineAndTransmit;

  /// No description provided for @newSolvent.
  ///
  /// In en, this message translates to:
  /// **'New Solvent'**
  String get newSolvent;

  /// No description provided for @recycledOil.
  ///
  /// In en, this message translates to:
  /// **'Recycled Oil'**
  String get recycledOil;

  /// No description provided for @searchFor.
  ///
  /// In en, this message translates to:
  /// **'Search for'**
  String get searchFor;

  /// No description provided for @noCategoryName.
  ///
  /// In en, this message translates to:
  /// **'No Category Name'**
  String get noCategoryName;

  /// No description provided for @thereAreNoProductsInThisSubcategoryYet.
  ///
  /// In en, this message translates to:
  /// **'There are no products in this subcategory yet.'**
  String get thereAreNoProductsInThisSubcategoryYet;

  /// No description provided for @availableBalance.
  ///
  /// In en, this message translates to:
  /// **'Available Balance'**
  String get availableBalance;

  /// No description provided for @commentIsRequired.
  ///
  /// In en, this message translates to:
  /// **'Comment is required'**
  String get commentIsRequired;

  /// No description provided for @pleaseRateYourDriver.
  ///
  /// In en, this message translates to:
  /// **'Please rate your driver'**
  String get pleaseRateYourDriver;

  /// No description provided for @noChatAvailable.
  ///
  /// In en, this message translates to:
  /// **'No Chat Available'**
  String get noChatAvailable;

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

  /// No description provided for @noMessagesYet.
  ///
  /// In en, this message translates to:
  /// **'No messages yet'**
  String get noMessagesYet;

  /// No description provided for @heyCanYouGiveMeMoreInformation.
  ///
  /// In en, this message translates to:
  /// **'Hey can you give me more information'**
  String get heyCanYouGiveMeMoreInformation;

  /// No description provided for @you.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get you;

  /// No description provided for @noBannersAvailable.
  ///
  /// In en, this message translates to:
  /// **'No banners available'**
  String get noBannersAvailable;

  /// No description provided for @hi.
  ///
  /// In en, this message translates to:
  /// **'Hi'**
  String get hi;

  /// No description provided for @say.
  ///
  /// In en, this message translates to:
  /// **'Say'**
  String get say;

  /// No description provided for @chooseAnOption.
  ///
  /// In en, this message translates to:
  /// **'Choose an option'**
  String get chooseAnOption;

  /// No description provided for @camera.
  ///
  /// In en, this message translates to:
  /// **'Camera'**
  String get camera;

  /// No description provided for @gallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get gallery;

  /// No description provided for @biddingEnded.
  ///
  /// In en, this message translates to:
  /// **'Bidding Ended'**
  String get biddingEnded;

  /// No description provided for @theBiddingPeriodForThisTripHasEnded.
  ///
  /// In en, this message translates to:
  /// **'The bidding period for this trip has ended.'**
  String get theBiddingPeriodForThisTripHasEnded;

  /// No description provided for @backToHome.
  ///
  /// In en, this message translates to:
  /// **'Back to Home'**
  String get backToHome;

  /// No description provided for @totalChats.
  ///
  /// In en, this message translates to:
  /// **'Total Chats'**
  String get totalChats;

  /// No description provided for @cancleTrip.
  ///
  /// In en, this message translates to:
  /// **'Cancel Trip'**
  String get cancleTrip;

  /// No description provided for @writeYourMessageHere.
  ///
  /// In en, this message translates to:
  /// **'Write your message here...'**
  String get writeYourMessageHere;

  /// No description provided for @lengthXWidthXHeight.
  ///
  /// In en, this message translates to:
  /// **'Length X Width X Height'**
  String get lengthXWidthXHeight;

  /// No description provided for @noDetailsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No details available'**
  String get noDetailsAvailable;

  /// No description provided for @totalDeliveries.
  ///
  /// In en, this message translates to:
  /// **'Total Deliveries'**
  String get totalDeliveries;

  /// No description provided for @experience.
  ///
  /// In en, this message translates to:
  /// **'Experience'**
  String get experience;

  /// No description provided for @licensePlateNumber.
  ///
  /// In en, this message translates to:
  /// **'License Plate Number'**
  String get licensePlateNumber;

  /// No description provided for @vehicleType.
  ///
  /// In en, this message translates to:
  /// **'Vehicle Type'**
  String get vehicleType;

  /// No description provided for @userReviews.
  ///
  /// In en, this message translates to:
  /// **'User Reviews'**
  String get userReviews;

  /// No description provided for @noReviewsForThisDriver.
  ///
  /// In en, this message translates to:
  /// **'No reviews for this driver'**
  String get noReviewsForThisDriver;

  /// No description provided for @selectDriver.
  ///
  /// In en, this message translates to:
  /// **'Select Driver'**
  String get selectDriver;

  /// No description provided for @bidPrice.
  ///
  /// In en, this message translates to:
  /// **'Bid Price'**
  String get bidPrice;

  /// No description provided for @noDesription.
  ///
  /// In en, this message translates to:
  /// **'No desription'**
  String get noDesription;

  /// No description provided for @descriptionMustBeAtLeast5Characters.
  ///
  /// In en, this message translates to:
  /// **'Description must be at least 5 characters'**
  String get descriptionMustBeAtLeast5Characters;

  /// No description provided for @maximum250CharactersAllowed.
  ///
  /// In en, this message translates to:
  /// **'Maximum 250 characters allowed'**
  String get maximum250CharactersAllowed;

  /// No description provided for @descriptionCannotBeOnlyNumbers.
  ///
  /// In en, this message translates to:
  /// **'Description cannot be only numbers'**
  String get descriptionCannotBeOnlyNumbers;

  /// No description provided for @enterAValidDescription.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid description'**
  String get enterAValidDescription;

  /// No description provided for @cannotExceed1000cm.
  ///
  /// In en, this message translates to:
  /// **'Cannot exceed 1000 cm'**
  String get cannotExceed1000cm;

  /// No description provided for @mustBeGreaterThan0.
  ///
  /// In en, this message translates to:
  /// **'Must be greater than 0'**
  String get mustBeGreaterThan0;

  /// No description provided for @enterValid.
  ///
  /// In en, this message translates to:
  /// **'Enter valid'**
  String get enterValid;

  /// No description provided for @maximumWeightIs50000kg.
  ///
  /// In en, this message translates to:
  /// **'Maximum weight is 50,000 kg'**
  String get maximumWeightIs50000kg;

  /// No description provided for @minimumWeightIs05kg.
  ///
  /// In en, this message translates to:
  /// **'Minimum weight is 0.5 kg'**
  String get minimumWeightIs05kg;

  /// No description provided for @enterValidWeight.
  ///
  /// In en, this message translates to:
  /// **'Enter valid weight'**
  String get enterValidWeight;

  /// No description provided for @selectVehicleToContinue.
  ///
  /// In en, this message translates to:
  /// **'Please select a vehicle to continue'**
  String get selectVehicleToContinue;

  /// No description provided for @tripCompletedChatStatus.
  ///
  /// In en, this message translates to:
  /// **'Trip Complete: You cannot chat, only see old messages'**
  String get tripCompletedChatStatus;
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
