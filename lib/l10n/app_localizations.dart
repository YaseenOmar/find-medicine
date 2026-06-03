import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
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
  ];

  /// No description provided for @medicine.
  ///
  /// In en, this message translates to:
  /// **'Medicine'**
  String get medicine;

  /// No description provided for @digitalHealthGateway.
  ///
  /// In en, this message translates to:
  /// **'Your digital gateway to better health'**
  String get digitalHealthGateway;

  /// No description provided for @welcome_description.
  ///
  /// In en, this message translates to:
  /// **'Your trusted health companion in Oman, connecting you with experts and simplifying your journey to better well-being.'**
  String get welcome_description;

  /// No description provided for @intro_title_1.
  ///
  /// In en, this message translates to:
  /// **'Your medicine, anytime 24/7'**
  String get intro_title_1;

  /// No description provided for @intro_desc_1.
  ///
  /// In en, this message translates to:
  /// **'Upload your prescription and get the right medicine easily and safely.'**
  String get intro_desc_1;

  /// No description provided for @intro_title_2.
  ///
  /// In en, this message translates to:
  /// **'Enjoy unbeatable value with lower prices'**
  String get intro_title_2;

  /// No description provided for @intro_desc_2.
  ///
  /// In en, this message translates to:
  /// **'Specialised healthcare on a single platform, making access simple for everyone, everywhere.'**
  String get intro_desc_2;

  /// No description provided for @intro_title_3.
  ///
  /// In en, this message translates to:
  /// **'Flexible plans tailored for you'**
  String get intro_title_3;

  /// No description provided for @intro_desc_3.
  ///
  /// In en, this message translates to:
  /// **'Easily manage and schedule all your prescriptions and find your medicine without hassle.'**
  String get intro_desc_3;

  /// No description provided for @intro_title_4.
  ///
  /// In en, this message translates to:
  /// **'Start saving today with instant savings'**
  String get intro_title_4;

  /// No description provided for @intro_desc_4.
  ///
  /// In en, this message translates to:
  /// **'Fast and easy access to your medicine using your prescription, whenever you need it.'**
  String get intro_desc_4;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @get_started.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get get_started;

  /// No description provided for @welcome_find_medicine.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Find Medicine'**
  String get welcome_find_medicine;

  /// No description provided for @noAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get noAccount;

  /// No description provided for @create_account.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get create_account;

  /// No description provided for @already_have_account.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? '**
  String get already_have_account;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @signup.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get signup;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password'**
  String get forgotPassword;

  /// No description provided for @stepRecover.
  ///
  /// In en, this message translates to:
  /// **'Recover'**
  String get stepRecover;

  /// No description provided for @stepVerify.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get stepVerify;

  /// No description provided for @stepReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get stepReset;

  /// No description provided for @enterEmailResetPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter your email address and we’ll send you a verification code to reset your password.'**
  String get enterEmailResetPassword;

  /// No description provided for @sendRecoveryLink.
  ///
  /// In en, this message translates to:
  /// **'Send verification code'**
  String get sendRecoveryLink;

  /// No description provided for @verifyCode.
  ///
  /// In en, this message translates to:
  /// **'Verify Code'**
  String get verifyCode;

  /// No description provided for @enterVerificationCode.
  ///
  /// In en, this message translates to:
  /// **'Enter verification code'**
  String get enterVerificationCode;

  /// No description provided for @verificationCode.
  ///
  /// In en, this message translates to:
  /// **'Verification code'**
  String get verificationCode;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @resetPassword.
  ///
  /// In en, this message translates to:
  /// **'Reset Password'**
  String get resetPassword;

  /// No description provided for @createNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Create new password'**
  String get createNewPassword;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get newPassword;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get confirmPassword;

  /// No description provided for @codeEmpty.
  ///
  /// In en, this message translates to:
  /// **'Please enter the verification code'**
  String get codeEmpty;

  /// No description provided for @codeVerified.
  ///
  /// In en, this message translates to:
  /// **'Code verified successfully'**
  String get codeVerified;

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordsDoNotMatch;

  /// No description provided for @welcomeDescription.
  ///
  /// In en, this message translates to:
  /// **'Welcome! Since you are a new member, we just need some basic information'**
  String get welcomeDescription;

  /// No description provided for @appDescription.
  ///
  /// In en, this message translates to:
  /// **'Find your medicine easily and compare prices at nearby pharmacies.'**
  String get appDescription;

  /// No description provided for @firstName.
  ///
  /// In en, this message translates to:
  /// **'First Name'**
  String get firstName;

  /// No description provided for @lastName.
  ///
  /// In en, this message translates to:
  /// **'Last Name'**
  String get lastName;

  /// No description provided for @birthDate.
  ///
  /// In en, this message translates to:
  /// **'Birth Date'**
  String get birthDate;

  /// No description provided for @emailAddress.
  ///
  /// In en, this message translates to:
  /// **'Email Address'**
  String get emailAddress;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @rememberMe.
  ///
  /// In en, this message translates to:
  /// **'Remember Me'**
  String get rememberMe;

  /// No description provided for @agreeToTerms.
  ///
  /// In en, this message translates to:
  /// **'I agree to the terms and conditions'**
  String get agreeToTerms;

  /// No description provided for @termsNotAgreed.
  ///
  /// In en, this message translates to:
  /// **'Please agree to the terms and conditions to continue'**
  String get termsNotAgreed;

  /// No description provided for @firstNameEmpty.
  ///
  /// In en, this message translates to:
  /// **'Please enter your first name'**
  String get firstNameEmpty;

  /// No description provided for @lastNameEmpty.
  ///
  /// In en, this message translates to:
  /// **'Please enter your last name'**
  String get lastNameEmpty;

  /// No description provided for @birthDateEmpty.
  ///
  /// In en, this message translates to:
  /// **'Please select your birth date'**
  String get birthDateEmpty;

  /// No description provided for @emailEmpty.
  ///
  /// In en, this message translates to:
  /// **'Please enter your email address'**
  String get emailEmpty;

  /// No description provided for @invalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Invalid email address'**
  String get invalidEmail;

  /// No description provided for @passwordEmpty.
  ///
  /// In en, this message translates to:
  /// **'Please enter your password'**
  String get passwordEmpty;

  /// No description provided for @discountBannerTitle.
  ///
  /// In en, this message translates to:
  /// **'20% Off on any medicine'**
  String get discountBannerTitle;

  /// No description provided for @shopNow.
  ///
  /// In en, this message translates to:
  /// **'Shop Now'**
  String get shopNow;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @cart.
  ///
  /// In en, this message translates to:
  /// **'Cart'**
  String get cart;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @ourDoctors.
  ///
  /// In en, this message translates to:
  /// **'Our Doctors'**
  String get ourDoctors;

  /// No description provided for @viewAll.
  ///
  /// In en, this message translates to:
  /// **'View All'**
  String get viewAll;

  /// No description provided for @hello.
  ///
  /// In en, this message translates to:
  /// **'Hello'**
  String get hello;

  /// No description provided for @welcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Fined Medicine Gold!'**
  String get welcome;

  /// No description provided for @categories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get categories;

  /// No description provided for @most_sold_medicine.
  ///
  /// In en, this message translates to:
  /// **'Most Sold Medicine'**
  String get most_sold_medicine;

  /// No description provided for @blog.
  ///
  /// In en, this message translates to:
  /// **'Blog'**
  String get blog;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @choose_pack_size.
  ///
  /// In en, this message translates to:
  /// **'Choose pack size'**
  String get choose_pack_size;

  /// No description provided for @options.
  ///
  /// In en, this message translates to:
  /// **'Options'**
  String get options;

  /// No description provided for @add_to_cart.
  ///
  /// In en, this message translates to:
  /// **'Add to Cart'**
  String get add_to_cart;

  /// No description provided for @order_summary.
  ///
  /// In en, this message translates to:
  /// **'Order summary'**
  String get order_summary;

  /// No description provided for @sub_total.
  ///
  /// In en, this message translates to:
  /// **'Sub total'**
  String get sub_total;

  /// No description provided for @discount.
  ///
  /// In en, this message translates to:
  /// **'Discount'**
  String get discount;

  /// No description provided for @shipping_charge.
  ///
  /// In en, this message translates to:
  /// **'Shipping charge'**
  String get shipping_charge;

  /// No description provided for @total_amount.
  ///
  /// In en, this message translates to:
  /// **'Total Amount'**
  String get total_amount;

  /// No description provided for @checkout.
  ///
  /// In en, this message translates to:
  /// **'Checkout'**
  String get checkout;

  /// No description provided for @orderReceivedTitle.
  ///
  /// In en, this message translates to:
  /// **'Your order has been received'**
  String get orderReceivedTitle;

  /// No description provided for @orderReceivedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your order has been successfully completed.'**
  String get orderReceivedSubtitle;

  /// No description provided for @goToHomeButton.
  ///
  /// In en, this message translates to:
  /// **'Go to home'**
  String get goToHomeButton;

  /// No description provided for @pay_pal.
  ///
  /// In en, this message translates to:
  /// **'PayPal'**
  String get pay_pal;

  /// No description provided for @cash_delivery.
  ///
  /// In en, this message translates to:
  /// **'Cash on delivery'**
  String get cash_delivery;

  /// No description provided for @stripe.
  ///
  /// In en, this message translates to:
  /// **'Stripe'**
  String get stripe;

  /// No description provided for @payment.
  ///
  /// In en, this message translates to:
  /// **'Payment'**
  String get payment;

  /// No description provided for @payment_complete.
  ///
  /// In en, this message translates to:
  /// **'Payment Complete'**
  String get payment_complete;

  /// No description provided for @delivery_address.
  ///
  /// In en, this message translates to:
  /// **'Delivery Address'**
  String get delivery_address;

  /// No description provided for @add_new_address.
  ///
  /// In en, this message translates to:
  /// **'Add new address'**
  String get add_new_address;

  /// No description provided for @payment_method.
  ///
  /// In en, this message translates to:
  /// **'Payment Method'**
  String get payment_method;

  /// No description provided for @no_internet_connection.
  ///
  /// In en, this message translates to:
  /// **'No internet connection'**
  String get no_internet_connection;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @recent_searches.
  ///
  /// In en, this message translates to:
  /// **'Recent searches'**
  String get recent_searches;

  /// No description provided for @popular_search.
  ///
  /// In en, this message translates to:
  /// **'Popular Search'**
  String get popular_search;

  /// No description provided for @prescriptions.
  ///
  /// In en, this message translates to:
  /// **'Medical Prescriptions'**
  String get prescriptions;

  /// No description provided for @addPrescriptionTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Prescription'**
  String get addPrescriptionTitle;

  /// No description provided for @addPrescriptionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Upload your prescription image for processing'**
  String get addPrescriptionSubtitle;

  /// No description provided for @addPrescriptionButton.
  ///
  /// In en, this message translates to:
  /// **'Upload Prescription'**
  String get addPrescriptionButton;

  /// No description provided for @fromGallery.
  ///
  /// In en, this message translates to:
  /// **'From Gallery'**
  String get fromGallery;

  /// No description provided for @fromCamera.
  ///
  /// In en, this message translates to:
  /// **'From Camera'**
  String get fromCamera;

  /// No description provided for @phone_number.
  ///
  /// In en, this message translates to:
  /// **'Phone Number'**
  String get phone_number;

  /// No description provided for @hospital.
  ///
  /// In en, this message translates to:
  /// **'Hospital'**
  String get hospital;

  /// No description provided for @doctor_bio.
  ///
  /// In en, this message translates to:
  /// **'Doctor Bio'**
  String get doctor_bio;

  /// No description provided for @phone_call.
  ///
  /// In en, this message translates to:
  /// **'Phone Call'**
  String get phone_call;

  /// No description provided for @whatsapp.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp'**
  String get whatsapp;

  /// No description provided for @servicesProvided.
  ///
  /// In en, this message translates to:
  /// **'Services Provided'**
  String get servicesProvided;

  /// No description provided for @working_hours.
  ///
  /// In en, this message translates to:
  /// **'Working Hours'**
  String get working_hours;

  /// No description provided for @patientsReviews.
  ///
  /// In en, this message translates to:
  /// **'Patients Reviews'**
  String get patientsReviews;

  /// No description provided for @reviews.
  ///
  /// In en, this message translates to:
  /// **'Reviews'**
  String get reviews;

  /// No description provided for @patients.
  ///
  /// In en, this message translates to:
  /// **'Patients'**
  String get patients;

  /// No description provided for @experience.
  ///
  /// In en, this message translates to:
  /// **'Experience'**
  String get experience;

  /// No description provided for @rating.
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get rating;

  /// No description provided for @yearsExperience.
  ///
  /// In en, this message translates to:
  /// **'Years Experience'**
  String get yearsExperience;

  /// No description provided for @bookNow.
  ///
  /// In en, this message translates to:
  /// **'Book Now'**
  String get bookNow;

  /// No description provided for @book_consultation.
  ///
  /// In en, this message translates to:
  /// **'Book Consultation'**
  String get book_consultation;

  /// No description provided for @select_time.
  ///
  /// In en, this message translates to:
  /// **'Select Time:'**
  String get select_time;

  /// No description provided for @pleaseSelectDateTimeFirst.
  ///
  /// In en, this message translates to:
  /// **'Please select the date and time first'**
  String get pleaseSelectDateTimeFirst;

  /// No description provided for @appointment.
  ///
  /// In en, this message translates to:
  /// **'Appointment'**
  String get appointment;

  /// No description provided for @details.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get details;

  /// No description provided for @medical_reports.
  ///
  /// In en, this message translates to:
  /// **'Medical Reports'**
  String get medical_reports;

  /// No description provided for @button_confirm_booking.
  ///
  /// In en, this message translates to:
  /// **'Confirm Booking'**
  String get button_confirm_booking;

  /// No description provided for @searchDoctor.
  ///
  /// In en, this message translates to:
  /// **'Search for a doctor'**
  String get searchDoctor;

  /// No description provided for @searchByNameOrSpecialty.
  ///
  /// In en, this message translates to:
  /// **'Search by name or specialty...'**
  String get searchByNameOrSpecialty;

  /// No description provided for @myConsultations.
  ///
  /// In en, this message translates to:
  /// **'My Consultations'**
  String get myConsultations;

  /// No description provided for @consults.
  ///
  /// In en, this message translates to:
  /// **'Consults'**
  String get consults;

  /// No description provided for @selection.
  ///
  /// In en, this message translates to:
  /// **'Selection'**
  String get selection;

  /// No description provided for @confirmation.
  ///
  /// In en, this message translates to:
  /// **'Confirmation'**
  String get confirmation;

  /// No description provided for @continueToConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Continue to Confirmation'**
  String get continueToConfirmation;

  /// No description provided for @confirmOrderAndPayment.
  ///
  /// In en, this message translates to:
  /// **'Confirm Order & Payment'**
  String get confirmOrderAndPayment;

  /// No description provided for @deliveryAddress.
  ///
  /// In en, this message translates to:
  /// **'Delivery Address'**
  String get deliveryAddress;

  /// No description provided for @addNewAddress.
  ///
  /// In en, this message translates to:
  /// **'Add New Address'**
  String get addNewAddress;

  /// No description provided for @deliveryOptions.
  ///
  /// In en, this message translates to:
  /// **'Delivery Options'**
  String get deliveryOptions;

  /// No description provided for @paymentMethods.
  ///
  /// In en, this message translates to:
  /// **'Payment Methods'**
  String get paymentMethods;

  /// No description provided for @willBeDeliveredTo.
  ///
  /// In en, this message translates to:
  /// **'Will be delivered to'**
  String get willBeDeliveredTo;

  /// No description provided for @selectedPaymentMethod.
  ///
  /// In en, this message translates to:
  /// **'Selected Payment Method'**
  String get selectedPaymentMethod;

  /// No description provided for @alert.
  ///
  /// In en, this message translates to:
  /// **'Alert'**
  String get alert;

  /// No description provided for @fastDeliveryPaidNotice.
  ///
  /// In en, this message translates to:
  /// **'Fast delivery is a paid option and will be added to the total amount.'**
  String get fastDeliveryPaidNotice;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @cancel_confirmation.
  ///
  /// In en, this message translates to:
  /// **'Cancel Confirmation'**
  String get cancel_confirmation;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @normalDelivery.
  ///
  /// In en, this message translates to:
  /// **'Standard Delivery'**
  String get normalDelivery;

  /// No description provided for @fastDelivery.
  ///
  /// In en, this message translates to:
  /// **'Fast Delivery'**
  String get fastDelivery;

  /// No description provided for @free.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get free;

  /// No description provided for @paid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get paid;

  /// No description provided for @choose_images.
  ///
  /// In en, this message translates to:
  /// **'Choose Images'**
  String get choose_images;

  /// No description provided for @choose_pdf.
  ///
  /// In en, this message translates to:
  /// **'Choose PDF File'**
  String get choose_pdf;

  /// No description provided for @add_medical_reports.
  ///
  /// In en, this message translates to:
  /// **'Add Medical Reports'**
  String get add_medical_reports;

  /// No description provided for @preview_file.
  ///
  /// In en, this message translates to:
  /// **'Preview File'**
  String get preview_file;

  /// No description provided for @failed_to_open_pdf.
  ///
  /// In en, this message translates to:
  /// **'Failed to open PDF file'**
  String get failed_to_open_pdf;

  /// No description provided for @remaining_reports.
  ///
  /// In en, this message translates to:
  /// **'Remaining Reports'**
  String get remaining_reports;

  /// No description provided for @current_symptoms.
  ///
  /// In en, this message translates to:
  /// **'Current Symptoms'**
  String get current_symptoms;

  /// No description provided for @no_symptoms_follow_up.
  ///
  /// In en, this message translates to:
  /// **'No Symptoms (Follow-up Only)'**
  String get no_symptoms_follow_up;

  /// No description provided for @problem_duration.
  ///
  /// In en, this message translates to:
  /// **'Duration of the Problem'**
  String get problem_duration;

  /// No description provided for @previous_doctor_visit.
  ///
  /// In en, this message translates to:
  /// **'Have you visited a doctor for this problem before?'**
  String get previous_doctor_visit;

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

  /// No description provided for @medicine_or_procedure.
  ///
  /// In en, this message translates to:
  /// **'Medicine or Procedure (Optional)'**
  String get medicine_or_procedure;

  /// No description provided for @current_medicines.
  ///
  /// In en, this message translates to:
  /// **'Current Medicines'**
  String get current_medicines;

  /// No description provided for @medicine_names_or_none.
  ///
  /// In en, this message translates to:
  /// **'Enter medicine names or write \"None\"'**
  String get medicine_names_or_none;

  /// No description provided for @drug_allergy.
  ///
  /// In en, this message translates to:
  /// **'Do you have any drug allergies?'**
  String get drug_allergy;

  /// No description provided for @mention_medicine_name.
  ///
  /// In en, this message translates to:
  /// **'Mention the medicine name'**
  String get mention_medicine_name;

  /// No description provided for @my_account_health.
  ///
  /// In en, this message translates to:
  /// **'My Account & Health'**
  String get my_account_health;

  /// No description provided for @edit_profile.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get edit_profile;

  /// No description provided for @favorite_doctors.
  ///
  /// In en, this message translates to:
  /// **'Favorite Doctors'**
  String get favorite_doctors;

  /// No description provided for @choose_payment_method.
  ///
  /// In en, this message translates to:
  /// **'Choose Payment Method'**
  String get choose_payment_method;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @security.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get security;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @choose_language.
  ///
  /// In en, this message translates to:
  /// **'Choose Language'**
  String get choose_language;

  /// No description provided for @arabic.
  ///
  /// In en, this message translates to:
  /// **'Arabic'**
  String get arabic;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @support_help.
  ///
  /// In en, this message translates to:
  /// **'Support & Help'**
  String get support_help;

  /// No description provided for @help_center.
  ///
  /// In en, this message translates to:
  /// **'Help Center'**
  String get help_center;

  /// No description provided for @privacy_policy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get privacy_policy;

  /// No description provided for @delete_account.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get delete_account;

  /// No description provided for @delete_account_password_prompt.
  ///
  /// In en, this message translates to:
  /// **'To permanently delete your account, please enter your password.'**
  String get delete_account_password_prompt;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Log Out'**
  String get logout;

  /// No description provided for @exit.
  ///
  /// In en, this message translates to:
  /// **'Exit'**
  String get exit;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @join_now.
  ///
  /// In en, this message translates to:
  /// **'Join Now'**
  String get join_now;

  /// No description provided for @view_prescription.
  ///
  /// In en, this message translates to:
  /// **'View Prescription'**
  String get view_prescription;

  /// No description provided for @rate_doctor.
  ///
  /// In en, this message translates to:
  /// **'Rate Doctor'**
  String get rate_doctor;

  /// No description provided for @doctor_rating_question.
  ///
  /// In en, this message translates to:
  /// **'How would you rate the doctor?'**
  String get doctor_rating_question;

  /// No description provided for @experience_optional.
  ///
  /// In en, this message translates to:
  /// **'Tell us about your experience (optional)'**
  String get experience_optional;

  /// No description provided for @submit_rating.
  ///
  /// In en, this message translates to:
  /// **'Submit Rating'**
  String get submit_rating;

  /// No description provided for @book_again.
  ///
  /// In en, this message translates to:
  /// **'Book Again'**
  String get book_again;

  /// No description provided for @consultation_confirmed.
  ///
  /// In en, this message translates to:
  /// **'Consultation Request Confirmed'**
  String get consultation_confirmed;

  /// No description provided for @consultation_received_message.
  ///
  /// In en, this message translates to:
  /// **'Your request has been received and will be reviewed by the doctor at the scheduled time.\nYou will be notified once the consultation starts or if there are any updates.'**
  String get consultation_received_message;

  /// No description provided for @medical_prescription.
  ///
  /// In en, this message translates to:
  /// **'Medical Prescription'**
  String get medical_prescription;

  /// No description provided for @patient_name.
  ///
  /// In en, this message translates to:
  /// **'Patient Name:'**
  String get patient_name;

  /// No description provided for @issue_date.
  ///
  /// In en, this message translates to:
  /// **'Issue Date:'**
  String get issue_date;

  /// No description provided for @prescription_number.
  ///
  /// In en, this message translates to:
  /// **'Prescription Number:'**
  String get prescription_number;

  /// No description provided for @prescribed_meds.
  ///
  /// In en, this message translates to:
  /// **'Prescribed Medications (Rx)'**
  String get prescribed_meds;

  /// No description provided for @instructions.
  ///
  /// In en, this message translates to:
  /// **'Instructions:'**
  String get instructions;

  /// No description provided for @duration.
  ///
  /// In en, this message translates to:
  /// **'Duration:'**
  String get duration;

  /// No description provided for @notes.
  ///
  /// In en, this message translates to:
  /// **'Notes:'**
  String get notes;

  /// No description provided for @doctor_signature.
  ///
  /// In en, this message translates to:
  /// **'Doctor\'s Signature'**
  String get doctor_signature;

  /// No description provided for @order_prescribed_meds_now.
  ///
  /// In en, this message translates to:
  /// **'Order Prescribed Medications Now'**
  String get order_prescribed_meds_now;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @download_pdf.
  ///
  /// In en, this message translates to:
  /// **'Download PDF'**
  String get download_pdf;

  /// No description provided for @order_now.
  ///
  /// In en, this message translates to:
  /// **'Order Now'**
  String get order_now;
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
      <String>['ar', 'en'].contains(locale.languageCode);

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
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
