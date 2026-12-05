import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_my.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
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
    Locale('en'),
    Locale('my'),
  ];

  /// The name of the application
  ///
  /// In en, this message translates to:
  /// **'J\'Donuts'**
  String get appName;

  /// Title for the home screen
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get homeTitle;

  /// Title for the settings screen
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// Label for the language selection option
  ///
  /// In en, this message translates to:
  /// **'Change Language'**
  String get changeLanguage;

  /// Label for the theme selection option
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// Label for the light theme selection option
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get light;

  /// Label for the dark theme selection option
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get dark;

  /// Label for the auto theme selection option
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get auto;

  /// Label for onboarding next
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// Label for onboarding getStarted
  ///
  /// In en, this message translates to:
  /// **'Let\'s Get Started'**
  String get getStarted;

  /// Question asking the member for their birthday
  ///
  /// In en, this message translates to:
  /// **'When is your birthday?'**
  String get birthdayQuestion;

  /// Instruction for entering date of birth
  ///
  /// In en, this message translates to:
  /// **'Enter your date of birth.'**
  String get enterDateOfBirth;

  /// Month field label
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get month;

  /// Hint for selecting a month
  ///
  /// In en, this message translates to:
  /// **'Select month'**
  String get selectMonth;

  /// Day field label
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get day;

  /// Hint for selecting a day
  ///
  /// In en, this message translates to:
  /// **'Select day'**
  String get selectDay;

  /// Year field label
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get year;

  /// Hint for selecting a year
  ///
  /// In en, this message translates to:
  /// **'Select year'**
  String get selectYear;

  /// Label for the continue button
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueLabel;

  /// Button label for navigating to login
  ///
  /// In en, this message translates to:
  /// **'GO TO LOGIN'**
  String get goToLogin;

  /// Question asking the member for their name
  ///
  /// In en, this message translates to:
  /// **'What is your name?'**
  String get nameQuestion;

  /// Instruction for entering the member's name
  ///
  /// In en, this message translates to:
  /// **'Please enter your name as you would like us to address you.'**
  String get enterNameDescription;

  /// First name field label
  ///
  /// In en, this message translates to:
  /// **'First name'**
  String get firstName;

  /// Hint for the first name field
  ///
  /// In en, this message translates to:
  /// **'Enter your first name'**
  String get enterFirstName;

  /// Last name field label
  ///
  /// In en, this message translates to:
  /// **'Last name'**
  String get lastName;

  /// Hint for the last name field
  ///
  /// In en, this message translates to:
  /// **'Enter your last name'**
  String get enterLastName;

  /// Title for phone number verification
  ///
  /// In en, this message translates to:
  /// **'Verify your phone number'**
  String get verifyPhoneNumber;

  /// Instruction showing where the verification code was sent
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit verification code sent to {phoneNumber}'**
  String verificationCodeSentTo(String phoneNumber);

  /// Error shown after too many incorrect verification attempts
  ///
  /// In en, this message translates to:
  /// **'Too many incorrect attempts. Please request a new code.'**
  String get tooManyIncorrectAttempts;

  /// Loading message while verifying the code
  ///
  /// In en, this message translates to:
  /// **'Verifying code...'**
  String get verifyingCode;

  /// Countdown before the verification code can be resent
  ///
  /// In en, this message translates to:
  /// **'Resend code in {seconds}'**
  String resendCodeIn(String seconds);

  /// Prompt asking whether the member received the verification code
  ///
  /// In en, this message translates to:
  /// **'Didn\'t receive the code?'**
  String get didntReceiveCode;

  /// Demo verification code displayed during development
  ///
  /// In en, this message translates to:
  /// **'Demo verification code: 123456'**
  String get demoVerificationCode;

  /// Title for account registration
  ///
  /// In en, this message translates to:
  /// **'Create your account'**
  String get createAccount;

  /// Welcome message for returning members
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get welcomeBack;

  /// Instruction for entering phone number during registration
  ///
  /// In en, this message translates to:
  /// **'Enter your phone number to get started.'**
  String get enterPhoneToGetStarted;

  /// Instruction for entering phone number during login
  ///
  /// In en, this message translates to:
  /// **'Enter your phone number to continue.'**
  String get enterPhoneToContinue;

  /// Phone number field label
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get phoneNumber;

  /// Message shown when a phone number has no registered account
  ///
  /// In en, this message translates to:
  /// **'This number is not registered yet.'**
  String get numberNotRegistered;

  /// Action to create a new account
  ///
  /// In en, this message translates to:
  /// **'Create an account'**
  String get createAnAccount;

  /// Prompt for members who do not have an account
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get dontHaveAccount;

  /// Action to register a new account
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get signUp;

  /// General welcome message after registration
  ///
  /// In en, this message translates to:
  /// **'Welcome to J’Donuts!'**
  String get welcomeToJDonuts;

  /// Personalized welcome message after registration
  ///
  /// In en, this message translates to:
  /// **'Welcome to J’Donuts, {name}!'**
  String welcomeToJDonutsWithName(String name);

  /// Description displayed after successful account registration
  ///
  /// In en, this message translates to:
  /// **'Your account is ready. Let’s make every mood a little sweeter.'**
  String get accountReadyDescription;

  /// Button to start exploring the application
  ///
  /// In en, this message translates to:
  /// **'LET\'S EXPLORE'**
  String get letsExplore;

  /// Rewards navigation label
  ///
  /// In en, this message translates to:
  /// **'Rewards'**
  String get rewards;

  /// Profile navigation label
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// Wallet navigation label
  ///
  /// In en, this message translates to:
  /// **'Wallet'**
  String get wallet;

  /// Banner displayed when the application is offline
  ///
  /// In en, this message translates to:
  /// **'You are offline. Showing saved data.'**
  String get offlineMessage;

  /// Button to explore available products
  ///
  /// In en, this message translates to:
  /// **'Explore now'**
  String get exploreNow;

  /// Button to start ordering online
  ///
  /// In en, this message translates to:
  /// **'Order online'**
  String get orderOnline;

  /// Title for nearby shop section
  ///
  /// In en, this message translates to:
  /// **'Nearby shops'**
  String get nearbyShops;

  /// Button to retry an unsuccessful operation
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// Title for seasonal special products section
  ///
  /// In en, this message translates to:
  /// **'Seasonal specials'**
  String get seasonalSpecials;

  /// Title for popular products section
  ///
  /// In en, this message translates to:
  /// **'Popular 🔥'**
  String get popular;

  /// Title for previously ordered products section
  ///
  /// In en, this message translates to:
  /// **'Order again'**
  String get orderAgain;

  /// Home screen promotional headline
  ///
  /// In en, this message translates to:
  /// **'Round food for every mood'**
  String get roundFoodForEveryMood;

  /// Home screen promotional description
  ///
  /// In en, this message translates to:
  /// **'Your favorite J’Donuts treats are just a few taps away.'**
  String get favoriteTreatsDescription;

  /// Call to action for getting started
  ///
  /// In en, this message translates to:
  /// **'Let’s get started'**
  String get letsGetStarted;

  /// Login action label
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get logIn;

  /// Label introducing alternative sign-in options
  ///
  /// In en, this message translates to:
  /// **'Or continue with'**
  String get orContinueWith;

  /// Button label for adding a product to cart
  ///
  /// In en, this message translates to:
  /// **'ADD TO CART'**
  String get addToCart;

  /// Label for additional product information
  ///
  /// In en, this message translates to:
  /// **'What\'s this?'**
  String get whatsThis;

  /// Badge displayed on new products
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get newBadge;

  /// Empty state message when there are no rewards challenges
  ///
  /// In en, this message translates to:
  /// **'No challenges available right now.'**
  String get noChallengesAvailable;

  /// Message for a feature that is not yet available
  ///
  /// In en, this message translates to:
  /// **'Coming Soon!'**
  String get comingSoon;

  /// Description for the upcoming gifts and rewards section
  ///
  /// In en, this message translates to:
  /// **'Exciting gifts and rewards are on their way.'**
  String get giftsComingSoonDescription;

  /// Title for the loyalty rewards screen
  ///
  /// In en, this message translates to:
  /// **'J\'Donuts Rewards'**
  String get jDonutsRewards;

  /// Label showing the member's total reward points
  ///
  /// In en, this message translates to:
  /// **'Total points'**
  String get totalPoints;

  /// Rewards tab label for earning points
  ///
  /// In en, this message translates to:
  /// **'Eat more earn more'**
  String get eatMoreEarnMore;

  /// Rewards gift tab label
  ///
  /// In en, this message translates to:
  /// **'Gift'**
  String get gift;

  /// Silver membership tier label
  ///
  /// In en, this message translates to:
  /// **'Silver'**
  String get silver;

  /// Gold membership tier label
  ///
  /// In en, this message translates to:
  /// **'Gold'**
  String get gold;

  /// Platinum membership tier label
  ///
  /// In en, this message translates to:
  /// **'Platinum'**
  String get platinum;

  /// Message displayed for the member's current loyalty tier
  ///
  /// In en, this message translates to:
  /// **'You\'re here now'**
  String get currentTier;

  /// Message displayed for the next loyalty tier
  ///
  /// In en, this message translates to:
  /// **'Your next tier'**
  String get nextTier;

  /// Message displayed for a future loyalty tier
  ///
  /// In en, this message translates to:
  /// **'You\'ll be here soon'**
  String get upcomingTier;

  /// Message shown when member information cannot be loaded
  ///
  /// In en, this message translates to:
  /// **'Member information not available'**
  String get memberInformationUnavailable;

  /// Confirmation message before logging out
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to log out of your account?'**
  String get logoutConfirmation;

  /// Title of the logout confirmation dialog
  ///
  /// In en, this message translates to:
  /// **'Log out?'**
  String get logoutQuestion;

  /// Cancel action label
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// Button label for logging out
  ///
  /// In en, this message translates to:
  /// **'Log Out'**
  String get logOut;

  /// Error message shown when logout fails
  ///
  /// In en, this message translates to:
  /// **'Unable to log out. Please try again.'**
  String get logoutFailed;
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
      <String>['en', 'my'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'my':
      return AppLocalizationsMy();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
