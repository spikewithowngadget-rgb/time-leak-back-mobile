// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Korean (`ko`).
class AppLocalizationsKo extends AppLocalizations {
  AppLocalizationsKo([String locale = 'ko']) : super(locale);

  @override
  String get login_welcomeBack => '다시 오신 것을 환영합니다';

  @override
  String get login_subtitle => 'TimeLeak 계정에 로그인하세요';

  @override
  String get login_phoneLabel => '전화번호';

  @override
  String get login_passwordLabel => '비밀번호';

  @override
  String get login_forgotPassword => '비밀번호를 잊으셨나요?';

  @override
  String get login_signIn => '로그인';

  @override
  String get login_noAccount => '계정이 없으신가요?';

  @override
  String get login_registerLink => '가입하기';

  @override
  String get register_title => '회원가입';

  @override
  String get register_phoneSubtitle => '인증 코드를 받을 전화번호를 입력하세요';

  @override
  String get register_phoneLabel => '전화번호';

  @override
  String get register_getCode => '코드 받기';

  @override
  String get register_errorEnterPhone => '전화번호를 입력하세요';

  @override
  String get register_verifyTitle => '인증';

  @override
  String register_verifySubtitle(String phone) {
    return '$phone(으)로 코드를 보냈습니다';
  }

  @override
  String get register_smsCodeLabel => 'SMS 코드';

  @override
  String get register_resendCode => '코드 다시 보내기';

  @override
  String get register_confirm => '확인';

  @override
  String get register_errorEnterFullCode => '코드를 모두 입력하세요';

  @override
  String get register_passwordTitle => '비밀번호 만들기';

  @override
  String get register_passwordSubtitle => '안전한 비밀번호를 위해 8자 이상 입력하세요';

  @override
  String get register_confirmPasswordLabel => '비밀번호 확인';

  @override
  String get register_complete => '가입 완료';

  @override
  String get register_success => '가입이 완료되었습니다!';

  @override
  String get register_errorFillAllFields => '모든 항목을 입력하세요';

  @override
  String get register_errorPasswordsMismatch => '비밀번호가 일치하지 않습니다';

  @override
  String get register_errorPasswordTooShort => '비밀번호가 너무 짧습니다';

  @override
  String get reset_title => '비밀번호 찾기';

  @override
  String get reset_subtitle => '액세스 코드를 받을 전화번호를 입력하세요';

  @override
  String get reset_sendCode => '코드 보내기';

  @override
  String get reset_verifyTitle => '인증 코드';

  @override
  String reset_verifySubtitle(String phone) {
    return '다음 번호로 보냈습니다\n$phone';
  }

  @override
  String get reset_resendCode => '다시 보내기';

  @override
  String get reset_continue => '계속';

  @override
  String get reset_newPasswordTitle => '새 비밀번호';

  @override
  String get reset_newPasswordSubtitle => '계정의 새 비밀번호를 만드세요';

  @override
  String get reset_passwordHint => '비밀번호';

  @override
  String get reset_confirmPasswordHint => '비밀번호 다시 입력';

  @override
  String get reset_updatePassword => '비밀번호 변경';

  @override
  String get reset_success => '비밀번호가 변경되었습니다!';

  @override
  String get reset_errorFillAllFields => '모든 항목을 입력하세요';

  @override
  String get reset_errorPasswordsMismatch => '비밀번호가 일치하지 않습니다';

  @override
  String get pin_screenTitle => '인증';

  @override
  String get pin_accessCode => '액세스 코드';

  @override
  String get pin_createCode => '액세스 코드 만들기';

  @override
  String get pin_confirmCode => '코드 확인';

  @override
  String get pin_wrongCode => '코드가 올바르지 않습니다';

  @override
  String get pin_codesDoNotMatch => '코드가 일치하지 않습니다';

  @override
  String get pin_biometricReason => '앱 잠금 해제';

  @override
  String get drawer_settings => '설정';

  @override
  String get drawer_language => '언어';

  @override
  String get drawer_logout => '로그아웃';

  @override
  String get drawer_logoutConfirmTitle => '로그아웃하시겠습니까?';

  @override
  String get drawer_logoutConfirmBody => '다음에 전화번호와 비밀번호로 다시 로그인해야 합니다.';

  @override
  String get drawer_logoutConfirmYes => '로그아웃';

  @override
  String get drawer_logoutConfirmCancel => '취소';

  @override
  String get drawer_about => '앱 정보';

  @override
  String get about_title => '앱 정보';

  @override
  String get about_versionLabel => '버전';

