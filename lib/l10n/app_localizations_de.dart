// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get login_welcomeBack => 'Willkommen zurück';

  @override
  String get login_subtitle => 'Melden Sie sich bei Ihrem TimeLeak-Konto an';

  @override
  String get login_phoneLabel => 'Telefon';

  @override
  String get login_passwordLabel => 'Passwort';

  @override
  String get login_forgotPassword => 'Passwort vergessen?';

  @override
  String get login_signIn => 'Anmelden';

  @override
  String get login_noAccount => 'Kein Konto?';

  @override
  String get login_registerLink => 'Registrieren';

  @override
  String get register_title => 'Registrierung';

  @override
  String get register_phoneSubtitle =>
      'Geben Sie Ihre Telefonnummer ein, um einen Bestätigungscode zu erhalten';

  @override
  String get register_phoneLabel => 'Telefonnummer';

  @override
  String get register_getCode => 'Code anfordern';

  @override
  String get register_errorEnterPhone => 'Geben Sie Ihre Telefonnummer ein';

  @override
  String get register_verifyTitle => 'Bestätigung';

  @override
  String register_verifySubtitle(String phone) {
    return 'Wir haben einen Code an $phone gesendet';
  }

  @override
  String get register_smsCodeLabel => 'SMS-Code';

  @override
  String get register_resendCode => 'Code erneut senden';

  @override
  String get register_confirm => 'Bestätigen';

  @override
  String get register_errorEnterFullCode =>
      'Geben Sie den vollständigen Code ein';

  @override
  String get register_passwordTitle => 'Passwort erstellen';

  @override
  String get register_passwordSubtitle =>
      'Verwenden Sie mindestens 8 Zeichen für ein sicheres Passwort';

  @override
  String get register_confirmPasswordLabel => 'Passwort bestätigen';

  @override
  String get register_complete => 'Registrierung abschließen';

  @override
  String get register_success => 'Registrierung erfolgreich!';

  @override
  String get register_errorFillAllFields => 'Füllen Sie alle Felder aus';

  @override
  String get register_errorPasswordsMismatch =>
      'Die Passwörter stimmen nicht überein';

  @override
  String get register_errorPasswordTooShort => 'Das Passwort ist zu kurz';

  @override
  String get reset_title => 'Passwort wiederherstellen';

  @override
  String get reset_subtitle =>
      'Geben Sie Ihre Telefonnummer ein, um einen Zugangscode zu erhalten';

  @override
  String get reset_sendCode => 'Code senden';

  @override
  String get reset_verifyTitle => 'Bestätigungscode';

  @override
  String reset_verifySubtitle(String phone) {
    return 'Wir haben ihn gesendet an\n$phone';
  }

  @override
  String get reset_resendCode => 'Erneut senden';

  @override
  String get reset_continue => 'Weiter';

  @override
  String get reset_newPasswordTitle => 'Neues Passwort';

  @override
  String get reset_newPasswordSubtitle =>
      'Erstellen Sie ein neues Passwort für Ihr Konto';

  @override
  String get reset_passwordHint => 'Passwort';

  @override
  String get reset_confirmPasswordHint => 'Passwort wiederholen';

  @override
  String get reset_updatePassword => 'Passwort aktualisieren';

  @override
  String get reset_success => 'Passwort erfolgreich geändert!';

  @override
  String get reset_errorFillAllFields => 'Füllen Sie alle Felder aus';

  @override
  String get reset_errorPasswordsMismatch =>
      'Die Passwörter stimmen nicht überein';

  @override
  String get pin_screenTitle => 'Anmeldung';

  @override
  String get pin_accessCode => 'Zugangscode';

  @override
  String get pin_createCode => 'Zugangscode erstellen';

  @override
  String get pin_confirmCode => 'Code bestätigen';

  @override
  String get pin_wrongCode => 'Falscher Code';

  @override
  String get pin_codesDoNotMatch => 'Die Codes stimmen nicht überein';

  @override
  String get pin_biometricReason => 'App entsperren';

  @override
  String get drawer_settings => 'Einstellungen';

  @override
  String get drawer_language => 'Sprache';

  @override
  String get drawer_logout => 'Abmelden';

  @override
  String get drawer_logoutConfirmTitle => 'Abmelden?';

  @override
  String get drawer_logoutConfirmBody =>
      'Sie müssen sich erneut mit Telefonnummer und Passwort anmelden.';

  @override
  String get drawer_logoutConfirmYes => 'Abmelden';

  @override
  String get drawer_logoutConfirmCancel => 'Abbrechen';

  @override
  String get drawer_about => 'Über die App';

  @override
  String get about_title => 'Über die App';

  @override
  String get about_versionLabel => 'Version';

  @override
  String get about_description =>
      'Vergessen Sie oft Fristen für Dokumente oder Termine – ob privat oder beruflich?\n\nDie Folge: Probleme, unnötige Ausgaben, Zeitverlust und entgangene Gewinne!\n\nMit der App „TimeLeak“ können Sie ganz einfach Informationen zu einem bestimmten Termin im Kalender hinterlegen – sei es ein Foto, ein Video, eine Sprachnachricht oder ein Dokument!\n\nSobald der Termin ansteht, erhalten Sie auf Ihrem Smartphone eine akustische und visuelle Benachrichtigung von TimeLeak.\n\nZudem können Sie diese Informationen an Mitarbeiter, Ihren Partner oder Ihre Kinder weiterleiten und ihnen so eine Aufgabe zuweisen!';

  @override
  String get about_reference => 'Referenz: Maksat Tleshov';

  @override
  String get about_privacyPolicy => 'Datenschutzerklärung';

  @override
  String get about_deleteAccount => 'Konto löschen';

  @override
  String get about_deleteDialogTitle => 'Konto deaktivieren?';

  @override
  String get about_deleteDialogBody =>
      'Ihr Konto wird deaktiviert. Danach können Sie sich nicht mehr anmelden.';

  @override
  String get about_deleteDialogConfirm => 'Deaktivieren';

  @override
  String get about_deleteDialogCancel => 'Abbrechen';

  @override
  String get about_deleteErrorNoProfile =>
      'Profil konnte nicht geladen werden. Bitte versuchen Sie es erneut.';

  @override
  String get about_deleteErrorForbidden =>
      'Konto konnte nicht deaktiviert werden: Zugriff verweigert. Bitte wenden Sie sich an den Support.';

  @override
  String get onboarding_title => 'Vergessen?';

  @override
  String get onboarding_page1_bullets =>
      '• abgelaufener Führerschein => Bußgeld, Nachprüfung, Abschleppplatz\n• Hochzeitstag => Ärger zu Hause';

  @override
  String get onboarding_page1_question => 'Wie erinnern Sie sich?';

  @override
  String get onboarding_page1_conclusion =>
      'Die TimeLeak-App macht das für Sie!';

  @override
  String get onboarding_page2_bullet =>
      '• Steuererklärung => Bußgelder für Buchhalter und Unternehmen';

  @override
  String get onboarding_page2_conclusion =>
      'In TimeLeak einfach Foto, Video, Sprachnachricht aufnehmen oder ein Dokument wählen — dann das passende Datum antippen!';

  @override
  String get onboarding_next => 'Weiter';

  @override
  String get onboarding_skip => 'Überspringen';

  @override
  String calendar_defaultNoteTitle(String date) {
    return 'Erinnerung von TimeLeak: $date — Sie haben eine Notiz';
  }

  @override
  String get calendar_reminderNotificationBody => 'Sie haben eine Notiz';

  @override
  String get calendar_cameraSheetTitle => 'Kamera';

  @override
  String get calendar_cameraPhoto => 'Foto aufnehmen';

  @override
  String get calendar_cameraVideo => 'Video aufnehmen';

  @override
  String get calendar_selectDayFirst =>
      'Wählen Sie zuerst einen Tag im Kalender aus';

  @override
  String get calendar_status_fileSaved => 'Datei gespeichert';

  @override
  String get calendar_status_saveError => 'Speichern fehlgeschlagen';

  @override
  String get calendar_status_fileDeleted => 'Datei gelöscht';

  @override
  String get calendar_status_deleteError => 'Löschen fehlgeschlagen';

  @override
  String get calendar_status_fileExportedToDownloads =>
      'In Downloads gespeichert';

  @override
  String get calendar_status_exportError => 'Export fehlgeschlagen';

  @override
  String get calendar_action_onRepeat => 'Wiederholen';

  @override
  String get calendar_action_delete => 'Löschen';

  @override
  String get calendar_deleteSeriesTitle => 'Wiederkehrende Notiz löschen?';

  @override
  String get calendar_deleteSeriesBody =>
      'Die Notiz wird an allen Wiederholungsterminen entfernt.';

  @override
  String get calendar_action_download => 'Herunterladen';

  @override
  String get calendar_action_remind => 'Erinnern';

  @override
  String get calendar_status_reminderSaved => 'Erinnerung gespeichert';

  @override
  String calendar_recordingStatus(String duration) {
    return 'Aufnahme: $duration';
  }

  @override
  String get calendar_reminderDialog_title => 'Erinnerung';

  @override
  String get calendar_reminderDialog_afterAttachTitle => 'Erinnere mich';

  @override
  String get calendar_reminderDialog_current => 'Jetzt:';

  @override
  String get calendar_reminderDialog_changeTo => 'Ändern zu';

  @override
  String get calendar_reminderDialog_yearly_title => 'Jährlich';

  @override
  String get calendar_reminderDialog_yearly_subtitle => 'In 365 Tagen';

  @override
  String get calendar_reminderDialog_quarterly_title => 'Vierteljährlich';

  @override
  String get calendar_reminderDialog_quarterly_subtitle => 'In 3 Monaten';

  @override
  String get calendar_reminderDialog_monthly_title => 'Monatlich';

  @override
  String get calendar_reminderDialog_monthly_subtitle => 'In 30 Tagen';

  @override
  String get calendar_reminderDialog_customDays_title => 'Benutzerdefiniert';

  @override
  String get calendar_reminderDialog_customDays_subtitle =>
      'Anzahl der Tage eingeben';

  @override
  String get calendar_reminderDialog_everyDay_title => 'Jeden Tag';

  @override
  String get calendar_reminderDialog_everyDay_subtitle => 'In 24 Stunden';

  @override
  String get calendar_reminderDialog_custom_title => 'Benutzerdefiniert';

  @override
  String get calendar_reminderDialog_custom_subtitle =>
      'Tage, Stunden oder Minuten angeben';

  @override
  String get calendar_reminderDialog_unit_days => 'Tage';

  @override
  String get calendar_reminderDialog_unit_hours => 'Stunden';

  @override
  String get calendar_reminderDialog_unit_minutes => 'Minuten';

  @override
  String get calendar_reminderDialog_save => 'Speichern';

  @override
  String get calendar_reminderDialog_setError =>
      'Erinnerung konnte nicht gesetzt werden';

  @override
  String get calendar_reminderLabel_notSet => 'Nicht gesetzt';

  @override
  String get calendar_reminderLabel_yearly => 'Jährlich';

  @override
  String get calendar_reminderLabel_quarterly => 'Vierteljährlich';

  @override
  String get calendar_reminderLabel_monthly => 'Monatlich';

  @override
  String get calendar_reminderLabel_everyDay => 'Jeden Tag';

  @override
  String calendar_reminderLabel_inDays(int count) {
    return 'In $count T.';
  }

  @override
  String calendar_reminderLabel_inHours(int count) {
    return 'In $count Std.';
  }

  @override
  String calendar_reminderLabel_inMinutes(int count) {
    return 'In $count Min.';
  }

  @override
  String get calendar_reminderDialog_hint_days => 'Anzahl der Tage';

  @override
  String get calendar_reminderDialog_hint_hours => 'Anzahl der Stunden';

  @override
  String get calendar_reminderDialog_hint_minutes => 'Anzahl der Minuten';

  @override
  String get calendar_reminderDialog_suffix_days => 'T';

  @override
  String get calendar_reminderDialog_suffix_hours => 'Std';

  @override
  String get calendar_reminderDialog_suffix_minutes => 'Min';

  @override
  String get note_titleHeading => 'Titel der Notiz';

  @override
  String get note_editHeading => 'Notiz bearbeiten';

  @override
  String note_recordingProgress(String elapsed, String limit) {
    return 'Aufnahme $elapsed / $limit';
  }

  @override
  String get note_typeHeading => 'Art der Notiz';

  @override
  String get note_typeOneTime => 'Einmalig';

  @override
  String get note_typeRecurring => 'Wiederkehrend';

  @override
  String get note_recurrenceWeekly => 'Wöchentlich';

  @override
  String get note_reminderDaysHint => 'Wie viele Tage vorher erinnern';

  @override
  String note_daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage',
      one: '1 Tag',
    );
    return '$_temp0';
  }

  @override
  String get share_title => 'Teilen';

  @override
  String share_message(String title, String url) {
    return '$title — In TimeLeak öffnen: $url';
  }

  @override
  String get share_errorNotSynced =>
      'Diese Notiz wurde noch nicht synchronisiert';

  @override
  String get share_errorCreateLink => 'Link konnte nicht erstellt werden';

  @override
  String get deepLink_errorOpenNote =>
      'Notiz konnte über diesen Link nicht geöffnet werden';

  @override
  String get media_errorFileNotFound => 'Datei nicht gefunden';

  @override
  String get media_errorOpenFile => 'Datei konnte nicht geöffnet werden';

  @override
  String get update_title => 'Update verfügbar';

  @override
  String get update_action => 'Aktualisieren';

  @override
  String get update_later => 'Später';

  @override
  String password_reqMinLength(int count) {
    return 'Mindestens $count Zeichen';
  }

  @override
  String get password_reqUppercase => 'Großbuchstabe';

  @override
  String get password_reqDigit => 'Ziffer';

  @override
  String get password_reqSpecial => 'Sonderzeichen';

  @override
  String get ads_label => 'Anzeige';

  @override
  String get notification_channelNotes => 'Notiz-Erinnerungen';

  @override
  String get notification_channelNotesDescription =>
      'Erinnerungen für Ihre Notizen';

  @override
  String get notification_channelBadge => 'App-Badge';

  @override
  String get notification_channelBadgeDescription =>
      'Zeigt die Anzahl der Erinnerungen auf dem App-Symbol an';

  @override
  String notification_noteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Notizen',
      one: '1 Notiz',
    );
    return '$_temp0';
  }

  @override
  String get auth_errorRequest => 'Anfrage fehlgeschlagen';

  @override
  String get auth_errorAccountDeactivated => 'Konto deaktiviert';

  @override
  String get auth_errorSignIn => 'Anmeldung fehlgeschlagen';

  @override
  String get auth_errorUnexpected => 'Ein unerwarteter Fehler ist aufgetreten';

  @override
  String get auth_errorSendCode => 'Code konnte nicht gesendet werden';

  @override
  String get auth_errorTelegramSession =>
      'Telegram-Bestätigung konnte nicht gestartet werden';

  @override
  String get auth_errorInvalidCode => 'Ungültiger Code';

  @override
  String get auth_errorChangePassword =>
      'Passwort konnte nicht geändert werden';

  @override
  String get auth_errorTooManyRequests => 'Zu viele Anfragen';

  @override
  String get auth_errorSendEmailCode =>
      'Code konnte nicht per E-Mail gesendet werden';

  @override
  String get auth_errorTooManyAttempts => 'Zu viele Versuche';

  @override
  String get user_errorLoadProfile => 'Profil konnte nicht geladen werden';
}
