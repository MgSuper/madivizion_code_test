// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Burmese (`my`).
class AppLocalizationsMy extends AppLocalizations {
  AppLocalizationsMy([String locale = 'my']) : super(locale);

  @override
  String get appName => 'J\'Donuts';

  @override
  String get homeTitle => 'ပင်မ';

  @override
  String get settings => 'ဆက်တင်';

  @override
  String get changeLanguage => 'ဘာသာစကားပြောင်းရန်';

  @override
  String get appearance => 'အသွင်အပြင်';

  @override
  String get light => 'အလင်းရောင်';

  @override
  String get dark => 'အမှောင်';

  @override
  String get auto => 'အလိုအလျောက်';

  @override
  String get next => 'ရှေ့သို့';

  @override
  String get getStarted => 'စတင်လိုက်ကြရအောင်';

  @override
  String get birthdayQuestion => 'သင့်မွေးနေ့က ဘယ်နေ့လဲ။';

  @override
  String get enterDateOfBirth => 'သင့်မွေးသက္ကရာဇ်ကို ဖြည့်သွင်းပါ။';

  @override
  String get month => 'လ';

  @override
  String get selectMonth => 'လကို ရွေးချယ်ပါ';

  @override
  String get day => 'ရက်';

  @override
  String get selectDay => 'ရက်ကို ရွေးချယ်ပါ';

  @override
  String get year => 'နှစ်';

  @override
  String get selectYear => 'နှစ်ကို ရွေးချယ်ပါ';

  @override
  String get continueLabel => 'ဆက်လက်လုပ်ဆောင်ရန်';

  @override
  String get goToLogin => 'အကောင့်ဝင်ရန်';

  @override
  String get nameQuestion => 'သင့်နာမည်က ဘယ်လိုခေါ်ပါသလဲ။';

  @override
  String get enterNameDescription =>
      'သင့်ကို ခေါ်စေချင်တဲ့ နာမည်ကို ဖြည့်သွင်းပေးပါ။';

  @override
  String get firstName => 'အမည်';

  @override
  String get enterFirstName => 'သင့်အမည်ကို ဖြည့်သွင်းပါ';

  @override
  String get lastName => 'မျိုးရိုးအမည်';

  @override
  String get enterLastName => 'သင့်မျိုးရိုးအမည်ကို ဖြည့်သွင်းပါ';

  @override
  String get verifyPhoneNumber => 'သင့်ဖုန်းနံပါတ်ကို အတည်ပြုပါ';

  @override
  String verificationCodeSentTo(String phoneNumber) {
    return 'ပို့ထားသော ဂဏန်း ၆ လုံးပါ အတည်ပြုကုဒ်ကို $phoneNumber တွင် စစ်ဆေးပါ';
  }

  @override
  String get tooManyIncorrectAttempts =>
      'ကုဒ်ကို အကြိမ်များစွာ မှားယွင်းစွာ ဖြည့်သွင်းထားပါသည်။ ကုဒ်အသစ်တစ်ခု ပြန်လည်တောင်းခံပါ။';

  @override
  String get verifyingCode => 'ကုဒ်ကို အတည်ပြုနေပါသည်...';

  @override
  String resendCodeIn(String seconds) {
    return 'ကုဒ်အသစ် ပြန်တောင်းနိုင်ရန် $seconds စောင့်ပါ';
  }

  @override
  String get didntReceiveCode => 'အတည်ပြုကုဒ် မရရှိဘူးလား။';

  @override
  String get demoVerificationCode => 'စမ်းသပ်ရန် အတည်ပြုကုဒ်: 123456';

  @override
  String get createAccount => 'အကောင့်အသစ် ဖန်တီးရန်';

  @override
  String get welcomeBack => 'ပြန်လည်ကြိုဆိုပါတယ်';

  @override
  String get enterPhoneToGetStarted =>
      'စတင်အသုံးပြုရန် သင့်ဖုန်းနံပါတ်ကို ဖြည့်သွင်းပါ။';

  @override
  String get enterPhoneToContinue =>
      'ဆက်လက်လုပ်ဆောင်ရန် သင့်ဖုန်းနံပါတ်ကို ဖြည့်သွင်းပါ။';

  @override
  String get phoneNumber => 'ဖုန်းနံပါတ်';

  @override
  String get numberNotRegistered =>
      'ဤဖုန်းနံပါတ်ဖြင့် အကောင့်ဖွင့်ထားခြင်း မရှိသေးပါ။';

  @override
  String get createAnAccount => 'အကောင့်အသစ် ဖွင့်ရန်';

  @override
  String get dontHaveAccount => 'အကောင့်မရှိသေးဘူးလား။';

  @override
  String get signUp => 'အကောင့်ဖွင့်ရန်';

  @override
  String get welcomeToJDonuts => 'J’Donuts မှ ကြိုဆိုပါတယ်!';

