// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get login_welcomeBack => 'वापसी पर स्वागत है';

  @override
  String get login_subtitle => 'अपने TimeLeak खाते में साइन इन करें';

  @override
  String get login_phoneLabel => 'फ़ोन';

  @override
  String get login_passwordLabel => 'पासवर्ड';

  @override
  String get login_forgotPassword => 'पासवर्ड भूल गए?';

  @override
  String get login_signIn => 'साइन इन करें';

  @override
  String get login_noAccount => 'खाता नहीं है?';

  @override
  String get login_registerLink => 'साइन अप करें';

  @override
  String get register_title => 'पंजीकरण';

  @override
  String get register_phoneSubtitle =>
      'सत्यापन कोड पाने के लिए अपना फ़ोन नंबर दर्ज करें';

  @override
  String get register_phoneLabel => 'फ़ोन नंबर';

  @override
  String get register_getCode => 'कोड पाएँ';

  @override
  String get register_errorEnterPhone => 'अपना फ़ोन नंबर दर्ज करें';

  @override
  String get register_verifyTitle => 'सत्यापन';

  @override
  String register_verifySubtitle(String phone) {
    return 'हमने $phone पर कोड भेजा है';
  }

  @override
  String get register_smsCodeLabel => 'SMS कोड';

  @override
  String get register_resendCode => 'कोड दोबारा भेजें';

  @override
  String get register_confirm => 'पुष्टि करें';

  @override
  String get register_errorEnterFullCode => 'पूरा कोड दर्ज करें';

  @override
  String get register_passwordTitle => 'पासवर्ड बनाएँ';

  @override
  String get register_passwordSubtitle =>
      'मज़बूत पासवर्ड के लिए कम से कम 8 अक्षरों का उपयोग करें';

  @override
  String get register_confirmPasswordLabel => 'पासवर्ड की पुष्टि करें';

  @override
  String get register_complete => 'पंजीकरण पूरा करें';

  @override
  String get register_success => 'पंजीकरण सफल रहा!';

  @override
  String get register_errorFillAllFields => 'सभी फ़ील्ड भरें';

  @override
  String get register_errorPasswordsMismatch => 'पासवर्ड मेल नहीं खाते';

  @override
  String get register_errorPasswordTooShort => 'पासवर्ड बहुत छोटा है';

  @override
  String get reset_title => 'पासवर्ड पुनर्प्राप्ति';

  @override
  String get reset_subtitle =>
      'एक्सेस कोड पाने के लिए अपना फ़ोन नंबर दर्ज करें';

  @override
  String get reset_sendCode => 'कोड भेजें';

  @override
  String get reset_verifyTitle => 'सत्यापन कोड';

  @override
  String reset_verifySubtitle(String phone) {
    return 'हमने इसे इस नंबर पर भेजा है\n$phone';
  }

  @override
  String get reset_resendCode => 'फिर से भेजें';

  @override
  String get reset_continue => 'जारी रखें';

  @override
  String get reset_newPasswordTitle => 'नया पासवर्ड';

  @override
  String get reset_newPasswordSubtitle => 'अपने खाते के लिए नया पासवर्ड बनाएँ';

  @override
  String get reset_passwordHint => 'पासवर्ड';

  @override
  String get reset_confirmPasswordHint => 'पासवर्ड दोहराएँ';

  @override
  String get reset_updatePassword => 'पासवर्ड अपडेट करें';

  @override
  String get reset_success => 'पासवर्ड सफलतापूर्वक बदल गया!';

  @override
  String get reset_errorFillAllFields => 'सभी फ़ील्ड भरें';

  @override
  String get reset_errorPasswordsMismatch => 'पासवर्ड मेल नहीं खाते';

  @override
  String get pin_screenTitle => 'प्राधिकरण';

  @override
  String get pin_accessCode => 'एक्सेस कोड';

  @override
  String get pin_createCode => 'एक्सेस कोड बनाएँ';

  @override
  String get pin_confirmCode => 'कोड की पुष्टि करें';

  @override
  String get pin_wrongCode => 'गलत कोड';

  @override
  String get pin_codesDoNotMatch => 'कोड मेल नहीं खाते';

  @override
  String get pin_biometricReason => 'ऐप अनलॉक करें';

  @override
  String get drawer_settings => 'सेटिंग्स';

  @override
  String get drawer_language => 'भाषा';

  @override
  String get drawer_logout => 'लॉग आउट करें';

  @override
  String get drawer_logoutConfirmTitle => 'साइन आउट करें?';

  @override
  String get drawer_logoutConfirmBody =>
      'आपको अपने फ़ोन और पासवर्ड से फिर से साइन इन करना होगा।';

  @override
  String get drawer_logoutConfirmYes => 'साइन आउट करें';

  @override
  String get drawer_logoutConfirmCancel => 'रद्द करें';

  @override
  String get drawer_about => 'ऐप के बारे में';

  @override
  String get about_title => 'ऐप के बारे में';

  @override
  String get about_versionLabel => 'संस्करण';

  @override
  String get about_description =>
      'डॉक्यूमेंट की एक्सपायरी डेट या पर्सनल और काम से जुड़े कामों के बारे में भूल जाना!\n\nनतीजा: दिक्कतें, फालतू खर्चे, समय की बर्बादी, और मुनाफ़ा खोना!\n\nTimeLeak ऐप में, बस अपने कैलेंडर में ज़रूरी तारीख पर टास्क की जानकारी (फोटो/वीडियो/ऑडियो मैसेज/डॉक्यूमेंट) अटैच करने के लिए क्लिक करें!\n\nजब डेडलाइन पास आएगी, तो TimeLeak से एक ऑडियो और विज़ुअल नोटिफिकेशन आपके स्मार्टफोन पर आएगा।\n\nआप यह टास्क जानकारी किसी एम्प्लॉई, पति/पत्नी या बच्चों को भी फॉरवर्ड कर सकते हैं, और उन्हें टास्क दे सकते हैं!';

  @override
  String get about_reference => 'संदर्भ: Maksat Tleshov';

  @override
  String get about_privacyPolicy => 'गोपनीयता नीति';

  @override
  String get about_deleteAccount => 'खाता हटाएँ';

  @override
  String get about_deleteDialogTitle => 'खाता निष्क्रिय करें?';

  @override
  String get about_deleteDialogBody =>
      'आपका खाता निष्क्रिय कर दिया जाएगा। आप फिर से साइन इन नहीं कर पाएँगे।';

  @override
  String get about_deleteDialogConfirm => 'निष्क्रिय करें';

  @override
  String get about_deleteDialogCancel => 'रद्द करें';

  @override
  String get about_deleteErrorNoProfile =>
      'आपका प्रोफ़ाइल लोड नहीं हो सका। कृपया फिर से प्रयास करें।';

  @override
  String get about_deleteErrorForbidden =>
      'खाता निष्क्रिय नहीं किया जा सका: अनुमति नहीं है। कृपया सपोर्ट से संपर्क करें।';

  @override
  String get onboarding_title => 'भूल गए?';

  @override
  String get onboarding_page1_bullets =>
      '• ड्राइविंग लाइसेंस खत्म => जुर्माना, पुनः परीक्षा, वाहन जब्त\n• शादी की सालगिरह => घर पर समस्या';

  @override
  String get onboarding_page1_question => 'खुद को कैसे याद दिलाएँ?';

  @override
  String get onboarding_page1_conclusion => 'TimeLeak ऐप यह आपके लिए करेगा!';

  @override
  String get onboarding_page2_bullet =>
      '• टैक्स रिपोर्ट => लेखाकार और संगठन पर जुर्माना';

  @override
  String get onboarding_page2_conclusion =>
      'TimeLeak में फोटो, वीडियो, वॉइस या दस्तावेज़ चुनें — फिर सही तारीख पर टैप करें!';

  @override
  String get onboarding_next => 'आगे';

  @override
  String get onboarding_skip => 'छोड़ें';

  @override
  String calendar_defaultNoteTitle(String date) {
    return 'TimeLeak अनुस्मारक: $date — आपके पास एक नोट है';
  }

  @override
  String get calendar_reminderNotificationBody => 'आपके पास एक नोट है';

  @override
  String get calendar_cameraSheetTitle => 'कैमरा';

  @override
  String get calendar_cameraPhoto => 'फ़ोटो लें';

  @override
  String get calendar_cameraVideo => 'वीडियो रिकॉर्ड करें';

  @override
  String get calendar_selectDayFirst => 'पहले कैलेंडर में कोई दिन चुनें';

  @override
  String get calendar_status_fileSaved => 'फ़ाइल सहेजी गई';

  @override
  String get calendar_status_saveError => 'सहेजने में त्रुटि';

  @override
  String get calendar_status_fileDeleted => 'फ़ाइल हटाई गई';

  @override
  String get calendar_status_deleteError => 'हटाने में त्रुटि';

  @override
  String get calendar_status_fileExportedToDownloads => 'डाउनलोड में सहेजा गया';

  @override
  String get calendar_status_exportError => 'निर्यात में त्रुटि';

  @override
  String get calendar_action_onRepeat => 'दोहराव';

  @override
  String get calendar_action_delete => 'हटाएँ';

  @override
  String get calendar_deleteSeriesTitle => 'बार-बार होने वाला नोट हटाएँ?';

  @override
  String get calendar_deleteSeriesBody =>
      'यह नोट दोहराव की सभी तारीखों से हट जाएगा।';

  @override
  String get calendar_action_download => 'डाउनलोड';

  @override
  String get calendar_action_remind => 'याद दिलाएँ';

  @override
  String get calendar_status_reminderSaved => 'अनुस्मारक सहेजा गया';

  @override
  String calendar_recordingStatus(String duration) {
    return 'रिकॉर्डिंग: $duration';
  }

  @override
  String get calendar_reminderDialog_title => 'अनुस्मारक';

  @override
  String get calendar_reminderDialog_afterAttachTitle => 'मुझे याद दिलाएँ';

  @override
  String get calendar_reminderDialog_current => 'अभी:';

  @override
  String get calendar_reminderDialog_changeTo => 'बदलें';

  @override
  String get calendar_reminderDialog_yearly_title => 'वार्षिक';

  @override
  String get calendar_reminderDialog_yearly_subtitle => '365 दिनों में';

  @override
  String get calendar_reminderDialog_quarterly_title => 'त्रैमासिक';

  @override
  String get calendar_reminderDialog_quarterly_subtitle => '3 महीनों में';

  @override
  String get calendar_reminderDialog_monthly_title => 'मासिक';

  @override
  String get calendar_reminderDialog_monthly_subtitle => '30 दिनों में';

  @override
  String get calendar_reminderDialog_customDays_title => 'कस्टम';

  @override
  String get calendar_reminderDialog_customDays_subtitle =>
      'दिनों की संख्या दर्ज करें';

  @override
  String get calendar_reminderDialog_everyDay_title => 'हर दिन';

  @override
  String get calendar_reminderDialog_everyDay_subtitle => '24 घंटे में';

  @override
  String get calendar_reminderDialog_custom_title => 'कस्टम';

  @override
  String get calendar_reminderDialog_custom_subtitle =>
      'दिन, घंटे या मिनट बताएं';

  @override
  String get calendar_reminderDialog_unit_days => 'दिन';

  @override
  String get calendar_reminderDialog_unit_hours => 'घंटे';

  @override
  String get calendar_reminderDialog_unit_minutes => 'मिनट';

  @override
  String get calendar_reminderDialog_save => 'सहेजें';

  @override
  String get calendar_reminderDialog_setError => 'अनुस्मारक सेट नहीं हो सका';

  @override
  String get calendar_reminderLabel_notSet => 'सेट नहीं';

  @override
  String get calendar_reminderLabel_yearly => 'वार्षिक';

  @override
  String get calendar_reminderLabel_quarterly => 'त्रैमासिक';

  @override
  String get calendar_reminderLabel_monthly => 'मासिक';

  @override
  String get calendar_reminderLabel_everyDay => 'हर दिन';

  @override
  String calendar_reminderLabel_inDays(int count) {
    return '$count दिन में';
  }

  @override
  String calendar_reminderLabel_inHours(int count) {
    return '$count घंटे में';
  }

  @override
  String calendar_reminderLabel_inMinutes(int count) {
    return '$count मिनट में';
  }

  @override
  String get calendar_reminderDialog_hint_days => 'दिनों की संख्या';

  @override
  String get calendar_reminderDialog_hint_hours => 'घंटों की संख्या';

  @override
  String get calendar_reminderDialog_hint_minutes => 'मिनटों की संख्या';

  @override
  String get calendar_reminderDialog_suffix_days => 'दिन';

  @override
  String get calendar_reminderDialog_suffix_hours => 'घं';

  @override
  String get calendar_reminderDialog_suffix_minutes => 'मि';

  @override
  String get note_titleHeading => 'नोट का शीर्षक';

  @override
  String get note_editHeading => 'नोट संपादित करें';

  @override
  String note_recordingProgress(String elapsed, String limit) {
    return 'रिकॉर्डिंग $elapsed / $limit';
  }

  @override
  String get note_typeHeading => 'नोट का प्रकार';

  @override
  String get note_typeOneTime => 'एक बार का';

  @override
  String get note_typeRecurring => 'बार-बार होने वाला';

  @override
  String get note_recurrenceWeekly => 'साप्ताहिक';

  @override
  String get note_reminderDaysHint => 'कितने दिन पहले याद दिलाना है';

  @override
  String note_daysCount(int count) {
    return '$count दिन';
  }

  @override
  String get share_title => 'साझा करें';

  @override
  String share_message(String title, String url) {
    return '$title — TimeLeak में खोलें: $url';
  }

  @override
  String get share_errorNotSynced => 'यह नोट अभी सिंक नहीं हुआ है';

  @override
  String get share_errorCreateLink => 'लिंक नहीं बनाया जा सका';

  @override
  String get deepLink_errorOpenNote => 'इस लिंक से नोट नहीं खोला जा सका';

  @override
  String get media_errorFileNotFound => 'फ़ाइल नहीं मिली';

  @override
  String get media_errorOpenFile => 'फ़ाइल नहीं खोली जा सकी';

  @override
  String get update_title => 'अपडेट उपलब्ध है';

  @override
  String get update_action => 'अपडेट करें';

  @override
  String get update_later => 'बाद में';

  @override
  String password_reqMinLength(int count) {
    return 'कम से कम $count अक्षर';
  }

  @override
  String get password_reqUppercase => 'बड़ा अक्षर';

  @override
  String get password_reqDigit => 'अंक';

  @override
  String get password_reqSpecial => 'विशेष वर्ण';

  @override
  String get ads_label => 'विज्ञापन';

  @override
  String get notification_channelNotes => 'नोट अनुस्मारक';

  @override
  String get notification_channelNotesDescription => 'आपके नोट्स के अनुस्मारक';

  @override
  String get notification_channelBadge => 'ऐप बैज';

  @override
  String get notification_channelBadgeDescription =>
      'ऐप आइकन पर अनुस्मारकों की संख्या दिखाता है';

  @override
  String notification_noteCount(int count) {
    return '$count नोट';
  }

  @override
  String get auth_errorRequest => 'अनुरोध विफल रहा';

  @override
  String get auth_errorAccountDeactivated => 'खाता अक्षम है';

  @override
  String get auth_errorSignIn => 'साइन इन विफल रहा';

  @override
  String get auth_errorUnexpected => 'एक अप्रत्याशित त्रुटि हुई';

  @override
  String get auth_errorSendCode => 'कोड नहीं भेजा जा सका';

  @override
  String get auth_errorTelegramSession =>
      'Telegram सत्यापन शुरू नहीं किया जा सका';

  @override
  String get auth_errorInvalidCode => 'गलत कोड';

  @override
  String get auth_errorChangePassword => 'पासवर्ड नहीं बदला जा सका';

  @override
  String get auth_errorTooManyRequests => 'बहुत अधिक अनुरोध';

  @override
  String get auth_errorSendEmailCode => 'ईमेल से कोड नहीं भेजा जा सका';

  @override
  String get auth_errorTooManyAttempts => 'बहुत अधिक प्रयास';

  @override
  String get user_errorLoadProfile => 'आपकी प्रोफ़ाइल लोड नहीं हो सकी';
}
