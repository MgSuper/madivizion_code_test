// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'J\'Donuts';

  @override
  String get homeTitle => 'Home';

  @override
  String get settings => 'Settings';

  @override
  String get changeLanguage => 'Change Language';

  @override
  String get appearance => 'Appearance';

  @override
  String get light => 'Light';

  @override
  String get dark => 'Dark';

  @override
  String get auto => 'Auto';

  @override
  String get next => 'Next';

  @override
  String get getStarted => 'Let\'s Get Started';

  @override
  String get birthdayQuestion => 'When is your birthday?';

  @override
  String get enterDateOfBirth => 'Enter your date of birth.';

  @override
  String get month => 'Month';

  @override
  String get selectMonth => 'Select month';

  @override
  String get day => 'Day';

  @override
  String get selectDay => 'Select day';

  @override
  String get year => 'Year';

  @override
  String get selectYear => 'Select year';

  @override
  String get continueLabel => 'Continue';

  @override
  String get goToLogin => 'GO TO LOGIN';

  @override
  String get nameQuestion => 'What is your name?';

  @override
  String get enterNameDescription =>
      'Please enter your name as you would like us to address you.';

  @override
  String get firstName => 'First name';

  @override
  String get enterFirstName => 'Enter your first name';

  @override
  String get lastName => 'Last name';

  @override
  String get enterLastName => 'Enter your last name';

  @override
  String get verifyPhoneNumber => 'Verify your phone number';

  @override
  String verificationCodeSentTo(String phoneNumber) {
    return 'Enter the 6-digit verification code sent to $phoneNumber';
  }

  @override
  String get tooManyIncorrectAttempts =>
      'Too many incorrect attempts. Please request a new code.';

  @override
  String get verifyingCode => 'Verifying code...';

  @override
  String resendCodeIn(String seconds) {
    return 'Resend code in $seconds';
  }

  @override
  String get didntReceiveCode => 'Didn\'t receive the code?';

  @override
  String get demoVerificationCode => 'Demo verification code: 123456';

  @override
  String get createAccount => 'Create your account';

  @override
  String get welcomeBack => 'Welcome back';

  @override
  String get enterPhoneToGetStarted =>
      'Enter your phone number to get started.';

  @override
  String get enterPhoneToContinue => 'Enter your phone number to continue.';

  @override
  String get phoneNumber => 'Phone number';

  @override
  String get numberNotRegistered => 'This number is not registered yet.';

  @override
  String get createAnAccount => 'Create an account';

  @override
  String get dontHaveAccount => 'Don\'t have an account?';

  @override
  String get signUp => 'Sign up';

  @override
  String get welcomeToJDonuts => 'Welcome to J’Donuts!';

  @override
  String welcomeToJDonutsWithName(String name) {
    return 'Welcome to J’Donuts, $name!';
  }

  @override
  String get accountReadyDescription =>
      'Your account is ready. Let’s make every mood a little sweeter.';

  @override
  String get letsExplore => 'LET\'S EXPLORE';

  @override
  String get rewards => 'Rewards';

  @override
  String get profile => 'Profile';

  @override
  String get wallet => 'Wallet';

  @override
  String get offlineMessage => 'You are offline. Showing saved data.';

  @override
  String get exploreNow => 'Explore now';

  @override
  String get orderOnline => 'Order online';

  @override
  String get nearbyShops => 'Nearby shops';

  @override
  String get retry => 'Retry';

  @override
  String get seasonalSpecials => 'Seasonal specials';

  @override
  String get popular => 'Popular 🔥';

  @override
  String get orderAgain => 'Order again';

  @override
  String get roundFoodForEveryMood => 'Round food for every mood';

  @override
  String get favoriteTreatsDescription =>
      'Your favorite J’Donuts treats are just a few taps away.';

  @override
  String get letsGetStarted => 'Let’s get started';

  @override
  String get logIn => 'Log in';

  @override
  String get orContinueWith => 'Or continue with';

  @override
  String get addToCart => 'ADD TO CART';

  @override
  String get whatsThis => 'What\'s this?';

  @override
  String get newBadge => 'New';

  @override
  String get noChallengesAvailable => 'No challenges available right now.';

  @override
  String get comingSoon => 'Coming Soon!';

  @override
  String get giftsComingSoonDescription =>
      'Exciting gifts and rewards are on their way.';

  @override
  String get jDonutsRewards => 'J\'Donuts Rewards';

  @override
  String get totalPoints => 'Total points';

  @override
  String get eatMoreEarnMore => 'Eat more earn more';

  @override
  String get gift => 'Gift';

  @override
  String get silver => 'Silver';

  @override
  String get gold => 'Gold';

  @override
  String get platinum => 'Platinum';

  @override
  String get currentTier => 'You\'re here now';

  @override
  String get nextTier => 'Your next tier';

  @override
  String get upcomingTier => 'You\'ll be here soon';

  @override
  String get memberInformationUnavailable => 'Member information not available';

  @override
  String get logoutConfirmation =>
      'Are you sure you want to log out of your account?';

  @override
  String get logoutQuestion => 'Log out?';

  @override
  String get cancel => 'Cancel';

  @override
  String get logOut => 'Log Out';

  @override
  String get logoutFailed => 'Unable to log out. Please try again.';
}