  @override
  String get about_description =>
      '개인적인 일이나 업무 관련 서류 만료일을 잊어버리시나요?\n\n결과적으로, 문제가 발생하고, 불필요한 비용이 지출되며, 시간이 낭비되고, 수익이 감소합니다!\n\nTimeLeak 앱에서는 캘린더의 원하는 날짜에 작업 정보(사진/동영상/음성 메시지/문서)를 첨부하기만 하면 됩니다!\n\n마감일이 다가오면 TimeLeak에서 스마트폰으로 음성 및 시각적 알림을 보내드립니다.\n\n직원, 배우자 또는 자녀에게 작업 정보를 전달하고 작업을 할당할 수도 있습니다!';

  @override
  String get about_reference => '참고: Maksat Tleshov';

  @override
  String get about_privacyPolicy => '개인정보 처리방침';

  @override
  String get about_deleteAccount => '계정 삭제';

  @override
  String get about_deleteDialogTitle => '계정을 비활성화할까요?';

  @override
  String get about_deleteDialogBody => '계정이 비활성화되며 다시 로그인할 수 없습니다.';

  @override
  String get about_deleteDialogConfirm => '비활성화';

  @override
  String get about_deleteDialogCancel => '취소';

  @override
  String get about_deleteErrorNoProfile => '프로필을 불러올 수 없습니다. 다시 시도해 주세요.';

  @override
  String get about_deleteErrorForbidden =>
      '비활성화할 수 없습니다: 액세스가 거부되었습니다. 고객 지원에 문의하세요.';

  @override
  String get onboarding_title => '잊으셨나요?';

  @override
  String get onboarding_page1_bullets =>
      '• 운전면허 만료 => 벌금, 재시험, 차량 견인\n• 결혼기념일 => 집안 문제';

  @override
  String get onboarding_page1_question => '어떻게 기억하시겠어요?';

  @override
  String get onboarding_page1_conclusion => '모바일 앱 TimeLeak이 대신해 드립니다!';

  @override
  String get onboarding_page2_bullet => '• 세금 신고 => 회계 담당자와 회사에 벌금';

  @override
  String get onboarding_page2_conclusion =>
      'TimeLeak에서는 사진, 동영상, 음성 메모를 찍거나 문서를 선택한 뒤 원하는 날짜를 탭하기만 하면 됩니다!';

  @override
  String get onboarding_next => '다음';

  @override
  String get onboarding_skip => '건너뛰기';

  @override
  String calendar_defaultNoteTitle(String date) {
    return 'TimeLeak 알림: $date에 메모가 있습니다';
  }

  @override
  String get calendar_reminderNotificationBody => '메모가 있습니다';

  @override
  String get calendar_cameraSheetTitle => '카메라';

  @override
  String get calendar_cameraPhoto => '사진 촬영';

  @override
  String get calendar_cameraVideo => '동영상 녹화';

  @override
  String get calendar_selectDayFirst => '먼저 캘린더에서 날짜를 선택하세요';

  @override
  String get calendar_status_fileSaved => '파일을 저장했습니다';

  @override
  String get calendar_status_saveError => '저장하지 못했습니다';

  @override
  String get calendar_status_fileDeleted => '파일을 삭제했습니다';

  @override
  String get calendar_status_deleteError => '삭제하지 못했습니다';

  @override
  String get calendar_status_fileExportedToDownloads => '다운로드에 저장했습니다';

  @override
  String get calendar_status_exportError => '내보내지 못했습니다';

  @override
  String get calendar_action_onRepeat => '반복 중';

  @override
  String get calendar_action_delete => '삭제';

  @override
  String get calendar_deleteSeriesTitle => '반복 메모를 삭제할까요?';

  @override
  String get calendar_deleteSeriesBody => '모든 반복 날짜에서 메모가 삭제됩니다.';

  @override
  String get calendar_action_download => '다운로드';

  @override
  String get calendar_action_remind => '알림';

  @override
  String get calendar_status_reminderSaved => '알림을 저장했습니다';

  @override
  String calendar_recordingStatus(String duration) {
    return '녹음 중: $duration';
  }

  @override
  String get calendar_reminderDialog_title => '알림';

  @override
  String get calendar_reminderDialog_afterAttachTitle => '알림 받기';

  @override
  String get calendar_reminderDialog_current => '현재:';

  @override
  String get calendar_reminderDialog_changeTo => '변경';

  @override
  String get calendar_reminderDialog_yearly_title => '매년';

  @override
  String get calendar_reminderDialog_yearly_subtitle => '365일 후';

  @override
  String get calendar_reminderDialog_quarterly_title => '분기별';

  @override
  String get calendar_reminderDialog_quarterly_subtitle => '3개월 후';

  @override
  String get calendar_reminderDialog_monthly_title => '매월';

  @override
  String get calendar_reminderDialog_monthly_subtitle => '30일 후';

  @override
  String get calendar_reminderDialog_customDays_title => '사용자 지정';

  @override
  String get calendar_reminderDialog_customDays_subtitle => '일수를 입력하세요';

  @override
  String get calendar_reminderDialog_everyDay_title => '매일';

  @override
  String get calendar_reminderDialog_everyDay_subtitle => '24시간 후';

