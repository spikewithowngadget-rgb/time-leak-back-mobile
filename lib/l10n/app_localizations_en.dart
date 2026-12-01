// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get login_welcomeBack => 'Welcome Back';

  @override
  String get login_subtitle => 'Sign in to your TimeLeak account';

  @override
  String get login_phoneLabel => 'Phone';

  @override
  String get login_passwordLabel => 'Password';

  @override
  String get login_forgotPassword => 'Forgot password?';

  @override
  String get login_signIn => 'Sign in';

  @override
  String get login_noAccount => 'No account? ';

  @override
  String get login_registerLink => 'Sign up';

  @override
  String get register_title => 'Registration';

  @override
  String get register_phoneSubtitle =>
      'Enter your phone number to receive a verification code';

  @override
  String get register_phoneLabel => 'Phone number';

  @override
  String get register_getCode => 'Get code';

  @override
  String get register_errorEnterPhone => 'Enter your phone number';

  @override
  String get register_verifyTitle => 'Verification';

  @override
  String register_verifySubtitle(String phone) {
    return 'We sent a code to $phone';
  }

  @override
  String get register_smsCodeLabel => 'SMS code';

  @override
  String get register_resendCode => 'Resend code';

  @override
  String get register_confirm => 'Confirm';

  @override
  String get register_errorEnterFullCode => 'Enter the full code';

  @override
  String get register_passwordTitle => 'Create a password';

  @override
  String get register_passwordSubtitle =>
      'Use at least 8 characters for a strong password';

  @override
  String get register_confirmPasswordLabel => 'Confirm password';

  @override
  String get register_complete => 'Complete registration';

  @override
  String get register_success => 'Registration successful!';

  @override
  String get register_errorFillAllFields => 'Fill in all fields';

  @override
  String get register_errorPasswordsMismatch => 'Passwords do not match';

  @override
  String get register_errorPasswordTooShort => 'Password is too short';

  @override
  String get reset_title => 'Password recovery';

  @override
  String get reset_subtitle =>
      'Enter your phone number to receive an access code';

  @override
  String get reset_sendCode => 'Send code';

  @override
  String get reset_verifyTitle => 'Verification code';

  @override
  String reset_verifySubtitle(String phone) {
    return 'We sent it to\n$phone';
  }

  @override
  String get reset_resendCode => 'Send again';

  @override
  String get reset_continue => 'Continue';

  @override
  String get reset_newPasswordTitle => 'New password';

  @override
  String get reset_newPasswordSubtitle =>
      'Create a new password for your account';

  @override
  String get reset_passwordHint => 'Password';

  @override
  String get reset_confirmPasswordHint => 'Repeat password';

  @override
  String get reset_updatePassword => 'Update password';

  @override
  String get reset_success => 'Password changed successfully!';

  @override
  String get reset_errorFillAllFields => 'Fill in all fields';

  @override
  String get reset_errorPasswordsMismatch => 'Passwords do not match';

  @override
  String get pin_screenTitle => 'Authorization';

  @override
  String get pin_accessCode => 'Access code';

  @override
  String get pin_createCode => 'Create access code';

  @override
  String get pin_confirmCode => 'Confirm code';

  @override
  String get pin_wrongCode => 'Wrong code';

  @override
  String get pin_codesDoNotMatch => 'Codes do not match';

  @override
  String get pin_biometricReason => 'Unlock the app';

  @override
  String get drawer_settings => 'Settings';

  @override
  String get drawer_language => 'Language';

  @override
  String get drawer_logout => 'Log out';

  @override
  String get drawer_logoutConfirmTitle => 'Sign out?';

  @override
  String get drawer_logoutConfirmBody =>
      'You will need to sign in with your phone and password again.';

  @override
  String get drawer_logoutConfirmYes => 'Sign out';

  @override
  String get drawer_logoutConfirmCancel => 'Cancel';

  @override
  String get drawer_about => 'About the app';

  @override
  String get about_title => 'About';

  @override
  String get about_versionLabel => 'Version';

  @override
  String get about_description =>
      'Do you ever lose track of document expiration dates or deadlines for personal or work-related tasks?\n\nThe result: problems, unnecessary expenses, wasted time, and missed opportunities!\n\nWith the TimeLeak app, you can easily attach information—such as photos, videos, audio messages, or documents—to any specific date in your calendar.\n\nWhen the deadline approaches, TimeLeak will send both an audible and a visual notification to your smartphone.\n\nYou can also share this information with colleagues, your spouse, or your children, effectively assigning tasks to them!';

  @override
  String get about_reference => 'Reference: Maksat Tleshov';

  @override
  String get about_privacyPolicy => 'Privacy Policy';

  @override
  String get about_deleteAccount => 'Delete account';

  @override
  String get about_deleteDialogTitle => 'Deactivate account?';

  @override
  String get about_deleteDialogBody =>
      'Your account will be deactivated. You will not be able to sign in again.';

  @override
  String get about_deleteDialogConfirm => 'Deactivate';

  @override
  String get about_deleteDialogCancel => 'Cancel';

  @override
  String get about_deleteErrorNoProfile =>
      'Could not load your profile. Please try again.';

  @override
  String get about_deleteErrorForbidden =>
      'Could not deactivate the account: access denied. Please contact support.';

  @override
  String get onboarding_title => 'Forgot?';

  @override
  String get onboarding_page1_bullets =>
      '• driver\'s license expired => fine, retake, impound lot\n• wedding anniversary => trouble at home';

  @override
  String get onboarding_page1_question => 'How do you remind yourself?';

  @override
  String get onboarding_page1_conclusion =>
      'The TimeLeak mobile app will do it for you!';

  @override
  String get onboarding_page2_bullet =>
      '• tax filing => fines for the accountant and the company';

  @override
  String get onboarding_page2_conclusion =>
      'In TimeLeak, just take a photo, video, or voice note, or pick a document — then tap the date you need!';

  @override
  String get onboarding_next => 'Next';

  @override
  String get onboarding_skip => 'Skip';

  @override
  String calendar_defaultNoteTitle(String date) {
    return 'Reminder from TimeLeak: $date — you have a note';
  }

  @override
  String get calendar_reminderNotificationBody => 'You have a note';

  @override
  String get calendar_cameraSheetTitle => 'Camera';

  @override
  String get calendar_cameraPhoto => 'Take photo';

  @override
  String get calendar_cameraVideo => 'Record video';

  @override
  String get calendar_selectDayFirst => 'Select a day on the calendar first';

  @override
  String get calendar_status_fileSaved => 'File saved';

  @override
  String get calendar_status_saveError => 'Save failed';

  @override
  String get calendar_status_fileDeleted => 'File deleted';

  @override
  String get calendar_status_deleteError => 'Delete failed';

  @override
  String get calendar_status_fileExportedToDownloads => 'Saved to Downloads';

  @override
  String get calendar_status_exportError => 'Export failed';

  @override
  String get calendar_action_onRepeat => 'On repeat';

  @override
  String get calendar_action_delete => 'Delete';

  @override
  String get calendar_deleteSeriesTitle => 'Delete recurring note?';

  @override
  String get calendar_deleteSeriesBody =>
      'The note will be removed from all repeat dates.';

  @override
  String get calendar_action_download => 'Download';

  @override
  String get calendar_action_remind => 'Remind';

  @override
  String get calendar_status_reminderSaved => 'Reminder saved';

  @override
  String calendar_recordingStatus(String duration) {
    return 'Recording: $duration';
  }

  @override
  String get calendar_reminderDialog_title => 'Reminder';

  @override
  String get calendar_reminderDialog_afterAttachTitle => 'Remind me';

  @override
  String get calendar_reminderDialog_current => 'Now:';

  @override
  String get calendar_reminderDialog_changeTo => 'Change to';

  @override
  String get calendar_reminderDialog_yearly_title => 'Annually';

  @override
  String get calendar_reminderDialog_yearly_subtitle => 'In 365 days';

  @override
  String get calendar_reminderDialog_quarterly_title => 'Quarterly';

  @override
  String get calendar_reminderDialog_quarterly_subtitle => 'In 3 months';

  @override
  String get calendar_reminderDialog_monthly_title => 'Monthly';

  @override
  String get calendar_reminderDialog_monthly_subtitle => 'In 30 days';

  @override
  String get calendar_reminderDialog_customDays_title => 'Custom';

  @override
  String get calendar_reminderDialog_customDays_subtitle =>
      'Enter number of days';

  @override
  String get calendar_reminderDialog_everyDay_title => 'Every day';

  @override
  String get calendar_reminderDialog_everyDay_subtitle => 'In 24 hours';

  @override
  String get calendar_reminderDialog_custom_title => 'Custom';

  @override
  String get calendar_reminderDialog_custom_subtitle =>
      'Specify days, hours, or minutes';

  @override
  String get calendar_reminderDialog_unit_days => 'Days';

  @override
  String get calendar_reminderDialog_unit_hours => 'Hours';

  @override
  String get calendar_reminderDialog_unit_minutes => 'Minutes';

  @override
  String get calendar_reminderDialog_save => 'Save';

  @override
  String get calendar_reminderDialog_setError => 'Could not set reminder';

  @override
  String get calendar_reminderLabel_notSet => 'Not set';

  @override
  String get calendar_reminderLabel_yearly => 'Annually';

  @override
  String get calendar_reminderLabel_quarterly => 'Quarterly';

  @override
  String get calendar_reminderLabel_monthly => 'Monthly';

  @override
  String get calendar_reminderLabel_everyDay => 'Every day';

  @override
  String calendar_reminderLabel_inDays(int count) {
    return 'In $count d.';
  }

  @override
  String calendar_reminderLabel_inHours(int count) {
    return 'In $count h.';
  }

  @override
  String calendar_reminderLabel_inMinutes(int count) {
    return 'In $count min.';
  }

  @override
  String get calendar_reminderDialog_hint_days => 'Number of days';

  @override
  String get calendar_reminderDialog_hint_hours => 'Number of hours';

  @override
  String get calendar_reminderDialog_hint_minutes => 'Number of minutes';

  @override
  String get calendar_reminderDialog_suffix_days => 'd';

  @override
  String get calendar_reminderDialog_suffix_hours => 'h';

  @override
  String get calendar_reminderDialog_suffix_minutes => 'min';

  @override
  String get note_titleHeading => 'Note title';

  @override
  String get note_editHeading => 'Edit note';

  @override
  String note_recordingProgress(String elapsed, String limit) {
    return 'Recording $elapsed / $limit';
  }

  @override
  String get note_typeHeading => 'Note type';

  @override
  String get note_typeOneTime => 'One-time';

  @override
  String get note_typeRecurring => 'Recurring';

  @override
  String get note_recurrenceWeekly => 'Weekly';

  @override
  String get note_reminderDaysHint => 'How many days in advance to remind you';

  @override
  String note_daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String get share_title => 'Share';

  @override
  String share_message(String title, String url) {
    return '$title — Open in TimeLeak: $url';
  }

  @override
  String get share_errorNotSynced => 'This note hasn\'t synced yet';

  @override
  String get share_errorCreateLink => 'Could not create the link';

  @override
  String get deepLink_errorOpenNote => 'Could not open the note from this link';

  @override
  String get media_errorFileNotFound => 'File not found';

  @override
  String get media_errorOpenFile => 'Could not open the file';

  @override
  String get update_title => 'Update available';

  @override
  String get update_action => 'Update';

  @override
  String get update_later => 'Later';

  @override
  String password_reqMinLength(int count) {
    return 'At least $count characters';
  }

  @override
  String get password_reqUppercase => 'Uppercase letter';

  @override
  String get password_reqDigit => 'Digit';

  @override
  String get password_reqSpecial => 'Special character';

  @override
  String get ads_label => 'Ad';

  @override
  String get notification_channelNotes => 'Note reminders';

  @override
  String get notification_channelNotesDescription => 'Reminders for your notes';

  @override
  String get notification_channelBadge => 'App badge';

  @override
  String get notification_channelBadgeDescription =>
      'Shows the reminder count on the app icon';

  @override
  String notification_noteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notes',
      one: '1 note',
    );
    return '$_temp0';
  }

  @override
  String get auth_errorRequest => 'Request failed';

  @override
  String get auth_errorAccountDeactivated => 'Account disabled';

  @override
  String get auth_errorSignIn => 'Sign-in failed';

  @override
  String get auth_errorUnexpected => 'An unexpected error occurred';

  @override
  String get auth_errorSendCode => 'Could not send the code';

  @override
  String get auth_errorTelegramSession =>
      'Could not start Telegram verification';

  @override
  String get auth_errorInvalidCode => 'Invalid code';

  @override
  String get auth_errorChangePassword => 'Could not change the password';

  @override
  String get auth_errorTooManyRequests => 'Too many requests';

  @override
  String get auth_errorSendEmailCode => 'Could not send the code by email';

  @override
  String get auth_errorTooManyAttempts => 'Too many attempts';

  @override
  String get user_errorLoadProfile => 'Could not load your profile';
}
