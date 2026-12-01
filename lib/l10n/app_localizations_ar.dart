// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get login_welcomeBack => 'مرحبًا بعودتك';

  @override
  String get login_subtitle => 'سجّل الدخول إلى حسابك في TimeLeak';

  @override
  String get login_phoneLabel => 'الهاتف';

  @override
  String get login_passwordLabel => 'كلمة المرور';

  @override
  String get login_forgotPassword => 'هل نسيت كلمة المرور؟';

  @override
  String get login_signIn => 'تسجيل الدخول';

  @override
  String get login_noAccount => 'ليس لديك حساب؟';

  @override
  String get login_registerLink => 'إنشاء حساب';

  @override
  String get register_title => 'التسجيل';

  @override
  String get register_phoneSubtitle => 'أدخل رقم هاتفك لتلقي رمز التحقق';

  @override
  String get register_phoneLabel => 'رقم الهاتف';

  @override
  String get register_getCode => 'الحصول على الرمز';

  @override
  String get register_errorEnterPhone => 'أدخل رقم هاتفك';

  @override
  String get register_verifyTitle => 'التحقق';

  @override
  String register_verifySubtitle(String phone) {
    return 'أرسلنا رمزًا إلى $phone';
  }

  @override
  String get register_smsCodeLabel => 'رمز الرسالة النصية';

  @override
  String get register_resendCode => 'إعادة إرسال الرمز';

  @override
  String get register_confirm => 'تأكيد';

  @override
  String get register_errorEnterFullCode => 'أدخل الرمز كاملًا';

  @override
  String get register_passwordTitle => 'أنشئ كلمة مرور';

  @override
  String get register_passwordSubtitle =>
      'استخدم 8 أحرف على الأقل لكلمة مرور قوية';

  @override
  String get register_confirmPasswordLabel => 'تأكيد كلمة المرور';

  @override
  String get register_complete => 'إكمال التسجيل';

  @override
  String get register_success => 'تم التسجيل بنجاح!';

  @override
  String get register_errorFillAllFields => 'املأ جميع الحقول';

  @override
  String get register_errorPasswordsMismatch => 'كلمتا المرور غير متطابقتين';

  @override
  String get register_errorPasswordTooShort => 'كلمة المرور قصيرة جدًا';

  @override
  String get reset_title => 'استعادة كلمة المرور';

  @override
  String get reset_subtitle => 'أدخل رقم هاتفك لتلقي رمز الوصول';

  @override
  String get reset_sendCode => 'إرسال الرمز';

  @override
  String get reset_verifyTitle => 'رمز التحقق';

  @override
  String reset_verifySubtitle(String phone) {
    return 'أرسلناه إلى\n$phone';
  }

  @override
  String get reset_resendCode => 'الإرسال مرة أخرى';

  @override
  String get reset_continue => 'متابعة';

  @override
  String get reset_newPasswordTitle => 'كلمة مرور جديدة';

  @override
  String get reset_newPasswordSubtitle => 'أنشئ كلمة مرور جديدة لحسابك';

  @override
  String get reset_passwordHint => 'كلمة المرور';

  @override
  String get reset_confirmPasswordHint => 'أعد إدخال كلمة المرور';

  @override
  String get reset_updatePassword => 'تحديث كلمة المرور';

  @override
  String get reset_success => 'تم تغيير كلمة المرور بنجاح!';

  @override
  String get reset_errorFillAllFields => 'املأ جميع الحقول';

  @override
  String get reset_errorPasswordsMismatch => 'كلمتا المرور غير متطابقتين';

  @override
  String get pin_screenTitle => 'التفويض';

  @override
  String get pin_accessCode => 'رمز الوصول';

  @override
  String get pin_createCode => 'أنشئ رمز الوصول';

  @override
  String get pin_confirmCode => 'تأكيد الرمز';

  @override
  String get pin_wrongCode => 'رمز خاطئ';

  @override
  String get pin_codesDoNotMatch => 'الرمزان غير متطابقين';

  @override
  String get pin_biometricReason => 'افتح قفل التطبيق';

  @override
  String get drawer_settings => 'الإعدادات';

  @override
  String get drawer_language => 'اللغة';

  @override
  String get drawer_logout => 'تسجيل الخروج';

  @override
  String get drawer_logoutConfirmTitle => 'تسجيل الخروج؟';

  @override
  String get drawer_logoutConfirmBody =>
      'ستحتاج إلى تسجيل الدخول مرة أخرى باستخدام هاتفك وكلمة المرور.';

  @override
  String get drawer_logoutConfirmYes => 'تسجيل الخروج';

  @override
  String get drawer_logoutConfirmCancel => 'إلغاء';

  @override
  String get drawer_about => 'حول التطبيق';

  @override
  String get about_title => 'حول التطبيق';

  @override
  String get about_versionLabel => 'الإصدار';

  @override
  String get about_description =>
      'نسيان مواعيد انتهاء صلاحية المستندات أو المهام، سواءً الشخصية أو المتعلقة بالعمل!\n\nالنتيجة: مشاكل، نفقات غير ضرورية، إهدار للوقت، وخسارة في الأرباح!\n\nفي تطبيق TimeLeak، ما عليك سوى النقر لإرفاق معلومات المهمة (صورة/فيديو/رسالة صوتية/مستند) بالتاريخ المطلوب في تقويمك!\n\nعند اقتراب الموعد النهائي، سيظهر إشعار صوتي ومرئي من TimeLeak على هاتفك الذكي.\n\nيمكنك أيضًا إعادة توجيه معلومات المهمة إلى موظف، أو زوج/زوجة، أو أطفال، وتكليفهم بها!';

  @override
  String get about_reference => 'المرجع: Maksat Tleshov';

  @override
  String get about_privacyPolicy => 'سياسة الخصوصية';

  @override
  String get about_deleteAccount => 'حذف الحساب';

  @override
  String get about_deleteDialogTitle => 'إلغاء تفعيل الحساب؟';

  @override
  String get about_deleteDialogBody =>
      'سيتم إلغاء تفعيل حسابك. لن تتمكن من تسجيل الدخول مرة أخرى.';

  @override
  String get about_deleteDialogConfirm => 'إلغاء التفعيل';

  @override
  String get about_deleteDialogCancel => 'إلغاء';

  @override
  String get about_deleteErrorNoProfile =>
      'تعذر تحميل ملفك الشخصي. حاول مرة أخرى.';

  @override
  String get about_deleteErrorForbidden =>
      'تعذر إلغاء تفعيل الحساب: تم رفض الوصول. يرجى التواصل مع الدعم.';

  @override
  String get onboarding_title => 'نسيت؟';

  @override
  String get onboarding_page1_bullets =>
      '• انتهاء رخصة القيادة => غرامة، إعادة امتحان، ساحبة\n• ذكرى الزواج => مشاكل في البيت';

  @override
  String get onboarding_page1_question => 'كيف تذكّر نفسك؟';

  @override
  String get onboarding_page1_conclusion => 'تطبيق TimeLeak سيتولى ذلك!';

  @override
  String get onboarding_page2_bullet =>
      '• إقرار ضريبي => غرامات على المحاسب والمؤسسة';

  @override
  String get onboarding_page2_conclusion =>
      'في TimeLeak التقط صورة أو فيديو أو رسالة صوتية أو اختر مستندًا — ثم انقر التاريخ المطلوب!';

  @override
  String get onboarding_next => 'التالي';

  @override
  String get onboarding_skip => 'تخطي';

  @override
  String calendar_defaultNoteTitle(String date) {
    return 'تذكير من TimeLeak: $date — لديك ملاحظة';
  }

  @override
  String get calendar_reminderNotificationBody => 'لديك ملاحظة';

  @override
  String get calendar_cameraSheetTitle => 'الكاميرا';

  @override
  String get calendar_cameraPhoto => 'التقاط صورة';

  @override
  String get calendar_cameraVideo => 'تسجيل فيديو';

  @override
  String get calendar_selectDayFirst => 'حدد يومًا في التقويم أولًا';

  @override
  String get calendar_status_fileSaved => 'تم حفظ الملف';

  @override
  String get calendar_status_saveError => 'فشل الحفظ';

  @override
  String get calendar_status_fileDeleted => 'تم حذف الملف';

  @override
  String get calendar_status_deleteError => 'فشل الحذف';

  @override
  String get calendar_status_fileExportedToDownloads => 'تم الحفظ في التنزيلات';

  @override
  String get calendar_status_exportError => 'فشل التصدير';

  @override
  String get calendar_action_onRepeat => 'تكرار';

  @override
  String get calendar_action_delete => 'حذف';

  @override
  String get calendar_deleteSeriesTitle => 'حذف الملاحظة المتكررة؟';

  @override
  String get calendar_deleteSeriesBody =>
      'ستُحذف الملاحظة من جميع تواريخ التكرار.';

  @override
  String get calendar_action_download => 'تنزيل';

  @override
  String get calendar_action_remind => 'تذكير';

  @override
  String get calendar_status_reminderSaved => 'تم حفظ التذكير';

  @override
  String calendar_recordingStatus(String duration) {
    return 'تسجيل: $duration';
  }

  @override
  String get calendar_reminderDialog_title => 'تذكير';

  @override
  String get calendar_reminderDialog_afterAttachTitle => 'ذكّرني';

  @override
  String get calendar_reminderDialog_current => 'الآن:';

  @override
  String get calendar_reminderDialog_changeTo => 'تغيير إلى';

  @override
  String get calendar_reminderDialog_yearly_title => 'سنويًا';

  @override
  String get calendar_reminderDialog_yearly_subtitle => 'بعد 365 يومًا';

  @override
  String get calendar_reminderDialog_quarterly_title => 'كل ثلاثة أشهر';

  @override
  String get calendar_reminderDialog_quarterly_subtitle => 'بعد 3 أشهر';

  @override
  String get calendar_reminderDialog_monthly_title => 'شهريًا';

  @override
  String get calendar_reminderDialog_monthly_subtitle => 'بعد 30 يومًا';

  @override
  String get calendar_reminderDialog_customDays_title => 'مخصص';

  @override
  String get calendar_reminderDialog_customDays_subtitle => 'أدخل عدد الأيام';

  @override
  String get calendar_reminderDialog_everyDay_title => 'كل يوم';

  @override
  String get calendar_reminderDialog_everyDay_subtitle => 'بعد 24 ساعة';

  @override
  String get calendar_reminderDialog_custom_title => 'مخصص';

  @override
  String get calendar_reminderDialog_custom_subtitle =>
      'حدد أيامًا أو ساعات أو دقائق';

  @override
  String get calendar_reminderDialog_unit_days => 'أيام';

  @override
  String get calendar_reminderDialog_unit_hours => 'ساعات';

  @override
  String get calendar_reminderDialog_unit_minutes => 'دقائق';

  @override
  String get calendar_reminderDialog_save => 'حفظ';

  @override
  String get calendar_reminderDialog_setError => 'تعذر ضبط التذكير';

  @override
  String get calendar_reminderLabel_notSet => 'غير مضبوط';

  @override
  String get calendar_reminderLabel_yearly => 'سنويًا';

  @override
  String get calendar_reminderLabel_quarterly => 'كل ثلاثة أشهر';

  @override
  String get calendar_reminderLabel_monthly => 'شهريًا';

  @override
  String get calendar_reminderLabel_everyDay => 'كل يوم';

  @override
  String calendar_reminderLabel_inDays(int count) {
    return 'بعد $count يوم';
  }

  @override
  String calendar_reminderLabel_inHours(int count) {
    return 'بعد $count ساعة';
  }

  @override
  String calendar_reminderLabel_inMinutes(int count) {
    return 'بعد $count دقيقة';
  }

  @override
  String get calendar_reminderDialog_hint_days => 'عدد الأيام';

  @override
  String get calendar_reminderDialog_hint_hours => 'عدد الساعات';

  @override
  String get calendar_reminderDialog_hint_minutes => 'عدد الدقائق';

  @override
  String get calendar_reminderDialog_suffix_days => 'يوم';

  @override
  String get calendar_reminderDialog_suffix_hours => 'ساعة';

  @override
  String get calendar_reminderDialog_suffix_minutes => 'دقيقة';

  @override
  String get note_titleHeading => 'عنوان الملاحظة';

  @override
  String get note_editHeading => 'تعديل الملاحظة';

  @override
  String note_recordingProgress(String elapsed, String limit) {
    return 'جارٍ التسجيل $elapsed / $limit';
  }

  @override
  String get note_typeHeading => 'نوع الملاحظة';

  @override
  String get note_typeOneTime => 'لمرة واحدة';

  @override
  String get note_typeRecurring => 'متكررة';

  @override
  String get note_recurrenceWeekly => 'أسبوعيًا';

  @override
  String get note_reminderDaysHint => 'قبل كم يومًا تريد التذكير';

  @override
  String note_daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count يوم',
      many: '$count يومًا',
      few: '$count أيام',
      two: 'يومان',
      one: 'يوم واحد',
      zero: '0 يوم',
    );
    return '$_temp0';
  }

  @override
  String get share_title => 'مشاركة';

  @override
  String share_message(String title, String url) {
    return '$title — افتح في TimeLeak: $url';
  }

  @override
  String get share_errorNotSynced => 'لم تتم مزامنة هذه الملاحظة بعد';

  @override
  String get share_errorCreateLink => 'تعذر إنشاء الرابط';

  @override
  String get deepLink_errorOpenNote => 'تعذر فتح الملاحظة من هذا الرابط';

  @override
  String get media_errorFileNotFound => 'الملف غير موجود';

  @override
  String get media_errorOpenFile => 'تعذر فتح الملف';

  @override
  String get update_title => 'يتوفر تحديث';

  @override
  String get update_action => 'تحديث';

  @override
  String get update_later => 'لاحقًا';

  @override
  String password_reqMinLength(int count) {
    return '$count أحرف على الأقل';
  }

  @override
  String get password_reqUppercase => 'حرف كبير';

  @override
  String get password_reqDigit => 'رقم';

  @override
  String get password_reqSpecial => 'رمز خاص';

  @override
  String get ads_label => 'إعلان';

  @override
  String get notification_channelNotes => 'تذكيرات الملاحظات';

  @override
  String get notification_channelNotesDescription => 'تذكيرات ملاحظاتك';

  @override
  String get notification_channelBadge => 'شارة التطبيق';

  @override
  String get notification_channelBadgeDescription =>
      'يعرض عدد التذكيرات على أيقونة التطبيق';

  @override
  String notification_noteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ملاحظة',
      many: '$count ملاحظة',
      few: '$count ملاحظات',
      two: 'ملاحظتان',
      one: 'ملاحظة واحدة',
      zero: '0 ملاحظة',
    );
    return '$_temp0';
  }

  @override
  String get auth_errorRequest => 'فشل الطلب';

  @override
  String get auth_errorAccountDeactivated => 'تم تعطيل الحساب';

  @override
  String get auth_errorSignIn => 'فشل تسجيل الدخول';

  @override
  String get auth_errorUnexpected => 'حدث خطأ غير متوقع';

  @override
  String get auth_errorSendCode => 'تعذر إرسال الرمز';

  @override
  String get auth_errorTelegramSession => 'تعذر بدء التحقق عبر Telegram';

  @override
  String get auth_errorInvalidCode => 'رمز غير صحيح';

  @override
  String get auth_errorChangePassword => 'تعذر تغيير كلمة المرور';

  @override
  String get auth_errorTooManyRequests => 'طلبات كثيرة جدًا';

  @override
  String get auth_errorSendEmailCode =>
      'تعذر إرسال الرمز عبر البريد الإلكتروني';

  @override
  String get auth_errorTooManyAttempts => 'محاولات كثيرة جدًا';

  @override
  String get user_errorLoadProfile => 'تعذر تحميل ملفك الشخصي';
}
