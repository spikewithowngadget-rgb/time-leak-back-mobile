// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get login_welcomeBack => 'Bon retour';

  @override
  String get login_subtitle => 'Connectez-vous à votre compte TimeLeak';

  @override
  String get login_phoneLabel => 'Téléphone';

  @override
  String get login_passwordLabel => 'Mot de passe';

  @override
  String get login_forgotPassword => 'Mot de passe oublié ?';

  @override
  String get login_signIn => 'Se connecter';

  @override
  String get login_noAccount => 'Pas de compte ?';

  @override
  String get login_registerLink => 'S\'inscrire';

  @override
  String get register_title => 'Inscription';

  @override
  String get register_phoneSubtitle =>
      'Saisissez votre numéro de téléphone pour recevoir un code de vérification';

  @override
  String get register_phoneLabel => 'Numéro de téléphone';

  @override
  String get register_getCode => 'Obtenir le code';

  @override
  String get register_errorEnterPhone => 'Saisissez votre numéro de téléphone';

  @override
  String get register_verifyTitle => 'Vérification';

  @override
  String register_verifySubtitle(String phone) {
    return 'Nous avons envoyé un code au $phone';
  }

  @override
  String get register_smsCodeLabel => 'Code SMS';

  @override
  String get register_resendCode => 'Renvoyer le code';

  @override
  String get register_confirm => 'Confirmer';

  @override
  String get register_errorEnterFullCode => 'Saisissez le code complet';

  @override
  String get register_passwordTitle => 'Créez un mot de passe';

  @override
  String get register_passwordSubtitle =>
      'Utilisez au moins 8 caractères pour un mot de passe sûr';

  @override
  String get register_confirmPasswordLabel => 'Confirmer le mot de passe';

  @override
  String get register_complete => 'Terminer l\'inscription';

  @override
  String get register_success => 'Inscription réussie !';

  @override
  String get register_errorFillAllFields => 'Remplissez tous les champs';

  @override
  String get register_errorPasswordsMismatch =>
      'Les mots de passe ne correspondent pas';

  @override
  String get register_errorPasswordTooShort => 'Le mot de passe est trop court';

  @override
  String get reset_title => 'Récupération du mot de passe';

  @override
  String get reset_subtitle =>
      'Saisissez votre numéro de téléphone pour recevoir un code d\'accès';

  @override
  String get reset_sendCode => 'Envoyer le code';

  @override
  String get reset_verifyTitle => 'Code de vérification';

  @override
  String reset_verifySubtitle(String phone) {
    return 'Nous l\'avons envoyé au\n$phone';
  }

  @override
  String get reset_resendCode => 'Renvoyer';

  @override
  String get reset_continue => 'Continuer';

  @override
  String get reset_newPasswordTitle => 'Nouveau mot de passe';

  @override
  String get reset_newPasswordSubtitle =>
      'Créez un nouveau mot de passe pour votre compte';

  @override
  String get reset_passwordHint => 'Mot de passe';

  @override
  String get reset_confirmPasswordHint => 'Répétez le mot de passe';

  @override
  String get reset_updatePassword => 'Mettre à jour le mot de passe';

  @override
  String get reset_success => 'Mot de passe modifié avec succès !';

  @override
  String get reset_errorFillAllFields => 'Remplissez tous les champs';

  @override
  String get reset_errorPasswordsMismatch =>
      'Les mots de passe ne correspondent pas';

  @override
  String get pin_screenTitle => 'Autorisation';

  @override
  String get pin_accessCode => 'Code d\'accès';

  @override
  String get pin_createCode => 'Créer un code d\'accès';

  @override
  String get pin_confirmCode => 'Confirmer le code';

  @override
  String get pin_wrongCode => 'Code incorrect';

  @override
  String get pin_codesDoNotMatch => 'Les codes ne correspondent pas';

  @override
  String get pin_biometricReason => 'Déverrouiller l\'application';

  @override
  String get drawer_settings => 'Paramètres';

  @override
  String get drawer_language => 'Langue';

  @override
  String get drawer_logout => 'Se déconnecter';

  @override
  String get drawer_logoutConfirmTitle => 'Se déconnecter ?';

  @override
  String get drawer_logoutConfirmBody =>
      'Vous devrez vous reconnecter avec votre téléphone et votre mot de passe.';

  @override
  String get drawer_logoutConfirmYes => 'Se déconnecter';

  @override
  String get drawer_logoutConfirmCancel => 'Annuler';

  @override
  String get drawer_about => 'À propos de l’app';

  @override
  String get about_title => 'À propos';

  @override
  String get about_versionLabel => 'Version';

  @override
  String get about_description =>
      'Vous oubliez les dates d\'échéance de vos documents ou les délais pour accomplir vos tâches, qu\'elles soient personnelles ou professionnelles ?\n\nRésultat : des problèmes, des dépenses inutiles, une perte de temps et des opportunités manquées !\n\nAvec l\'application TimeLeak, associez en quelques clics des informations à une date précise dans votre calendrier : photos, vidéos, messages audio ou documents !\n\nÀ l\'approche de l\'échéance, vous recevrez une notification sonore et visuelle sur votre smartphone.\n\nVous pouvez également transmettre ces informations à un collaborateur, votre conjoint ou vos enfants, en leur confiant ainsi une tâche !';

  @override
  String get about_reference => 'Référence : Maksat Tleshov';

  @override
  String get about_privacyPolicy => 'Politique de confidentialité';

  @override
  String get about_deleteAccount => 'Supprimer le compte';

  @override
  String get about_deleteDialogTitle => 'Désactiver le compte ?';

  @override
  String get about_deleteDialogBody =>
      'Votre compte sera désactivé. Vous ne pourrez plus vous connecter.';

  @override
  String get about_deleteDialogConfirm => 'Désactiver';

  @override
  String get about_deleteDialogCancel => 'Annuler';

  @override
  String get about_deleteErrorNoProfile =>
      'Impossible de charger votre profil. Veuillez réessayer.';

  @override
  String get about_deleteErrorForbidden =>
      'Impossible de désactiver le compte : accès refusé. Contactez le support.';

  @override
  String get onboarding_title => 'Oublié ?';

  @override
  String get onboarding_page1_bullets =>
      '• permis expiré => amende, repasser, fourrière\n• anniversaire de mariage => problème à la maison';

  @override
  String get onboarding_page1_question => 'Comment vous le rappeler ?';

  @override
  String get onboarding_page1_conclusion =>
      'L\'application TimeLeak s\'en charge pour vous !';

  @override
  String get onboarding_page2_bullet =>
      '• déclaration fiscale => amendes pour le comptable et l\'entreprise';

  @override
  String get onboarding_page2_conclusion =>
      'Dans TimeLeak, prenez une photo, une vidéo, un vocal ou choisissez un document — puis touchez la date souhaitée !';

  @override
  String get onboarding_next => 'Suivant';

  @override
  String get onboarding_skip => 'Passer';

  @override
  String calendar_defaultNoteTitle(String date) {
    return 'Rappel de TimeLeak : $date — vous avez une note';
  }

  @override
  String get calendar_reminderNotificationBody => 'Vous avez une note';

  @override
  String get calendar_cameraSheetTitle => 'Appareil photo';

  @override
  String get calendar_cameraPhoto => 'Prendre une photo';

  @override
  String get calendar_cameraVideo => 'Enregistrer une vidéo';

  @override
  String get calendar_selectDayFirst =>
      'Sélectionnez d\'abord un jour dans le calendrier';

  @override
  String get calendar_status_fileSaved => 'Fichier enregistré';

  @override
  String get calendar_status_saveError => 'Échec de l’enregistrement';

  @override
  String get calendar_status_fileDeleted => 'Fichier supprimé';

  @override
  String get calendar_status_deleteError => 'Échec de la suppression';

  @override
  String get calendar_status_fileExportedToDownloads =>
      'Enregistré dans Téléchargements';

  @override
  String get calendar_status_exportError => 'Échec de l’export';

  @override
  String get calendar_action_onRepeat => 'En répétition';

  @override
  String get calendar_action_delete => 'Supprimer';

  @override
  String get calendar_deleteSeriesTitle => 'Supprimer la note récurrente ?';

  @override
  String get calendar_deleteSeriesBody =>
      'La note sera supprimée de toutes les dates de répétition.';

  @override
  String get calendar_action_download => 'Télécharger';

  @override
  String get calendar_action_remind => 'Rappeler';

  @override
  String get calendar_status_reminderSaved => 'Rappel enregistré';

  @override
  String calendar_recordingStatus(String duration) {
    return 'Enregistrement : $duration';
  }

  @override
  String get calendar_reminderDialog_title => 'Rappel';

  @override
  String get calendar_reminderDialog_afterAttachTitle => 'Me rappeler';

  @override
  String get calendar_reminderDialog_current => 'Maintenant :';

  @override
  String get calendar_reminderDialog_changeTo => 'Changer pour';

  @override
  String get calendar_reminderDialog_yearly_title => 'Chaque année';

  @override
  String get calendar_reminderDialog_yearly_subtitle => 'Dans 365 jours';

  @override
  String get calendar_reminderDialog_quarterly_title => 'Chaque trimestre';

  @override
  String get calendar_reminderDialog_quarterly_subtitle => 'Dans 3 mois';

  @override
  String get calendar_reminderDialog_monthly_title => 'Chaque mois';

  @override
  String get calendar_reminderDialog_monthly_subtitle => 'Dans 30 jours';

  @override
  String get calendar_reminderDialog_customDays_title => 'Personnalisé';

  @override
  String get calendar_reminderDialog_customDays_subtitle =>
      'Saisissez le nombre de jours';

  @override
  String get calendar_reminderDialog_everyDay_title => 'Chaque jour';

  @override
  String get calendar_reminderDialog_everyDay_subtitle => 'Dans 24 heures';

  @override
  String get calendar_reminderDialog_custom_title => 'Personnalisé';

  @override
  String get calendar_reminderDialog_custom_subtitle =>
      'Indiquez jours, heures ou minutes';

  @override
  String get calendar_reminderDialog_unit_days => 'Jours';

  @override
  String get calendar_reminderDialog_unit_hours => 'Heures';

  @override
  String get calendar_reminderDialog_unit_minutes => 'Minutes';

  @override
  String get calendar_reminderDialog_save => 'Enregistrer';

  @override
  String get calendar_reminderDialog_setError =>
      'Impossible de définir le rappel';

  @override
  String get calendar_reminderLabel_notSet => 'Non défini';

  @override
  String get calendar_reminderLabel_yearly => 'Chaque année';

  @override
  String get calendar_reminderLabel_quarterly => 'Chaque trimestre';

  @override
  String get calendar_reminderLabel_monthly => 'Chaque mois';

  @override
  String get calendar_reminderLabel_everyDay => 'Chaque jour';

  @override
  String calendar_reminderLabel_inDays(int count) {
    return 'Dans $count j.';
  }

  @override
  String calendar_reminderLabel_inHours(int count) {
    return 'Dans $count h';
  }

  @override
  String calendar_reminderLabel_inMinutes(int count) {
    return 'Dans $count min';
  }

  @override
  String get calendar_reminderDialog_hint_days => 'Nombre de jours';

  @override
  String get calendar_reminderDialog_hint_hours => 'Nombre d’heures';

  @override
  String get calendar_reminderDialog_hint_minutes => 'Nombre de minutes';

  @override
  String get calendar_reminderDialog_suffix_days => 'j';

  @override
  String get calendar_reminderDialog_suffix_hours => 'h';

  @override
  String get calendar_reminderDialog_suffix_minutes => 'min';

  @override
  String get note_titleHeading => 'Titre de la note';

  @override
  String get note_editHeading => 'Modifier la note';

  @override
  String note_recordingProgress(String elapsed, String limit) {
    return 'Enregistrement $elapsed / $limit';
  }

  @override
  String get note_typeHeading => 'Type de note';

  @override
  String get note_typeOneTime => 'Ponctuelle';

  @override
  String get note_typeRecurring => 'Récurrente';

  @override
  String get note_recurrenceWeekly => 'Chaque semaine';

  @override
  String get note_reminderDaysHint =>
      'Combien de jours à l\'avance vous le rappeler';

  @override
  String note_daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours',
      one: '1 jour',
      zero: '0 jour',
    );
    return '$_temp0';
  }

  @override
  String get share_title => 'Partager';

  @override
  String share_message(String title, String url) {
    return '$title — Ouvrir dans TimeLeak : $url';
  }

  @override
  String get share_errorNotSynced =>
      'Cette note n\'est pas encore synchronisée';

  @override
  String get share_errorCreateLink => 'Impossible de créer le lien';

  @override
  String get deepLink_errorOpenNote =>
      'Impossible d\'ouvrir la note à partir de ce lien';

  @override
  String get media_errorFileNotFound => 'Fichier introuvable';

  @override
  String get media_errorOpenFile => 'Impossible d\'ouvrir le fichier';

  @override
  String get update_title => 'Mise à jour disponible';

  @override
  String get update_action => 'Mettre à jour';

  @override
  String get update_later => 'Plus tard';

  @override
  String password_reqMinLength(int count) {
    return 'Au moins $count caractères';
  }

  @override
  String get password_reqUppercase => 'Lettre majuscule';

  @override
  String get password_reqDigit => 'Chiffre';

  @override
  String get password_reqSpecial => 'Caractère spécial';

  @override
  String get ads_label => 'Annonce';

  @override
  String get notification_channelNotes => 'Rappels de notes';

  @override
  String get notification_channelNotesDescription => 'Rappels pour vos notes';

  @override
  String get notification_channelBadge => 'Badge de l\'application';

  @override
  String get notification_channelBadgeDescription =>
      'Affiche le nombre de rappels sur l\'icône de l\'application';

  @override
  String notification_noteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notes',
      one: '1 note',
      zero: '0 note',
    );
    return '$_temp0';
  }

  @override
  String get auth_errorRequest => 'Échec de la requête';

  @override
  String get auth_errorAccountDeactivated => 'Compte désactivé';

  @override
  String get auth_errorSignIn => 'Échec de la connexion';

  @override
  String get auth_errorUnexpected => 'Une erreur inattendue s\'est produite';

  @override
  String get auth_errorSendCode => 'Impossible d\'envoyer le code';

  @override
  String get auth_errorTelegramSession =>
      'Impossible de lancer la vérification Telegram';

  @override
  String get auth_errorInvalidCode => 'Code incorrect';

  @override
  String get auth_errorChangePassword =>
      'Impossible de modifier le mot de passe';

  @override
  String get auth_errorTooManyRequests => 'Trop de requêtes';

  @override
  String get auth_errorSendEmailCode =>
      'Impossible d\'envoyer le code par e-mail';

  @override
  String get auth_errorTooManyAttempts => 'Trop de tentatives';

  @override
  String get user_errorLoadProfile => 'Impossible de charger votre profil';
}
