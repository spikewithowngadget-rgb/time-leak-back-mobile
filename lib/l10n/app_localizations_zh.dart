// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get login_welcomeBack => '欢迎回来';

  @override
  String get login_subtitle => '登录你的 TimeLeak 账户';

  @override
  String get login_phoneLabel => '手机';

  @override
  String get login_passwordLabel => '密码';

  @override
  String get login_forgotPassword => '忘记密码？';

  @override
  String get login_signIn => '登录';

  @override
  String get login_noAccount => '没有账户？';

  @override
  String get login_registerLink => '注册';

  @override
  String get register_title => '注册';

  @override
  String get register_phoneSubtitle => '输入手机号码以接收验证码';

  @override
  String get register_phoneLabel => '手机号码';

  @override
  String get register_getCode => '获取验证码';

  @override
  String get register_errorEnterPhone => '请输入手机号码';

  @override
  String get register_verifyTitle => '验证';

  @override
  String register_verifySubtitle(String phone) {
    return '我们已将验证码发送至 $phone';
  }

  @override
  String get register_smsCodeLabel => '短信验证码';

  @override
  String get register_resendCode => '重新发送验证码';

  @override
  String get register_confirm => '确认';

  @override
  String get register_errorEnterFullCode => '请输入完整的验证码';

  @override
  String get register_passwordTitle => '创建密码';

  @override
  String get register_passwordSubtitle => '请使用至少 8 个字符以确保密码安全';

  @override
  String get register_confirmPasswordLabel => '确认密码';

  @override
  String get register_complete => '完成注册';

  @override
  String get register_success => '注册成功！';

  @override
  String get register_errorFillAllFields => '请填写所有字段';

  @override
  String get register_errorPasswordsMismatch => '两次输入的密码不一致';

  @override
  String get register_errorPasswordTooShort => '密码太短';

  @override
  String get reset_title => '找回密码';

  @override
  String get reset_subtitle => '输入手机号码以接收访问码';

  @override
  String get reset_sendCode => '发送验证码';

  @override
  String get reset_verifyTitle => '验证码';

  @override
  String reset_verifySubtitle(String phone) {
    return '已发送至\n$phone';
  }

  @override
  String get reset_resendCode => '再次发送';

  @override
  String get reset_continue => '继续';

  @override
  String get reset_newPasswordTitle => '新密码';

  @override
  String get reset_newPasswordSubtitle => '为你的账户创建新密码';

  @override
  String get reset_passwordHint => '密码';

  @override
  String get reset_confirmPasswordHint => '再次输入密码';

  @override
  String get reset_updatePassword => '更新密码';

  @override
  String get reset_success => '密码修改成功！';

  @override
  String get reset_errorFillAllFields => '请填写所有字段';

  @override
  String get reset_errorPasswordsMismatch => '两次输入的密码不一致';

  @override
  String get pin_screenTitle => '授权';

  @override
  String get pin_accessCode => '访问码';

  @override
  String get pin_createCode => '创建访问码';

  @override
  String get pin_confirmCode => '确认访问码';

  @override
  String get pin_wrongCode => '访问码错误';

  @override
  String get pin_codesDoNotMatch => '两次输入的访问码不一致';

  @override
  String get pin_biometricReason => '解锁应用';

  @override
  String get drawer_settings => '设置';

  @override
  String get drawer_language => '语言';

  @override
  String get drawer_logout => '退出登录';

  @override
  String get drawer_logoutConfirmTitle => '退出登录？';

  @override
  String get drawer_logoutConfirmBody => '你需要重新使用手机号和密码登录。';

  @override
  String get drawer_logoutConfirmYes => '退出';

  @override
  String get drawer_logoutConfirmCancel => '取消';

  @override
  String get drawer_about => '关于应用';

  @override
  String get about_title => '关于应用';

  @override
  String get about_versionLabel => '版本';

  @override
  String get about_description =>
      '忘记文件过期日期或任务（无论是个人事务还是工作事务）？\n\n结果：问题不断、不必要的开支、时间浪费、利润损失！\n\n在 TimeLeak 应用中，只需点击即可将任务信息（照片/视频/语音消息/文档）附加到日历中的相应日期！\n\n截止日期临近时，TimeLeak 会在您的智能手机上发出声音和视觉通知。\n\n您还可以将此任务信息转发给员工、配偶或子女，并分配给他们！';

  @override
  String get about_reference => '参考：Maksat Tleshov';

  @override
  String get about_privacyPolicy => '隐私政策';

  @override
  String get about_deleteAccount => '删除账号';

  @override
  String get about_deleteDialogTitle => '停用账号？';

  @override
  String get about_deleteDialogBody => '你的账号将被停用，之后将无法再次登录。';

  @override
  String get about_deleteDialogConfirm => '停用';

  @override
  String get about_deleteDialogCancel => '取消';

  @override
  String get about_deleteErrorNoProfile => '无法加载你的资料。请重试。';

  @override
  String get about_deleteErrorForbidden => '无法停用账户：访问被拒绝。请联系客服。';

  @override
  String get onboarding_title => '忘了吗？';

  @override
  String get onboarding_page1_bullets =>
      '• 驾照过期 => 罚款、重考、扣车场\n• 结婚纪念日 => 家里不高兴';

  @override
  String get onboarding_page1_question => '怎么提醒自己？';

  @override
  String get onboarding_page1_conclusion => 'TimeLeak 移动应用来帮你！';

  @override
  String get onboarding_page2_bullet => '• 报税 => 对会计和公司的罚款';

  @override
  String get onboarding_page2_conclusion =>
      '在 TimeLeak 中拍照、录像、语音或选择文件，然后点击对应日期即可！';

  @override
  String get onboarding_next => '下一步';

  @override
  String get onboarding_skip => '跳过';

  @override
  String calendar_defaultNoteTitle(String date) {
    return 'TimeLeak 提醒：$date，您有一条笔记';
  }

  @override
  String get calendar_reminderNotificationBody => '您有一条笔记';

  @override
  String get calendar_cameraSheetTitle => '相机';

  @override
  String get calendar_cameraPhoto => '拍照';

  @override
  String get calendar_cameraVideo => '录像';

  @override
  String get calendar_selectDayFirst => '请先在日历中选择日期';

  @override
  String get calendar_status_fileSaved => '文件已保存';

  @override
  String get calendar_status_saveError => '保存失败';

  @override
  String get calendar_status_fileDeleted => '文件已删除';

  @override
  String get calendar_status_deleteError => '删除失败';

  @override
  String get calendar_status_fileExportedToDownloads => '已保存到下载';

  @override
  String get calendar_status_exportError => '导出失败';

  @override
  String get calendar_action_onRepeat => '重复';

  @override
  String get calendar_action_delete => '删除';

  @override
  String get calendar_deleteSeriesTitle => '删除循环笔记？';

  @override
  String get calendar_deleteSeriesBody => '该笔记将从所有重复日期中删除。';

  @override
  String get calendar_action_download => '下载';

  @override
  String get calendar_action_remind => '提醒';

  @override
  String get calendar_status_reminderSaved => '提醒已保存';

  @override
  String calendar_recordingStatus(String duration) {
    return '录音：$duration';
  }

  @override
  String get calendar_reminderDialog_title => '提醒';

  @override
  String get calendar_reminderDialog_afterAttachTitle => '提醒我';

  @override
  String get calendar_reminderDialog_current => '当前：';

  @override
  String get calendar_reminderDialog_changeTo => '更改为';

  @override
  String get calendar_reminderDialog_yearly_title => '每年';

  @override
  String get calendar_reminderDialog_yearly_subtitle => '365 天后';

  @override
  String get calendar_reminderDialog_quarterly_title => '每季度';

  @override
  String get calendar_reminderDialog_quarterly_subtitle => '3 个月后';

  @override
  String get calendar_reminderDialog_monthly_title => '每月';

  @override
  String get calendar_reminderDialog_monthly_subtitle => '30 天后';

  @override
  String get calendar_reminderDialog_customDays_title => '自定义';

  @override
  String get calendar_reminderDialog_customDays_subtitle => '输入天数';

  @override
  String get calendar_reminderDialog_everyDay_title => '每天';

  @override
  String get calendar_reminderDialog_everyDay_subtitle => '24 小时后';

  @override
  String get calendar_reminderDialog_custom_title => '自定义';

  @override
  String get calendar_reminderDialog_custom_subtitle => '设置天、小时或分钟';

  @override
  String get calendar_reminderDialog_unit_days => '天';

  @override
  String get calendar_reminderDialog_unit_hours => '小时';

  @override
  String get calendar_reminderDialog_unit_minutes => '分钟';

  @override
  String get calendar_reminderDialog_save => '保存';

  @override
  String get calendar_reminderDialog_setError => '无法设置提醒';

  @override
  String get calendar_reminderLabel_notSet => '未设置';

  @override
  String get calendar_reminderLabel_yearly => '每年';

  @override
  String get calendar_reminderLabel_quarterly => '每季度';

  @override
  String get calendar_reminderLabel_monthly => '每月';

  @override
  String get calendar_reminderLabel_everyDay => '每天';

  @override
  String calendar_reminderLabel_inDays(int count) {
    return '$count 天后';
  }

  @override
  String calendar_reminderLabel_inHours(int count) {
    return '$count 小时后';
  }

  @override
  String calendar_reminderLabel_inMinutes(int count) {
    return '$count 分钟后';
  }

  @override
  String get calendar_reminderDialog_hint_days => '天数';

  @override
  String get calendar_reminderDialog_hint_hours => '小时数';

  @override
  String get calendar_reminderDialog_hint_minutes => '分钟数';

  @override
  String get calendar_reminderDialog_suffix_days => '天';

  @override
  String get calendar_reminderDialog_suffix_hours => '小时';

  @override
  String get calendar_reminderDialog_suffix_minutes => '分钟';

  @override
  String get note_titleHeading => '笔记标题';

  @override
  String get note_editHeading => '编辑笔记';

  @override
  String note_recordingProgress(String elapsed, String limit) {
    return '正在录音 $elapsed / $limit';
  }

  @override
  String get note_typeHeading => '笔记类型';

  @override
  String get note_typeOneTime => '一次性';

  @override
  String get note_typeRecurring => '循环';

  @override
  String get note_recurrenceWeekly => '每周';

  @override
  String get note_reminderDaysHint => '提前几天提醒';

  @override
  String note_daysCount(int count) {
    return '$count 天';
  }

  @override
  String get share_title => '分享';

  @override
  String share_message(String title, String url) {
    return '$title — 在 TimeLeak 中打开：$url';
  }

  @override
  String get share_errorNotSynced => '此笔记尚未同步';

  @override
  String get share_errorCreateLink => '无法创建链接';

  @override
  String get deepLink_errorOpenNote => '无法通过此链接打开笔记';

  @override
  String get media_errorFileNotFound => '找不到文件';

  @override
  String get media_errorOpenFile => '无法打开文件';

  @override
  String get update_title => '有可用更新';

  @override
  String get update_action => '更新';

  @override
  String get update_later => '稍后';

  @override
  String password_reqMinLength(int count) {
    return '至少 $count 个字符';
  }

  @override
  String get password_reqUppercase => '大写字母';

  @override
  String get password_reqDigit => '数字';

  @override
  String get password_reqSpecial => '特殊字符';

  @override
  String get ads_label => '广告';

  @override
  String get notification_channelNotes => '笔记提醒';

  @override
  String get notification_channelNotesDescription => '你的笔记提醒';

  @override
  String get notification_channelBadge => '应用角标';

  @override
  String get notification_channelBadgeDescription => '在应用图标上显示提醒数量';

  @override
  String notification_noteCount(int count) {
    return '$count 条笔记';
  }

  @override
  String get auth_errorRequest => '请求失败';

  @override
  String get auth_errorAccountDeactivated => '账户已停用';

  @override
  String get auth_errorSignIn => '登录失败';

  @override
  String get auth_errorUnexpected => '发生意外错误';

  @override
  String get auth_errorSendCode => '无法发送验证码';

  @override
  String get auth_errorTelegramSession => '无法启动 Telegram 验证';

  @override
  String get auth_errorInvalidCode => '验证码错误';

  @override
  String get auth_errorChangePassword => '无法修改密码';

  @override
  String get auth_errorTooManyRequests => '请求过于频繁';

  @override
  String get auth_errorSendEmailCode => '无法通过电子邮件发送验证码';

  @override
  String get auth_errorTooManyAttempts => '尝试次数过多';

  @override
  String get user_errorLoadProfile => '无法加载你的资料';
}
