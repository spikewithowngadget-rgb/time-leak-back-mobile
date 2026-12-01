// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get login_welcomeBack => 'Bienvenido de nuevo';

  @override
  String get login_subtitle => 'Inicia sesión en tu cuenta de TimeLeak';

  @override
  String get login_phoneLabel => 'Teléfono';

  @override
  String get login_passwordLabel => 'Contraseña';

  @override
  String get login_forgotPassword => '¿Olvidaste tu contraseña?';

  @override
  String get login_signIn => 'Iniciar sesión';

  @override
  String get login_noAccount => '¿No tienes cuenta?';

  @override
  String get login_registerLink => 'Regístrate';

  @override
  String get register_title => 'Registro';

  @override
  String get register_phoneSubtitle =>
      'Introduce tu número de teléfono para recibir un código de verificación';

  @override
  String get register_phoneLabel => 'Número de teléfono';

  @override
  String get register_getCode => 'Obtener código';

  @override
  String get register_errorEnterPhone => 'Introduce tu número de teléfono';

  @override
  String get register_verifyTitle => 'Verificación';

  @override
  String register_verifySubtitle(String phone) {
    return 'Hemos enviado un código a $phone';
  }

  @override
  String get register_smsCodeLabel => 'Código SMS';

  @override
  String get register_resendCode => 'Reenviar código';

  @override
  String get register_confirm => 'Confirmar';

  @override
  String get register_errorEnterFullCode => 'Introduce el código completo';

  @override
  String get register_passwordTitle => 'Crea una contraseña';

  @override
  String get register_passwordSubtitle =>
      'Usa al menos 8 caracteres para una contraseña segura';

  @override
  String get register_confirmPasswordLabel => 'Confirmar contraseña';

  @override
  String get register_complete => 'Completar registro';

  @override
  String get register_success => '¡Registro completado!';

  @override
  String get register_errorFillAllFields => 'Rellena todos los campos';

  @override
  String get register_errorPasswordsMismatch => 'Las contraseñas no coinciden';

  @override
  String get register_errorPasswordTooShort =>
      'La contraseña es demasiado corta';

  @override
  String get reset_title => 'Recuperar contraseña';

  @override
  String get reset_subtitle =>
      'Introduce tu número de teléfono para recibir un código de acceso';

  @override
  String get reset_sendCode => 'Enviar código';

  @override
  String get reset_verifyTitle => 'Código de verificación';

  @override
  String reset_verifySubtitle(String phone) {
    return 'Lo hemos enviado a\n$phone';
  }

  @override
  String get reset_resendCode => 'Enviar de nuevo';

  @override
  String get reset_continue => 'Continuar';

  @override
  String get reset_newPasswordTitle => 'Nueva contraseña';

  @override
  String get reset_newPasswordSubtitle =>
      'Crea una nueva contraseña para tu cuenta';

  @override
  String get reset_passwordHint => 'Contraseña';

  @override
  String get reset_confirmPasswordHint => 'Repite la contraseña';

  @override
  String get reset_updatePassword => 'Actualizar contraseña';

  @override
  String get reset_success => '¡Contraseña cambiada correctamente!';

  @override
  String get reset_errorFillAllFields => 'Rellena todos los campos';

  @override
  String get reset_errorPasswordsMismatch => 'Las contraseñas no coinciden';

  @override
  String get pin_screenTitle => 'Autorización';

  @override
  String get pin_accessCode => 'Código de acceso';

  @override
  String get pin_createCode => 'Crea un código de acceso';

  @override
  String get pin_confirmCode => 'Confirma el código';

  @override
  String get pin_wrongCode => 'Código incorrecto';

  @override
  String get pin_codesDoNotMatch => 'Los códigos no coinciden';

  @override
  String get pin_biometricReason => 'Desbloquea la app';

  @override
  String get drawer_settings => 'Ajustes';

  @override
  String get drawer_language => 'Idioma';

  @override
  String get drawer_logout => 'Cerrar sesión';

  @override
  String get drawer_logoutConfirmTitle => '¿Cerrar sesión?';

  @override
  String get drawer_logoutConfirmBody =>
      'Tendrás que volver a iniciar sesión con tu teléfono y contraseña.';

  @override
  String get drawer_logoutConfirmYes => 'Cerrar sesión';

  @override
  String get drawer_logoutConfirmCancel => 'Cancelar';

  @override
  String get drawer_about => 'Acerca de la app';

  @override
  String get about_title => 'Acerca de';

  @override
  String get about_versionLabel => 'Versión';

  @override
  String get about_description =>
      '¡Olvidarse de las fechas de vencimiento de documentos o tareas, tanto personales como laborales!\n\nEl resultado: ¡problemas, gastos innecesarios, pérdida de tiempo y de beneficios!\n\nEn la app TimeLeak, simplemente haz clic para adjuntar la información de la tarea (foto, vídeo, mensaje de audio o documento) a la fecha correspondiente en tu calendario.\n\nCuando se acerque la fecha límite, TimeLeak te enviará una notificación sonora y visual a tu smartphone.\n\nTambién puedes reenviar esta información a un empleado, tu pareja o tus hijos, ¡asignándoles la tarea!';

  @override
  String get about_reference => 'Referencia: Maksat Tleshov';

  @override
  String get about_privacyPolicy => 'Política de privacidad';

  @override
  String get about_deleteAccount => 'Eliminar cuenta';

  @override
  String get about_deleteDialogTitle => '¿Desactivar cuenta?';

  @override
  String get about_deleteDialogBody =>
      'Tu cuenta se desactivará. No podrás volver a iniciar sesión.';

  @override
  String get about_deleteDialogConfirm => 'Desactivar';

  @override
  String get about_deleteDialogCancel => 'Cancelar';

  @override
  String get about_deleteErrorNoProfile =>
      'No se pudo cargar tu perfil. Inténtalo de nuevo.';

  @override
  String get about_deleteErrorForbidden =>
      'No se pudo desactivar la cuenta: acceso denegado. Contacta con soporte.';

  @override
  String get onboarding_title => '¿Olvidaste?';

  @override
  String get onboarding_page1_bullets =>
      '• carnet caducado => multa, examen, depósito\n• aniversario de boda => problema en casa';

  @override
  String get onboarding_page1_question => '¿Cómo te lo recuerdas?';

  @override
  String get onboarding_page1_conclusion => '¡La app TimeLeak lo hace por ti!';

  @override
  String get onboarding_page2_bullet =>
      '• declaración de impuestos => multas al gestor y a la empresa';

  @override
  String get onboarding_page2_conclusion =>
      'En TimeLeak haz una foto, video, nota de voz o elige un documento — ¡y toca la fecha que necesitas!';

  @override
  String get onboarding_next => 'Siguiente';

  @override
  String get onboarding_skip => 'Omitir';

  @override
  String calendar_defaultNoteTitle(String date) {
    return 'Recordatorio de TimeLeak: $date — tienes una nota';
  }

  @override
  String get calendar_reminderNotificationBody => 'Tienes una nota';

  @override
  String get calendar_cameraSheetTitle => 'Cámara';

  @override
  String get calendar_cameraPhoto => 'Hacer foto';

  @override
  String get calendar_cameraVideo => 'Grabar vídeo';

  @override
  String get calendar_selectDayFirst =>
      'Primero selecciona un día en el calendario';

  @override
  String get calendar_status_fileSaved => 'Archivo guardado';

  @override
  String get calendar_status_saveError => 'Error al guardar';

  @override
  String get calendar_status_fileDeleted => 'Archivo eliminado';

  @override
  String get calendar_status_deleteError => 'Error al eliminar';

  @override
  String get calendar_status_fileExportedToDownloads => 'Guardado en Descargas';

  @override
  String get calendar_status_exportError => 'Error al exportar';

  @override
  String get calendar_action_onRepeat => 'En repetición';

  @override
  String get calendar_action_delete => 'Eliminar';

  @override
  String get calendar_deleteSeriesTitle => '¿Eliminar la nota periódica?';

  @override
  String get calendar_deleteSeriesBody =>
      'La nota se eliminará de todas las fechas en que se repite.';

  @override
  String get calendar_action_download => 'Descargar';

  @override
  String get calendar_action_remind => 'Recordar';

  @override
  String get calendar_status_reminderSaved => 'Recordatorio guardado';

  @override
  String calendar_recordingStatus(String duration) {
    return 'Grabación: $duration';
  }

  @override
  String get calendar_reminderDialog_title => 'Recordatorio';

  @override
  String get calendar_reminderDialog_afterAttachTitle => 'Recordarme';

  @override
  String get calendar_reminderDialog_current => 'Ahora:';

  @override
  String get calendar_reminderDialog_changeTo => 'Cambiar a';

  @override
  String get calendar_reminderDialog_yearly_title => 'Anualmente';

  @override
  String get calendar_reminderDialog_yearly_subtitle => 'En 365 días';

  @override
  String get calendar_reminderDialog_quarterly_title => 'Trimestralmente';

  @override
  String get calendar_reminderDialog_quarterly_subtitle => 'En 3 meses';

  @override
  String get calendar_reminderDialog_monthly_title => 'Mensualmente';

  @override
  String get calendar_reminderDialog_monthly_subtitle => 'En 30 días';

  @override
  String get calendar_reminderDialog_customDays_title => 'Personalizado';

  @override
  String get calendar_reminderDialog_customDays_subtitle =>
      'Introduce el número de días';

  @override
  String get calendar_reminderDialog_everyDay_title => 'Cada día';

  @override
  String get calendar_reminderDialog_everyDay_subtitle => 'En 24 horas';

  @override
  String get calendar_reminderDialog_custom_title => 'Personalizado';

  @override
  String get calendar_reminderDialog_custom_subtitle =>
      'Indica días, horas o minutos';

  @override
  String get calendar_reminderDialog_unit_days => 'Días';

  @override
  String get calendar_reminderDialog_unit_hours => 'Horas';

  @override
  String get calendar_reminderDialog_unit_minutes => 'Minutos';

  @override
  String get calendar_reminderDialog_save => 'Guardar';

  @override
  String get calendar_reminderDialog_setError =>
      'No se pudo configurar el recordatorio';

  @override
  String get calendar_reminderLabel_notSet => 'No establecido';

  @override
  String get calendar_reminderLabel_yearly => 'Anualmente';

  @override
  String get calendar_reminderLabel_quarterly => 'Trimestralmente';

  @override
  String get calendar_reminderLabel_monthly => 'Mensualmente';

  @override
  String get calendar_reminderLabel_everyDay => 'Cada día';

  @override
  String calendar_reminderLabel_inDays(int count) {
    return 'En $count d.';
  }

  @override
  String calendar_reminderLabel_inHours(int count) {
    return 'En $count h.';
  }

  @override
  String calendar_reminderLabel_inMinutes(int count) {
    return 'En $count min.';
  }

  @override
  String get calendar_reminderDialog_hint_days => 'Número de días';

  @override
  String get calendar_reminderDialog_hint_hours => 'Número de horas';

  @override
  String get calendar_reminderDialog_hint_minutes => 'Número de minutos';

  @override
  String get calendar_reminderDialog_suffix_days => 'd';

  @override
  String get calendar_reminderDialog_suffix_hours => 'h';

  @override
  String get calendar_reminderDialog_suffix_minutes => 'min';

  @override
  String get note_titleHeading => 'Título de la nota';

  @override
  String get note_editHeading => 'Editar nota';

  @override
  String note_recordingProgress(String elapsed, String limit) {
    return 'Grabando $elapsed / $limit';
  }

  @override
  String get note_typeHeading => 'Tipo de nota';

  @override
  String get note_typeOneTime => 'Única';

  @override
  String get note_typeRecurring => 'Periódica';

  @override
  String get note_recurrenceWeekly => 'Semanalmente';

  @override
  String get note_reminderDaysHint => 'Con cuántos días de antelación avisarte';

  @override
  String note_daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count días',
      one: '1 día',
    );
    return '$_temp0';
  }

  @override
  String get share_title => 'Compartir';

  @override
  String share_message(String title, String url) {
    return '$title — Abrir en TimeLeak: $url';
  }

  @override
  String get share_errorNotSynced => 'Esta nota aún no se ha sincronizado';

  @override
  String get share_errorCreateLink => 'No se pudo crear el enlace';

  @override
  String get deepLink_errorOpenNote =>
      'No se pudo abrir la nota desde este enlace';

  @override
  String get media_errorFileNotFound => 'Archivo no encontrado';

  @override
  String get media_errorOpenFile => 'No se pudo abrir el archivo';

  @override
  String get update_title => 'Actualización disponible';

  @override
  String get update_action => 'Actualizar';

  @override
  String get update_later => 'Más tarde';

  @override
  String password_reqMinLength(int count) {
    return 'Al menos $count caracteres';
  }

  @override
  String get password_reqUppercase => 'Letra mayúscula';

  @override
  String get password_reqDigit => 'Dígito';

  @override
  String get password_reqSpecial => 'Carácter especial';

  @override
  String get ads_label => 'Anuncio';

  @override
  String get notification_channelNotes => 'Recordatorios de notas';

  @override
  String get notification_channelNotesDescription =>
      'Recordatorios de tus notas';

  @override
  String get notification_channelBadge => 'Insignia de la app';

  @override
  String get notification_channelBadgeDescription =>
      'Muestra el número de recordatorios en el icono de la app';

  @override
  String notification_noteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notas',
      one: '1 nota',
    );
    return '$_temp0';
  }

  @override
  String get auth_errorRequest => 'Error en la solicitud';

  @override
  String get auth_errorAccountDeactivated => 'Cuenta desactivada';

  @override
  String get auth_errorSignIn => 'Error al iniciar sesión';

  @override
  String get auth_errorUnexpected => 'Se ha producido un error inesperado';

  @override
  String get auth_errorSendCode => 'No se pudo enviar el código';

  @override
  String get auth_errorTelegramSession =>
      'No se pudo iniciar la verificación por Telegram';

  @override
  String get auth_errorInvalidCode => 'Código incorrecto';

  @override
  String get auth_errorChangePassword => 'No se pudo cambiar la contraseña';

  @override
  String get auth_errorTooManyRequests => 'Demasiadas solicitudes';

  @override
  String get auth_errorSendEmailCode =>
      'No se pudo enviar el código por correo electrónico';

  @override
  String get auth_errorTooManyAttempts => 'Demasiados intentos';

  @override
  String get user_errorLoadProfile => 'No se pudo cargar tu perfil';
}