  @override
  String get calendar_reminderDialog_custom_title => '사용자 지정';

  @override
  String get calendar_reminderDialog_custom_subtitle => '일, 시간, 분을 지정하세요';

  @override
  String get calendar_reminderDialog_unit_days => '일';

  @override
  String get calendar_reminderDialog_unit_hours => '시간';

  @override
  String get calendar_reminderDialog_unit_minutes => '분';

  @override
  String get calendar_reminderDialog_save => '저장';

  @override
  String get calendar_reminderDialog_setError => '알림을 설정할 수 없습니다';

  @override
  String get calendar_reminderLabel_notSet => '설정 안 함';

  @override
  String get calendar_reminderLabel_yearly => '매년';

  @override
  String get calendar_reminderLabel_quarterly => '분기별';

  @override
  String get calendar_reminderLabel_monthly => '매월';

  @override
  String get calendar_reminderLabel_everyDay => '매일';

  @override
  String calendar_reminderLabel_inDays(int count) {
    return '$count일 후';
  }

  @override
  String calendar_reminderLabel_inHours(int count) {
    return '$count시간 후';
  }

  @override
  String calendar_reminderLabel_inMinutes(int count) {
    return '$count분 후';
  }

  @override
  String get calendar_reminderDialog_hint_days => '일수';

  @override
  String get calendar_reminderDialog_hint_hours => '시간 수';

  @override
  String get calendar_reminderDialog_hint_minutes => '분 수';

  @override
  String get calendar_reminderDialog_suffix_days => '일';

  @override
  String get calendar_reminderDialog_suffix_hours => '시간';

  @override
  String get calendar_reminderDialog_suffix_minutes => '분';

  @override
  String get note_titleHeading => '메모 제목';

  @override
  String get note_editHeading => '메모 편집';

  @override
  String note_recordingProgress(String elapsed, String limit) {
    return '녹음 중 $elapsed / $limit';
  }

  @override
  String get note_typeHeading => '메모 유형';

  @override
  String get note_typeOneTime => '일회성';

  @override
  String get note_typeRecurring => '반복';

  @override
  String get note_recurrenceWeekly => '매주';

  @override
  String get note_reminderDaysHint => '며칠 전에 알릴까요';

  @override
  String note_daysCount(int count) {
    return '$count일';
  }

  @override
  String get share_title => '공유';

  @override
  String share_message(String title, String url) {
    return '$title — TimeLeak에서 열기: $url';
  }

  @override
  String get share_errorNotSynced => '이 메모는 아직 동기화되지 않았습니다';

  @override
  String get share_errorCreateLink => '링크를 만들 수 없습니다';

  @override
  String get deepLink_errorOpenNote => '이 링크에서 메모를 열 수 없습니다';

  @override
  String get media_errorFileNotFound => '파일을 찾을 수 없습니다';

  @override
  String get media_errorOpenFile => '파일을 열 수 없습니다';

  @override
  String get update_title => '업데이트 가능';

  @override
  String get update_action => '업데이트';

  @override
  String get update_later => '나중에';

  @override
  String password_reqMinLength(int count) {
    return '$count자 이상';
  }

  @override
  String get password_reqUppercase => '대문자';

  @override
  String get password_reqDigit => '숫자';

  @override
  String get password_reqSpecial => '특수문자';

  @override
  String get ads_label => '광고';

  @override
  String get notification_channelNotes => '메모 알림';

  @override
  String get notification_channelNotesDescription => '메모 리마인더';

  @override
  String get notification_channelBadge => '앱 배지';

  @override
  String get notification_channelBadgeDescription => '앱 아이콘에 알림 개수를 표시합니다';

  @override
  String notification_noteCount(int count) {
    return '메모 $count개';
  }

  @override
  String get auth_errorRequest => '요청에 실패했습니다';

  @override
  String get auth_errorAccountDeactivated => '계정이 비활성화되었습니다';

  @override
  String get auth_errorSignIn => '로그인에 실패했습니다';

  @override
  String get auth_errorUnexpected => '예기치 않은 오류가 발생했습니다';

  @override
  String get auth_errorSendCode => '코드를 보낼 수 없습니다';

  @override
  String get auth_errorTelegramSession => 'Telegram 인증을 시작할 수 없습니다';

  @override
  String get auth_errorInvalidCode => '코드가 올바르지 않습니다';

  @override
  String get auth_errorChangePassword => '비밀번호를 변경할 수 없습니다';

  @override
  String get auth_errorTooManyRequests => '요청이 너무 많습니다';

  @override
  String get auth_errorSendEmailCode => '이메일로 코드를 보낼 수 없습니다';

  @override
  String get auth_errorTooManyAttempts => '시도 횟수가 너무 많습니다';

  @override
  String get user_errorLoadProfile => '프로필을 불러올 수 없습니다';
}