  @override
  String welcomeToJDonutsWithName(String name) {
    return 'J’Donuts မှ ကြိုဆိုပါတယ်၊ $name ရေ!';
  }

  @override
  String get accountReadyDescription =>
      'သင့်အကောင့်ကို အောင်မြင်စွာ ဖန်တီးပြီးပါပြီ။ နေ့ရက်တိုင်းကို ပိုမိုချိုမြိန်စေဖို့ အတူတူဖြတ်သန်းကြရအောင်။';

  @override
  String get letsExplore => 'စတင်လေ့လာကြမယ်';

  @override
  String get rewards => 'ဆုများ';

  @override
  String get profile => 'ကိုယ်ရေး';

  @override
  String get wallet => 'အိတ်';

  @override
  String get offlineMessage =>
      'အင်တာနက်ချိတ်ဆက်မှု မရှိပါ။ သိမ်းဆည်းထားသော အချက်အလက်များကို ပြသနေပါသည်။';

  @override
  String get exploreNow => 'ယခုပဲ လေ့လာကြည့်ပါ';

  @override
  String get orderOnline => 'အွန်လိုင်းမှ မှာယူရန်';

  @override
  String get nearbyShops => 'အနီးအနားရှိ ဆိုင်များ';

  @override
  String get retry => 'ထပ်မံကြိုးစားရန်';

  @override
  String get seasonalSpecials => 'ရာသီအလိုက် အထူးမီနူးများ';

  @override
  String get popular => 'လူကြိုက်များသော မုန့်များ 🔥';

  @override
  String get orderAgain => 'ထပ်မံမှာယူရန်';

  @override
  String get roundFoodForEveryMood =>
      'စိတ်ခံစားချက်တိုင်းအတွက် အဝိုင်းပုံ မုန့်လေးများ';

  @override
  String get favoriteTreatsDescription =>
      'သင်နှစ်သက်တဲ့ J’Donuts မုန့်လေးတွေကို အဆင့်အနည်းငယ်နဲ့ အလွယ်တကူ မှာယူနိုင်ပါပြီ။';

  @override
  String get letsGetStarted => 'စတင်လိုက်ကြရအောင်';

  @override
  String get logIn => 'အကောင့်ဝင်ရန်';

  @override
  String get orContinueWith =>
      'သို့မဟုတ် အခြားနည်းလမ်းဖြင့် ဆက်လက်လုပ်ဆောင်ရန်';

  @override
  String get addToCart => 'ခြင်းထဲသို့ ထည့်ရန်';

  @override
  String get whatsThis => 'ဒါက ဘာလဲ။';

  @override
  String get newBadge => 'အသစ်';

  @override
  String get noChallengesAvailable => 'လောလောဆယ် စိန်ခေါ်မှုများ မရှိသေးပါ။';

  @override
  String get comingSoon => 'မကြာမီလာမည်!';

  @override
  String get giftsComingSoonDescription =>
      'စိတ်လှုပ်ရှားစရာကောင်းတဲ့ လက်ဆောင်များနှင့် ဆုလက်ဆောင်များ မကြာမီ ရောက်ရှိလာတော့မှာပါ။';

  @override
  String get jDonutsRewards => 'J\'Donuts ဆုလက်ဆောင်များ';

  @override
  String get totalPoints => 'စုစုပေါင်း အမှတ်များ';

  @override
  String get eatMoreEarnMore => 'များများစား၊ အမှတ်များများရ';

  @override
  String get gift => 'လက်ဆောင်';

  @override
  String get silver => 'ငွေအဆင့်';

  @override
  String get gold => 'ရွှေအဆင့်';

  @override
  String get platinum => 'ပလက်တီနမ်အဆင့်';

  @override
  String get currentTier => 'သင် လက်ရှိရောက်ရှိနေသော အဆင့်';

  @override
  String get nextTier => 'သင့်ရဲ့ နောက်ထပ်အဆင့်';

  @override
  String get upcomingTier => 'မကြာမီ ဒီအဆင့်ကို ရောက်ရှိတော့မှာပါ';

  @override
  String get memberInformationUnavailable => 'အသင်းဝင်အချက်အလက်ကို ရယူ၍မရပါ။';

  @override
  String get logoutConfirmation => 'သင့်အကောင့်မှ ထွက်ရန် သေချာပါသလား။';

  @override
  String get logoutQuestion => 'အကောင့်ထွက်မည်လား။';

  @override
  String get cancel => 'မလုပ်တော့ပါ';

  @override
  String get logOut => 'အကောင့်ထွက်ရန်';

  @override
  String get logoutFailed =>
      'အကောင့်မှ ထွက်၍မရပါ။ ကျေးဇူးပြု၍ ထပ်မံကြိုးစားပါ။';
}
