import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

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
  static const List<Locale> supportedLocales = <Locale>[Locale('en')];

  /// The title of the application
  ///
  /// In en, this message translates to:
  /// **'Varnish'**
  String get appTitle;

  /// Label for the lamp switch when it is in the off position
  ///
  /// In en, this message translates to:
  /// **'OFF'**
  String get lampOff;

  /// Label for the lamp switch when it is in the on position
  ///
  /// In en, this message translates to:
  /// **'ON'**
  String get lampOn;

  /// Brand name displayed in the login screen header
  ///
  /// In en, this message translates to:
  /// **'VARNISH'**
  String get loginBrandName;

  /// Tagline displayed below the brand name on the login screen
  ///
  /// In en, this message translates to:
  /// **'Care for what keeps your home running.'**
  String get loginTagline;

  /// Heading on the login card
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get loginWelcomeTitle;

  /// Subtitle below the welcome heading on the login card
  ///
  /// In en, this message translates to:
  /// **'Log in to your account.'**
  String get loginWelcomeSubtitle;

  /// Label above the email text field
  ///
  /// In en, this message translates to:
  /// **'EMAIL'**
  String get loginEmailLabel;

  /// Placeholder text inside the email text field
  ///
  /// In en, this message translates to:
  /// **'you@example.com'**
  String get loginEmailHint;

  /// Label above the password text field
  ///
  /// In en, this message translates to:
  /// **'PASSWORD'**
  String get loginPasswordLabel;

  /// Placeholder text inside the password text field
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get loginPasswordHint;

  /// Label for the remember me checkbox
  ///
  /// In en, this message translates to:
  /// **'Remember me'**
  String get loginRememberMe;

  /// Text for the forgot password link
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get loginForgotPassword;

  /// Text on the primary login button
  ///
  /// In en, this message translates to:
  /// **'Log In'**
  String get loginButton;

  /// Divider text between the login button and social sign-in options
  ///
  /// In en, this message translates to:
  /// **'OR'**
  String get loginOrDivider;

  /// Text on the Google sign-in button
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get loginGoogleButton;

  /// Heading on the create account card at the bottom of the login screen
  ///
  /// In en, this message translates to:
  /// **'New to Varnish?'**
  String get loginNewToVarnish;

  /// Subtitle on the create account card
  ///
  /// In en, this message translates to:
  /// **'Create an account to get started.'**
  String get loginCreateAccountSubtitle;

  /// App bar title on the create account screen
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get createAccountTitle;

  /// Heading inside the create account form card
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get createAccountHeading;

  /// Subtitle below the heading on the create account form
  ///
  /// In en, this message translates to:
  /// **'Create your Varnish account.'**
  String get createAccountSubheading;

  /// Label above the email field on the create account screen
  ///
  /// In en, this message translates to:
  /// **'EMAIL'**
  String get createAccountEmailLabel;

  /// Label above the password field on the create account screen
  ///
  /// In en, this message translates to:
  /// **'PASSWORD'**
  String get createAccountPasswordLabel;

  /// Placeholder inside the password field on the create account screen
  ///
  /// In en, this message translates to:
  /// **'Create a password'**
  String get createAccountPasswordHint;

  /// Label above the confirm password field on the create account screen
  ///
  /// In en, this message translates to:
  /// **'CONFIRM PASSWORD'**
  String get createAccountConfirmPasswordLabel;

  /// Placeholder inside the confirm password field on the create account screen
  ///
  /// In en, this message translates to:
  /// **'Re-enter your password'**
  String get createAccountConfirmPasswordHint;

  /// Text on the submit button of the create account form
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get createAccountButton;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError('AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
