// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get login_welcomeBack => 'Bentornato';

  @override
  String get login_subtitle => 'Accedi al tuo account TimeLeak';

  @override
  String get login_phoneLabel => 'Telefono';

  @override
  String get login_passwordLabel => 'Password';

  @override
  String get login_forgotPassword => 'Password dimenticata?';

  @override
  String get login_signIn => 'Accedi';

  @override
  String get login_noAccount => 'Non hai un account?';

  @override
  String get login_registerLink => 'Registrati';

  @override
  String get register_title => 'Registrazione';

  @override
  String get register_phoneSubtitle =>
      'Inserisci il tuo numero di telefono per ricevere un codice di verifica';

  @override
  String get register_phoneLabel => 'Numero di telefono';

  @override
  String get register_getCode => 'Ottieni il codice';

  @override
  String get register_errorEnterPhone => 'Inserisci il numero di telefono';

  @override
  String get register_verifyTitle => 'Verifica';

  @override
  String register_verifySubtitle(String phone) {
    return 'Abbiamo inviato un codice a $phone';
  }

  @override
  String get register_smsCodeLabel => 'Codice SMS';

  @override
  String get register_resendCode => 'Invia di nuovo il codice';

  @override
  String get register_confirm => 'Conferma';

  @override
  String get register_errorEnterFullCode => 'Inserisci il codice completo';

  @override
  String get register_passwordTitle => 'Crea una password';

  @override
  String get register_passwordSubtitle =>
      'Usa almeno 8 caratteri per una password sicura';

  @override
  String get register_confirmPasswordLabel => 'Conferma password';

  @override
  String get register_complete => 'Completa la registrazione';

  @override
  String get register_success => 'Registrazione completata!';

  @override
  String get register_errorFillAllFields => 'Compila tutti i campi';

  @override
  String get register_errorPasswordsMismatch => 'Le password non coincidono';

  @override
  String get register_errorPasswordTooShort => 'La password è troppo corta';

  @override
  String get reset_title => 'Recupero password';

  @override
  String get reset_subtitle =>
      'Inserisci il tuo numero di telefono per ricevere un codice di accesso';

  @override
  String get reset_sendCode => 'Invia codice';

  @override
  String get reset_verifyTitle => 'Codice di verifica';

  @override
  String reset_verifySubtitle(String phone) {
    return 'L\'abbiamo inviato a\n$phone';
  }

  @override
  String get reset_resendCode => 'Invia di nuovo';

  @override
  String get reset_continue => 'Continua';

  @override
  String get reset_newPasswordTitle => 'Nuova password';

  @override
  String get reset_newPasswordSubtitle =>
      'Crea una nuova password per il tuo account';

  @override
  String get reset_passwordHint => 'Password';

  @override
  String get reset_confirmPasswordHint => 'Ripeti la password';

  @override
  String get reset_updatePassword => 'Aggiorna password';

  @override
  String get reset_success => 'Password modificata con successo!';

  @override
  String get reset_errorFillAllFields => 'Compila tutti i campi';

  @override
  String get reset_errorPasswordsMismatch => 'Le password non coincidono';

  @override
  String get pin_screenTitle => 'Autorizzazione';

  @override
  String get pin_accessCode => 'Codice di accesso';

  @override
  String get pin_createCode => 'Crea un codice di accesso';

  @override
  String get pin_confirmCode => 'Conferma il codice';

  @override
  String get pin_wrongCode => 'Codice errato';

  @override
  String get pin_codesDoNotMatch => 'I codici non coincidono';

  @override
  String get pin_biometricReason => 'Sblocca l\'app';

  @override
  String get drawer_settings => 'Impostazioni';

  @override
  String get drawer_language => 'Lingua';

  @override
  String get drawer_logout => 'Esci';

  @override
  String get drawer_logoutConfirmTitle => 'Esci dall\'app?';

  @override
  String get drawer_logoutConfirmBody =>
      'Dovrai accedere di nuovo con telefono e password.';

  @override
  String get drawer_logoutConfirmYes => 'Esci';

  @override
  String get drawer_logoutConfirmCancel => 'Annulla';

  @override
  String get drawer_about => 'Info sull’app';

  @override
  String get about_title => 'Informazioni';

  @override
  String get about_versionLabel => 'Versione';

  @override
  String get about_description =>
      'Dimenticare le date di scadenza dei documenti o le attività, sia personali che lavorative!\n\nIl risultato: problemi, spese inutili, tempo sprecato e mancati profitti!\n\nCon l\'app TimeLeak, basta un clic per allegare le informazioni relative all\'attività (foto/video/messaggio audio/documento) alla data di scadenza nel tuo calendario!\n\nQuando la scadenza si avvicina, riceverai una notifica audio e visiva da TimeLeak sul tuo smartphone.\n\nPuoi anche inoltrare queste informazioni a un dipendente, al coniuge o ai figli, assegnando loro l\'attività!';

  @override
  String get about_reference => 'Riferimento: Maksat Tleshov';

  @override
  String get about_privacyPolicy => 'Informativa sulla privacy';

  @override
  String get about_deleteAccount => 'Elimina account';

  @override
  String get about_deleteDialogTitle => 'Disattivare l’account?';

  @override
  String get about_deleteDialogBody =>
      'Il tuo account verrà disattivato. Non potrai più accedere.';

  @override
  String get about_deleteDialogConfirm => 'Disattiva';

  @override
  String get about_deleteDialogCancel => 'Annulla';

  @override
  String get about_deleteErrorNoProfile =>
      'Impossibile caricare il profilo. Riprova.';

  @override
  String get about_deleteErrorForbidden =>
      'Impossibile disattivare l\'account: accesso negato. Contatta l\'assistenza.';

  @override
  String get onboarding_title => 'Dimenticato?';

  @override
  String get onboarding_page1_bullets =>
      '• patente scaduta => multa, riesame, rimozione\n• anniversario di matrimonio => problemi a casa';

  @override
  String get onboarding_page1_question => 'Come te lo ricordi?';

  @override
  String get onboarding_page1_conclusion => 'L\'app TimeLeak lo fa per te!';

  @override
  String get onboarding_page2_bullet =>
      '• dichiarazione dei redditi => multe per commercialista e azienda';

  @override
  String get onboarding_page2_conclusion =>
      'In TimeLeak scatta foto, video, nota vocale o scegli un documento — poi tocca la data che ti serve!';

  @override
  String get onboarding_next => 'Avanti';

  @override
  String get onboarding_skip => 'Salta';

  @override
  String calendar_defaultNoteTitle(String date) {
    return 'Promemoria da TimeLeak: $date — hai una nota';
  }

  @override
  String get calendar_reminderNotificationBody => 'Hai una nota';

  @override
  String get calendar_cameraSheetTitle => 'Fotocamera';

  @override
  String get calendar_cameraPhoto => 'Scatta foto';

  @override
  String get calendar_cameraVideo => 'Registra video';

  @override
  String get calendar_selectDayFirst =>
      'Seleziona prima un giorno nel calendario';

  @override
  String get calendar_status_fileSaved => 'File salvato';

  @override
  String get calendar_status_saveError => 'Errore di salvataggio';

  @override
  String get calendar_status_fileDeleted => 'File eliminato';

  @override
  String get calendar_status_deleteError => 'Errore di eliminazione';

  @override
  String get calendar_status_fileExportedToDownloads => 'Salvato in Download';

  @override
  String get calendar_status_exportError => 'Errore di esportazione';

  @override
  String get calendar_action_onRepeat => 'In ripetizione';

  @override
  String get calendar_action_delete => 'Elimina';

  @override
  String get calendar_deleteSeriesTitle => 'Eliminare la nota ricorrente?';

  @override
  String get calendar_deleteSeriesBody =>
      'La nota verrà rimossa da tutte le date in cui si ripete.';

  @override
  String get calendar_action_download => 'Scarica';

  @override
  String get calendar_action_remind => 'Ricorda';

  @override
  String get calendar_status_reminderSaved => 'Promemoria salvato';

  @override
  String calendar_recordingStatus(String duration) {
    return 'Registrazione: $duration';
  }

  @override
  String get calendar_reminderDialog_title => 'Promemoria';

  @override
  String get calendar_reminderDialog_afterAttachTitle => 'Ricordami';

  @override
  String get calendar_reminderDialog_current => 'Ora:';

  @override
  String get calendar_reminderDialog_changeTo => 'Cambia a';

  @override
  String get calendar_reminderDialog_yearly_title => 'Annualmente';

  @override
  String get calendar_reminderDialog_yearly_subtitle => 'Tra 365 giorni';

  @override
  String get calendar_reminderDialog_quarterly_title => 'Trimestralmente';

  @override
  String get calendar_reminderDialog_quarterly_subtitle => 'Tra 3 mesi';

  @override
  String get calendar_reminderDialog_monthly_title => 'Mensilmente';

  @override
  String get calendar_reminderDialog_monthly_subtitle => 'Tra 30 giorni';

  @override
  String get calendar_reminderDialog_customDays_title => 'Personalizzato';

  @override
  String get calendar_reminderDialog_customDays_subtitle =>
      'Inserisci il numero di giorni';

  @override
  String get calendar_reminderDialog_everyDay_title => 'Ogni giorno';

  @override
  String get calendar_reminderDialog_everyDay_subtitle => 'Tra 24 ore';

  @override
  String get calendar_reminderDialog_custom_title => 'Personalizzato';

  @override
  String get calendar_reminderDialog_custom_subtitle =>
      'Specifica giorni, ore o minuti';

  @override
  String get calendar_reminderDialog_unit_days => 'Giorni';

  @override
  String get calendar_reminderDialog_unit_hours => 'Ore';

  @override
  String get calendar_reminderDialog_unit_minutes => 'Minuti';

  @override
  String get calendar_reminderDialog_save => 'Salva';

  @override
  String get calendar_reminderDialog_setError =>
      'Impossibile impostare il promemoria';

  @override
  String get calendar_reminderLabel_notSet => 'Non impostato';

  @override
  String get calendar_reminderLabel_yearly => 'Annualmente';

  @override
  String get calendar_reminderLabel_quarterly => 'Trimestralmente';

  @override
  String get calendar_reminderLabel_monthly => 'Mensilmente';

  @override
  String get calendar_reminderLabel_everyDay => 'Ogni giorno';

  @override
  String calendar_reminderLabel_inDays(int count) {
    return 'Tra $count g.';
  }

  @override
  String calendar_reminderLabel_inHours(int count) {
    return 'Tra $count h';
  }

  @override
  String calendar_reminderLabel_inMinutes(int count) {
    return 'Tra $count min';
  }

  @override
  String get calendar_reminderDialog_hint_days => 'Numero di giorni';

  @override
  String get calendar_reminderDialog_hint_hours => 'Numero di ore';

  @override
  String get calendar_reminderDialog_hint_minutes => 'Numero di minuti';

  @override
  String get calendar_reminderDialog_suffix_days => 'g';

  @override
  String get calendar_reminderDialog_suffix_hours => 'h';

  @override
  String get calendar_reminderDialog_suffix_minutes => 'min';

  @override
  String get note_titleHeading => 'Titolo della nota';

  @override
  String get note_editHeading => 'Modifica nota';

  @override
  String note_recordingProgress(String elapsed, String limit) {
    return 'Registrazione $elapsed / $limit';
  }

  @override
  String get note_typeHeading => 'Tipo di nota';

  @override
  String get note_typeOneTime => 'Singola';

  @override
  String get note_typeRecurring => 'Ricorrente';

  @override
  String get note_recurrenceWeekly => 'Settimanalmente';

  @override
  String get note_reminderDaysHint =>
      'Con quanti giorni di anticipo ricordartelo';

  @override
  String note_daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giorni',
      one: '1 giorno',
    );
    return '$_temp0';
  }

  @override
  String get share_title => 'Condividi';

  @override
  String share_message(String title, String url) {
    return '$title — Apri in TimeLeak: $url';
  }

  @override
  String get share_errorNotSynced => 'Questa nota non è ancora sincronizzata';

  @override
  String get share_errorCreateLink => 'Impossibile creare il link';

  @override
  String get deepLink_errorOpenNote =>
      'Impossibile aprire la nota da questo link';

  @override
  String get media_errorFileNotFound => 'File non trovato';

  @override
  String get media_errorOpenFile => 'Impossibile aprire il file';

  @override
  String get update_title => 'Aggiornamento disponibile';

  @override
  String get update_action => 'Aggiorna';

  @override
  String get update_later => 'Più tardi';

  @override
  String password_reqMinLength(int count) {
    return 'Almeno $count caratteri';
  }

  @override
  String get password_reqUppercase => 'Lettera maiuscola';

  @override
  String get password_reqDigit => 'Cifra';

  @override
  String get password_reqSpecial => 'Carattere speciale';

  @override
  String get ads_label => 'Annuncio';

  @override
  String get notification_channelNotes => 'Promemoria delle note';

  @override
  String get notification_channelNotesDescription =>
      'Promemoria per le tue note';

  @override
  String get notification_channelBadge => 'Badge dell\'app';

  @override
  String get notification_channelBadgeDescription =>
      'Mostra il numero di promemoria sull\'icona dell\'app';

  @override
  String notification_noteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count note',
      one: '1 nota',
    );
    return '$_temp0';
  }

  @override
  String get auth_errorRequest => 'Richiesta non riuscita';

  @override
  String get auth_errorAccountDeactivated => 'Account disattivato';

  @override
  String get auth_errorSignIn => 'Accesso non riuscito';

  @override
  String get auth_errorUnexpected => 'Si è verificato un errore imprevisto';

  @override
  String get auth_errorSendCode => 'Impossibile inviare il codice';

  @override
  String get auth_errorTelegramSession =>
      'Impossibile avviare la verifica tramite Telegram';

  @override
  String get auth_errorInvalidCode => 'Codice errato';

  @override
  String get auth_errorChangePassword => 'Impossibile modificare la password';

  @override
  String get auth_errorTooManyRequests => 'Troppe richieste';

  @override
  String get auth_errorSendEmailCode =>
      'Impossibile inviare il codice via email';

  @override
  String get auth_errorTooManyAttempts => 'Troppi tentativi';

  @override
  String get user_errorLoadProfile => 'Impossibile caricare il profilo';
}
