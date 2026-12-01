// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get login_welcomeBack => 'おかえりなさい';

  @override
  String get login_subtitle => 'TimeLeakアカウントにサインイン';

  @override
  String get login_phoneLabel => '電話番号';

  @override
  String get login_passwordLabel => 'パスワード';

  @override
  String get login_forgotPassword => 'パスワードをお忘れですか？';

  @override
  String get login_signIn => 'サインイン';

  @override
  String get login_noAccount => 'アカウントをお持ちでない方は';

  @override
  String get login_registerLink => '新規登録';

  @override
  String get register_title => '新規登録';

  @override
  String get register_phoneSubtitle => '確認コードを受け取る電話番号を入力してください';

  @override
  String get register_phoneLabel => '電話番号';

  @override
  String get register_getCode => 'コードを取得';

  @override
  String get register_errorEnterPhone => '電話番号を入力してください';

  @override
  String get register_verifyTitle => '確認';

  @override
  String register_verifySubtitle(String phone) {
    return '$phone にコードを送信しました';
  }

  @override
  String get register_smsCodeLabel => 'SMSコード';

  @override
  String get register_resendCode => 'コードを再送信';

  @override
  String get register_confirm => '確認する';

  @override
  String get register_errorEnterFullCode => 'コードをすべて入力してください';

  @override
  String get register_passwordTitle => 'パスワードを作成';

  @override
  String get register_passwordSubtitle => '安全のため8文字以上で設定してください';

  @override
  String get register_confirmPasswordLabel => 'パスワードの確認';

  @override
  String get register_complete => '登録を完了';

  @override
  String get register_success => '登録が完了しました！';

  @override
  String get register_errorFillAllFields => 'すべての項目を入力してください';

  @override
  String get register_errorPasswordsMismatch => 'パスワードが一致しません';

  @override
  String get register_errorPasswordTooShort => 'パスワードが短すぎます';

  @override
  String get reset_title => 'パスワードの再設定';

  @override
  String get reset_subtitle => 'アクセスコードを受け取る電話番号を入力してください';

  @override
  String get reset_sendCode => 'コードを送信';

  @override
  String get reset_verifyTitle => '確認コード';

  @override
  String reset_verifySubtitle(String phone) {
    return '次の番号に送信しました\n$phone';
  }

  @override
  String get reset_resendCode => '再送信';

  @override
  String get reset_continue => '続ける';

  @override
  String get reset_newPasswordTitle => '新しいパスワード';

  @override
  String get reset_newPasswordSubtitle => 'アカウントの新しいパスワードを作成してください';

  @override
  String get reset_passwordHint => 'パスワード';

  @override
  String get reset_confirmPasswordHint => 'パスワードを再入力';

  @override
  String get reset_updatePassword => 'パスワードを更新';

  @override
  String get reset_success => 'パスワードを変更しました！';

  @override
  String get reset_errorFillAllFields => 'すべての項目を入力してください';

  @override
  String get reset_errorPasswordsMismatch => 'パスワードが一致しません';

  @override
  String get pin_screenTitle => '認証';

  @override
  String get pin_accessCode => 'アクセスコード';

  @override
  String get pin_createCode => 'アクセスコードを作成';

  @override
  String get pin_confirmCode => 'コードを確認';

  @override
  String get pin_wrongCode => 'コードが正しくありません';

  @override
  String get pin_codesDoNotMatch => 'コードが一致しません';

  @override
  String get pin_biometricReason => 'アプリのロックを解除';

  @override
  String get drawer_settings => '設定';

  @override
  String get drawer_language => '言語';

  @override
  String get drawer_logout => 'ログアウト';

  @override
  String get drawer_logoutConfirmTitle => 'ログアウトしますか？';

  @override
  String get drawer_logoutConfirmBody => '次回は電話番号とパスワードで再度サインインする必要があります。';

  @override
  String get drawer_logoutConfirmYes => 'ログアウト';

  @override
  String get drawer_logoutConfirmCancel => 'キャンセル';

  @override
  String get drawer_about => 'アプリについて';

  @override
  String get about_title => 'アプリについて';

  @override
  String get about_versionLabel => 'バージョン';

  @override
  String get about_description =>
      '書類の有効期限や、仕事関連のタスクを忘れてしまうことはありませんか？\n\nその結果、問題、無駄な出費、時間の浪費、そして利益の損失につながります！\n\nTimeLeakアプリを使えば、カレンダーの該当日にタスク情報（写真、動画、音声メッセージ、書類など）を簡単に添付できます。\n\n期限が近づくと、TimeLeakからスマートフォンに音と画面による通知が届きます。\n\nこのタスク情報を従業員、配偶者、お子様などに転送して、タスクを割り当てることもできます。';

  @override
  String get about_reference => 'リファレンス：Maksat Tleshov';

  @override
  String get about_privacyPolicy => 'プライバシーポリシー';

  @override
  String get about_deleteAccount => 'アカウントを削除';

  @override
  String get about_deleteDialogTitle => 'アカウントを無効にしますか？';

  @override
  String get about_deleteDialogBody => 'アカウントは無効になり、再度サインインできなくなります。';

  @override
  String get about_deleteDialogConfirm => '無効にする';

  @override
  String get about_deleteDialogCancel => 'キャンセル';

  @override
  String get about_deleteErrorNoProfile => 'プロフィールを読み込めませんでした。もう一度お試しください。';

  @override
  String get about_deleteErrorForbidden =>
      '無効にできませんでした：アクセスが拒否されました。サポートにお問い合わせください。';

  @override
  String get onboarding_title => '忘れていませんか？';

  @override
  String get onboarding_page1_bullets =>
      '• 運転免許の期限切れ => 罰金、再試験、レッカー移動\n• 結婚記念日 => 家庭のトラブル';

  @override
  String get onboarding_page1_question => 'どうやって思い出しますか？';

  @override
  String get onboarding_page1_conclusion => 'モバイルアプリTimeLeakにお任せください！';

  @override
  String get onboarding_page2_bullet => '• 税務申告 => 経理担当者と会社に罰金';

  @override
  String get onboarding_page2_conclusion =>
      'TimeLeakなら、写真、動画、音声メモを撮るか書類を選んで、日付をタップするだけ！';

  @override
  String get onboarding_next => '次へ';

  @override
  String get onboarding_skip => 'スキップ';

  @override
  String calendar_defaultNoteTitle(String date) {
    return 'TimeLeakからのリマインダー：$dateにメモがあります';
  }

  @override
  String get calendar_reminderNotificationBody => 'メモがあります';

  @override
  String get calendar_cameraSheetTitle => 'カメラ';

  @override
  String get calendar_cameraPhoto => '写真を撮る';

  @override
  String get calendar_cameraVideo => '動画を撮る';

  @override
  String get calendar_selectDayFirst => '先にカレンダーで日付を選択してください';

  @override
  String get calendar_status_fileSaved => 'ファイルを保存しました';

  @override
  String get calendar_status_saveError => '保存に失敗しました';

  @override
  String get calendar_status_fileDeleted => 'ファイルを削除しました';

  @override
  String get calendar_status_deleteError => '削除に失敗しました';

  @override
  String get calendar_status_fileExportedToDownloads => 'ダウンロードに保存しました';

  @override
  String get calendar_status_exportError => 'エクスポートに失敗しました';

  @override
  String get calendar_action_onRepeat => '繰り返し中';

  @override
  String get calendar_action_delete => '削除';

  @override
  String get calendar_deleteSeriesTitle => '繰り返しメモを削除しますか？';

  @override
  String get calendar_deleteSeriesBody => '繰り返しのすべての日付からメモが削除されます。';

  @override
  String get calendar_action_download => 'ダウンロード';

  @override
  String get calendar_action_remind => '通知';

  @override
  String get calendar_status_reminderSaved => 'リマインダーを保存しました';

  @override
  String calendar_recordingStatus(String duration) {
    return '録音中：$duration';
  }

  @override
  String get calendar_reminderDialog_title => 'リマインダー';

  @override
  String get calendar_reminderDialog_afterAttachTitle => '通知する';

  @override
  String get calendar_reminderDialog_current => '現在：';

  @override
  String get calendar_reminderDialog_changeTo => '変更先';

  @override
  String get calendar_reminderDialog_yearly_title => '毎年';

  @override
  String get calendar_reminderDialog_yearly_subtitle => '365日後';

  @override
  String get calendar_reminderDialog_quarterly_title => '四半期ごと';

  @override
  String get calendar_reminderDialog_quarterly_subtitle => '3か月後';

  @override
  String get calendar_reminderDialog_monthly_title => '毎月';

  @override
  String get calendar_reminderDialog_monthly_subtitle => '30日後';

  @override
  String get calendar_reminderDialog_customDays_title => 'カスタム';

  @override
  String get calendar_reminderDialog_customDays_subtitle => '日数を入力';

  @override
  String get calendar_reminderDialog_everyDay_title => '毎日';

  @override
  String get calendar_reminderDialog_everyDay_subtitle => '24時間後';

  @override
  String get calendar_reminderDialog_custom_title => 'カスタム';

  @override
  String get calendar_reminderDialog_custom_subtitle => '日、時間、分を指定';

  @override
  String get calendar_reminderDialog_unit_days => '日';

  @override
  String get calendar_reminderDialog_unit_hours => '時間';

  @override
  String get calendar_reminderDialog_unit_minutes => '分';

  @override
  String get calendar_reminderDialog_save => '保存';

  @override
  String get calendar_reminderDialog_setError => 'リマインダーを設定できませんでした';

  @override
  String get calendar_reminderLabel_notSet => '未設定';

  @override
  String get calendar_reminderLabel_yearly => '毎年';

  @override
  String get calendar_reminderLabel_quarterly => '四半期ごと';

  @override
  String get calendar_reminderLabel_monthly => '毎月';

  @override
  String get calendar_reminderLabel_everyDay => '毎日';

  @override
  String calendar_reminderLabel_inDays(int count) {
    return '$count日後';
  }

  @override
  String calendar_reminderLabel_inHours(int count) {
    return '$count時間後';
  }

  @override
  String calendar_reminderLabel_inMinutes(int count) {
    return '$count分後';
  }

  @override
  String get calendar_reminderDialog_hint_days => '日数';

  @override
  String get calendar_reminderDialog_hint_hours => '時間数';

  @override
  String get calendar_reminderDialog_hint_minutes => '分数';

  @override
  String get calendar_reminderDialog_suffix_days => '日';

  @override
  String get calendar_reminderDialog_suffix_hours => '時間';

  @override
  String get calendar_reminderDialog_suffix_minutes => '分';

  @override
  String get note_titleHeading => 'メモのタイトル';

  @override
  String get note_editHeading => 'メモを編集';

  @override
  String note_recordingProgress(String elapsed, String limit) {
    return '録音中 $elapsed / $limit';
  }

  @override
  String get note_typeHeading => 'メモの種類';

  @override
  String get note_typeOneTime => '1回のみ';

  @override
  String get note_typeRecurring => '繰り返し';

  @override
  String get note_recurrenceWeekly => '毎週';

  @override
  String get note_reminderDaysHint => '何日前に通知するか';

  @override
  String note_daysCount(int count) {
    return '$count日';
  }

  @override
  String get share_title => '共有';

  @override
  String share_message(String title, String url) {
    return '$title — TimeLeakで開く：$url';
  }

  @override
  String get share_errorNotSynced => 'このメモはまだ同期されていません';

  @override
  String get share_errorCreateLink => 'リンクを作成できませんでした';

  @override
  String get deepLink_errorOpenNote => 'このリンクからメモを開けませんでした';

  @override
  String get media_errorFileNotFound => 'ファイルが見つかりません';

  @override
  String get media_errorOpenFile => 'ファイルを開けませんでした';

  @override
  String get update_title => 'アップデートがあります';

  @override
  String get update_action => 'アップデート';

  @override
  String get update_later => '後で';

  @override
  String password_reqMinLength(int count) {
    return '$count文字以上';
  }

  @override
  String get password_reqUppercase => '大文字';

  @override
  String get password_reqDigit => '数字';

  @override
  String get password_reqSpecial => '記号';

  @override
  String get ads_label => '広告';

  @override
  String get notification_channelNotes => 'メモのリマインダー';

  @override
  String get notification_channelNotesDescription => 'メモのリマインダー通知';

  @override
  String get notification_channelBadge => 'アプリバッジ';

  @override
  String get notification_channelBadgeDescription => 'アプリアイコンにリマインダーの件数を表示します';

  @override
  String notification_noteCount(int count) {
    return '$count件のメモ';
  }

  @override
  String get auth_errorRequest => 'リクエストに失敗しました';

  @override
  String get auth_errorAccountDeactivated => 'アカウントは無効です';

  @override
  String get auth_errorSignIn => 'サインインに失敗しました';

  @override
  String get auth_errorUnexpected => '予期しないエラーが発生しました';

  @override
  String get auth_errorSendCode => 'コードを送信できませんでした';

  @override
  String get auth_errorTelegramSession => 'Telegram認証を開始できませんでした';

  @override
  String get auth_errorInvalidCode => 'コードが正しくありません';

  @override
  String get auth_errorChangePassword => 'パスワードを変更できませんでした';

  @override
  String get auth_errorTooManyRequests => 'リクエストが多すぎます';

  @override
  String get auth_errorSendEmailCode => 'メールでコードを送信できませんでした';

  @override
  String get auth_errorTooManyAttempts => '試行回数が多すぎます';

  @override
  String get user_errorLoadProfile => 'プロフィールを読み込めませんでした';
}
