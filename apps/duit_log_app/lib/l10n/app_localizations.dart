import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ms.dart';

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
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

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
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ms')
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Duit Log App'**
  String get appTitle;

  /// No description provided for @appTitleShort.
  ///
  /// In en, this message translates to:
  /// **'Duit Log'**
  String get appTitleShort;

  /// No description provided for @and.
  ///
  /// In en, this message translates to:
  /// **'and'**
  String get and;

  /// No description provided for @page.
  ///
  /// In en, this message translates to:
  /// **'page'**
  String get page;

  /// No description provided for @errorMessage.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get errorMessage;

  /// No description provided for @emailAddress.
  ///
  /// In en, this message translates to:
  /// **'Email Address'**
  String get emailAddress;

  /// No description provided for @exampleEmailAddress.
  ///
  /// In en, this message translates to:
  /// **'name@example.com'**
  String get exampleEmailAddress;

  /// No description provided for @enteryouremailaddress.
  ///
  /// In en, this message translates to:
  /// **'Please enter your email address'**
  String get enteryouremailaddress;

  /// No description provided for @entervalidemailaddress.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email address'**
  String get entervalidemailaddress;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get signIn;

  /// No description provided for @signInfaceId.
  ///
  /// In en, this message translates to:
  /// **'Face ID'**
  String get signInfaceId;

  /// No description provided for @signIngoogle.
  ///
  /// In en, this message translates to:
  /// **'Google'**
  String get signIngoogle;

  /// No description provided for @signInWelcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome Back'**
  String get signInWelcomeBack;

  /// No description provided for @signInSignintomanagefinances.
  ///
  /// In en, this message translates to:
  /// **'Sign in to manage your finances'**
  String get signInSignintomanagefinances;

  /// No description provided for @signInEnteryourpassword.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get signInEnteryourpassword;

  /// No description provided for @signInPleaseenteryourpassword.
  ///
  /// In en, this message translates to:
  /// **'Please enter your password'**
  String get signInPleaseenteryourpassword;

  /// No description provided for @signInForgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password'**
  String get signInForgotPassword;

  /// No description provided for @signInOrcontinuewith.
  ///
  /// In en, this message translates to:
  /// **'Or continue with'**
  String get signInOrcontinuewith;

  /// No description provided for @signInDonthaveaccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account'**
  String get signInDonthaveaccount;

  /// No description provided for @signUp.
  ///
  /// In en, this message translates to:
  /// **'Sign Up'**
  String get signUp;

  /// No description provided for @signUpCreateAccount.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get signUpCreateAccount;

  /// No description provided for @signUpDesc.
  ///
  /// In en, this message translates to:
  /// **'Start managing your bills and expenses smarter'**
  String get signUpDesc;

  /// No description provided for @signUpPleaseAccept.
  ///
  /// In en, this message translates to:
  /// **'Please accept the'**
  String get signUpPleaseAccept;

  /// No description provided for @signUpAgreeTo.
  ///
  /// In en, this message translates to:
  /// **'I agree to the'**
  String get signUpAgreeTo;

  /// No description provided for @signUpTermofService.
  ///
  /// In en, this message translates to:
  /// **'Terms of Service'**
  String get signUpTermofService;

  /// No description provided for @signUpPrivacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get signUpPrivacyPolicy;

  /// No description provided for @signUpNotConfiguredYet.
  ///
  /// In en, this message translates to:
  /// **'is not configured yet'**
  String get signUpNotConfiguredYet;

  /// No description provided for @signUpFullName.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get signUpFullName;

  /// No description provided for @signUpPleaseFullName.
  ///
  /// In en, this message translates to:
  /// **'Please enter your full name'**
  String get signUpPleaseFullName;

  /// No description provided for @signUpCreatestrongpassword.
  ///
  /// In en, this message translates to:
  /// **'Create a strong password'**
  String get signUpCreatestrongpassword;

  /// No description provided for @signUpPleaseenterapassword.
  ///
  /// In en, this message translates to:
  /// **'Please enter a password'**
  String get signUpPleaseenterapassword;

  /// No description provided for @signUpPasswordatleastcharacters.
  ///
  /// In en, this message translates to:
  /// **'Password must contain at least 8 characters'**
  String get signUpPasswordatleastcharacters;

  /// No description provided for @signUpConfirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm Password'**
  String get signUpConfirmPassword;

  /// No description provided for @signUpReenterpassword.
  ///
  /// In en, this message translates to:
  /// **'Re-enter your password'**
  String get signUpReenterpassword;

  /// No description provided for @signUpConfirmyourpassword.
  ///
  /// In en, this message translates to:
  /// **'Please confirm your password'**
  String get signUpConfirmyourpassword;

  /// No description provided for @signUpPasswordsdonotmatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get signUpPasswordsdonotmatch;

  /// No description provided for @signUpMessage.
  ///
  /// In en, this message translates to:
  /// **'Please check your email to confirm your account'**
  String get signUpMessage;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot Password'**
  String get forgotPassword;

  /// No description provided for @forgotPasswordDesc.
  ///
  /// In en, this message translates to:
  /// **'No worries! Enter the email address associated with your account and we will send you a link to reset your password'**
  String get forgotPasswordDesc;

  /// No description provided for @forgotPasswordEnteremailaddress.
  ///
  /// In en, this message translates to:
  /// **'Enter your email address'**
  String get forgotPasswordEnteremailaddress;

  /// No description provided for @forgotPasswordSendrResetLink.
  ///
  /// In en, this message translates to:
  /// **'Send Reset Link'**
  String get forgotPasswordSendrResetLink;

  /// No description provided for @forgotPasswordMessage.
  ///
  /// In en, this message translates to:
  /// **'If an account exists for that email, we will send a password reset link'**
  String get forgotPasswordMessage;

  /// No description provided for @resetPassword.
  ///
  /// In en, this message translates to:
  /// **'Reset Password'**
  String get resetPassword;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'ms'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en': return AppLocalizationsEn();
    case 'ms': return AppLocalizationsMs();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
