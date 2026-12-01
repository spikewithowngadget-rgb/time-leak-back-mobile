// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get login_welcomeBack => 'Bem-vindo de volta';

  @override
  String get login_subtitle => 'Entre na sua conta TimeLeak';

  @override
  String get login_phoneLabel => 'Telefone';

  @override
  String get login_passwordLabel => 'Senha';

  @override
  String get login_forgotPassword => 'Esqueceu a senha?';

  @override
  String get login_signIn => 'Entrar';

  @override
  String get login_noAccount => 'Não tem conta?';

  @override
  String get login_registerLink => 'Cadastre-se';

  @override
  String get register_title => 'Cadastro';

  @override
  String get register_phoneSubtitle =>
      'Digite seu número de telefone para receber um código de verificação';

  @override
  String get register_phoneLabel => 'Número de telefone';

  @override
  String get register_getCode => 'Obter código';

  @override
  String get register_errorEnterPhone => 'Digite seu número de telefone';

  @override
  String get register_verifyTitle => 'Verificação';

  @override
  String register_verifySubtitle(String phone) {
    return 'Enviamos um código para $phone';
  }

  @override
  String get register_smsCodeLabel => 'Código SMS';

  @override
  String get register_resendCode => 'Reenviar código';

  @override
  String get register_confirm => 'Confirmar';

  @override
  String get register_errorEnterFullCode => 'Digite o código completo';

  @override
  String get register_passwordTitle => 'Crie uma senha';

  @override
  String get register_passwordSubtitle =>
      'Use pelo menos 8 caracteres para uma senha forte';

  @override
  String get register_confirmPasswordLabel => 'Confirmar senha';

  @override
  String get register_complete => 'Concluir cadastro';

  @override
  String get register_success => 'Cadastro realizado com sucesso!';

  @override
  String get register_errorFillAllFields => 'Preencha todos os campos';

  @override
  String get register_errorPasswordsMismatch => 'As senhas não coincidem';

  @override
  String get register_errorPasswordTooShort => 'A senha é muito curta';

  @override
  String get reset_title => 'Recuperação de senha';

  @override
  String get reset_subtitle =>
      'Digite seu número de telefone para receber um código de acesso';

  @override
  String get reset_sendCode => 'Enviar código';

  @override
  String get reset_verifyTitle => 'Código de verificação';

  @override
  String reset_verifySubtitle(String phone) {
    return 'Enviamos para\n$phone';
  }

  @override
  String get reset_resendCode => 'Enviar novamente';

  @override
  String get reset_continue => 'Continuar';

  @override
  String get reset_newPasswordTitle => 'Nova senha';

  @override
  String get reset_newPasswordSubtitle => 'Crie uma nova senha para sua conta';

  @override
  String get reset_passwordHint => 'Senha';

  @override
  String get reset_confirmPasswordHint => 'Repita a senha';

  @override
  String get reset_updatePassword => 'Atualizar senha';

  @override
  String get reset_success => 'Senha alterada com sucesso!';

  @override
  String get reset_errorFillAllFields => 'Preencha todos os campos';

  @override
  String get reset_errorPasswordsMismatch => 'As senhas não coincidem';

  @override
  String get pin_screenTitle => 'Autorização';

  @override
  String get pin_accessCode => 'Código de acesso';

  @override
  String get pin_createCode => 'Crie um código de acesso';

  @override
  String get pin_confirmCode => 'Confirme o código';

  @override
  String get pin_wrongCode => 'Código incorreto';

  @override
  String get pin_codesDoNotMatch => 'Os códigos não coincidem';

  @override
  String get pin_biometricReason => 'Desbloqueie o aplicativo';

  @override
  String get drawer_settings => 'Configurações';

  @override
  String get drawer_language => 'Idioma';

  @override
  String get drawer_logout => 'Sair';

  @override
  String get drawer_logoutConfirmTitle => 'Sair?';

  @override
  String get drawer_logoutConfirmBody =>
      'Será necessário entrar novamente com telefone e senha.';

  @override
  String get drawer_logoutConfirmYes => 'Sair';

  @override
  String get drawer_logoutConfirmCancel => 'Cancelar';

  @override
  String get drawer_about => 'Sobre o app';

  @override
  String get about_title => 'Sobre';

  @override
  String get about_versionLabel => 'Versão';

  @override
  String get about_description =>
      'Esquecer-se de datas de entrega de documentos ou tarefas, tanto pessoais como profissionais!\n\nO resultado: problemas, despesas desnecessárias, tempo perdido e lucros cessantes!\n\nNa aplicação TimeLeak, basta clicar para anexar a informação da tarefa (foto/vídeo/mensagem áudio/documento) à data pretendida no seu calendário!\n\nQuando o prazo estiver a aproximar-se, uma notificação audiovisual do TimeLeak aparecerá no seu smartphone.\n\nTambém pode encaminhar estas informações da tarefa para um funcionário, cônjuge ou filhos, atribuindo-lhes a tarefa!';

  @override
  String get about_reference => 'Referência: Maksat Tleshov';

  @override
  String get about_privacyPolicy => 'Política de privacidade';

  @override
  String get about_deleteAccount => 'Excluir conta';

  @override
  String get about_deleteDialogTitle => 'Desativar conta?';

  @override
  String get about_deleteDialogBody =>
      'Sua conta será desativada. Você não poderá entrar novamente.';

  @override
  String get about_deleteDialogConfirm => 'Desativar';

  @override
  String get about_deleteDialogCancel => 'Cancelar';

  @override
  String get about_deleteErrorNoProfile =>
      'Não foi possível carregar seu perfil. Tente novamente.';

  @override
  String get about_deleteErrorForbidden =>
      'Não foi possível desativar a conta: acesso negado. Fale com o suporte.';

  @override
  String get onboarding_title => 'Esqueceu?';

  @override
  String get onboarding_page1_bullets =>
      '• carta caducada => multa, repetição, reboque\n• aniversário de casamento => problema em casa';

  @override
  String get onboarding_page1_question => 'Como se lembra?';

  @override
  String get onboarding_page1_conclusion => 'A app TimeLeak faz isso por si!';

  @override
  String get onboarding_page2_bullet =>
      '• declaração fiscal => multas para o contabilista e a empresa';

  @override
  String get onboarding_page2_conclusion =>
      'No TimeLeak tire foto, vídeo, nota de voz ou escolha um documento — depois toque na data certa!';

  @override
  String get onboarding_next => 'Seguinte';

  @override
  String get onboarding_skip => 'Saltar';

  @override
  String calendar_defaultNoteTitle(String date) {
    return 'Lembrete do TimeLeak: $date — você tem uma nota';
  }

  @override
  String get calendar_reminderNotificationBody => 'Você tem uma nota';

  @override
  String get calendar_cameraSheetTitle => 'Câmera';

  @override
  String get calendar_cameraPhoto => 'Tirar foto';

  @override
  String get calendar_cameraVideo => 'Gravar vídeo';

  @override
  String get calendar_selectDayFirst =>
      'Selecione primeiro um dia no calendário';

  @override
  String get calendar_status_fileSaved => 'Arquivo salvo';

  @override
  String get calendar_status_saveError => 'Erro ao salvar';

  @override
  String get calendar_status_fileDeleted => 'Arquivo excluído';

  @override
  String get calendar_status_deleteError => 'Erro ao excluir';

  @override
  String get calendar_status_fileExportedToDownloads => 'Salvo em Downloads';

  @override
  String get calendar_status_exportError => 'Erro ao exportar';

  @override
  String get calendar_action_onRepeat => 'Em repetição';

  @override
  String get calendar_action_delete => 'Excluir';

  @override
  String get calendar_deleteSeriesTitle => 'Excluir a nota recorrente?';

  @override
  String get calendar_deleteSeriesBody =>
      'A nota será removida de todas as datas de repetição.';

  @override
  String get calendar_action_download => 'Baixar';

  @override
  String get calendar_action_remind => 'Lembrar';

  @override
  String get calendar_status_reminderSaved => 'Lembrete salvo';

  @override
  String calendar_recordingStatus(String duration) {
    return 'Gravação: $duration';
  }

  @override
  String get calendar_reminderDialog_title => 'Lembrete';

  @override
  String get calendar_reminderDialog_afterAttachTitle => 'Lembre-me';

  @override
  String get calendar_reminderDialog_current => 'Agora:';

  @override
  String get calendar_reminderDialog_changeTo => 'Mudar para';

  @override
  String get calendar_reminderDialog_yearly_title => 'Anualmente';

  @override
  String get calendar_reminderDialog_yearly_subtitle => 'Em 365 dias';

  @override
  String get calendar_reminderDialog_quarterly_title => 'Trimestralmente';

  @override
  String get calendar_reminderDialog_quarterly_subtitle => 'Em 3 meses';

  @override
  String get calendar_reminderDialog_monthly_title => 'Mensalmente';

  @override
  String get calendar_reminderDialog_monthly_subtitle => 'Em 30 dias';

  @override
  String get calendar_reminderDialog_customDays_title => 'Personalizado';

  @override
  String get calendar_reminderDialog_customDays_subtitle =>
      'Informe o número de dias';

  @override
  String get calendar_reminderDialog_everyDay_title => 'Todos os dias';

  @override
  String get calendar_reminderDialog_everyDay_subtitle => 'Em 24 horas';

  @override
  String get calendar_reminderDialog_custom_title => 'Personalizado';

  @override
  String get calendar_reminderDialog_custom_subtitle =>
      'Informe dias, horas ou minutos';

  @override
  String get calendar_reminderDialog_unit_days => 'Dias';

  @override
  String get calendar_reminderDialog_unit_hours => 'Horas';

  @override
  String get calendar_reminderDialog_unit_minutes => 'Minutos';

  @override
  String get calendar_reminderDialog_save => 'Salvar';

  @override
  String get calendar_reminderDialog_setError =>
      'Não foi possível definir o lembrete';

  @override
  String get calendar_reminderLabel_notSet => 'Não definido';

  @override
  String get calendar_reminderLabel_yearly => 'Anualmente';

  @override
  String get calendar_reminderLabel_quarterly => 'Trimestralmente';

  @override
  String get calendar_reminderLabel_monthly => 'Mensalmente';

  @override
  String get calendar_reminderLabel_everyDay => 'Todos os dias';

  @override
  String calendar_reminderLabel_inDays(int count) {
    return 'Em $count d.';
  }

  @override
  String calendar_reminderLabel_inHours(int count) {
    return 'Em $count h';
  }

  @override
  String calendar_reminderLabel_inMinutes(int count) {
    return 'Em $count min';
  }

  @override
  String get calendar_reminderDialog_hint_days => 'Número de dias';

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
  String get note_titleHeading => 'Título da nota';

  @override
  String get note_editHeading => 'Editar nota';

  @override
  String note_recordingProgress(String elapsed, String limit) {
    return 'Gravando $elapsed / $limit';
  }

  @override
  String get note_typeHeading => 'Tipo de nota';

  @override
  String get note_typeOneTime => 'Única';

  @override
  String get note_typeRecurring => 'Recorrente';

  @override
  String get note_recurrenceWeekly => 'Semanalmente';

  @override
  String get note_reminderDaysHint =>
      'Com quantos dias de antecedência lembrar';

  @override
  String note_daysCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dias',
      one: '1 dia',
      zero: '0 dia',
    );
    return '$_temp0';
  }

  @override
  String get share_title => 'Compartilhar';

  @override
  String share_message(String title, String url) {
    return '$title — Abrir no TimeLeak: $url';
  }

  @override
  String get share_errorNotSynced => 'Esta nota ainda não foi sincronizada';

  @override
  String get share_errorCreateLink => 'Não foi possível criar o link';

  @override
  String get deepLink_errorOpenNote =>
      'Não foi possível abrir a nota por este link';

  @override
  String get media_errorFileNotFound => 'Arquivo não encontrado';

  @override
  String get media_errorOpenFile => 'Não foi possível abrir o arquivo';

  @override
  String get update_title => 'Atualização disponível';

  @override
  String get update_action => 'Atualizar';

  @override
  String get update_later => 'Mais tarde';

  @override
  String password_reqMinLength(int count) {
    return 'Pelo menos $count caracteres';
  }

  @override
  String get password_reqUppercase => 'Letra maiúscula';

  @override
  String get password_reqDigit => 'Dígito';

  @override
  String get password_reqSpecial => 'Caractere especial';

  @override
  String get ads_label => 'Anúncio';

  @override
  String get notification_channelNotes => 'Lembretes de notas';

  @override
  String get notification_channelNotesDescription => 'Lembretes das suas notas';

  @override
  String get notification_channelBadge => 'Selo do aplicativo';

  @override
  String get notification_channelBadgeDescription =>
      'Mostra o número de lembretes no ícone do aplicativo';

  @override
  String notification_noteCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notas',
      one: '1 nota',
      zero: '0 nota',
    );
    return '$_temp0';
  }

  @override
  String get auth_errorRequest => 'Falha na solicitação';

  @override
  String get auth_errorAccountDeactivated => 'Conta desativada';

  @override
  String get auth_errorSignIn => 'Falha ao entrar';

  @override
  String get auth_errorUnexpected => 'Ocorreu um erro inesperado';

  @override
  String get auth_errorSendCode => 'Não foi possível enviar o código';

  @override
  String get auth_errorTelegramSession =>
      'Não foi possível iniciar a verificação pelo Telegram';

  @override
  String get auth_errorInvalidCode => 'Código incorreto';

  @override
  String get auth_errorChangePassword => 'Não foi possível alterar a senha';

  @override
  String get auth_errorTooManyRequests => 'Muitas solicitações';

  @override
  String get auth_errorSendEmailCode =>
      'Não foi possível enviar o código por e-mail';

  @override
  String get auth_errorTooManyAttempts => 'Muitas tentativas';

  @override
  String get user_errorLoadProfile => 'Não foi possível carregar seu perfil';
}
