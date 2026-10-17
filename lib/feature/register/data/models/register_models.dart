/// Цели OTP (используются в Telegram OTP request и приходят в verify-ответе).
class OtpPurpose {
  static const String registration = 'registration';
  static const String login = 'login';
  static const String passwordReset = 'password_reset';
}

/// Канал доставки OTP.
class OtpChannel {
  static const String whatsapp = 'whatsapp';
  static const String telegram = 'telegram';
  static const String email = 'email';
}

/// Ответ на запрос OTP. Подходит и для WhatsApp, и для Telegram сценариев:
/// в Telegram дополнительно приходят [telegramDeepLink] и [status].
class OtpRequestResponse {
  final String requestId;
  final int expiresInSeconds;
  final String? telegramDeepLink;
  final String? status;

  OtpRequestResponse({
    required this.requestId,
    required this.expiresInSeconds,
    this.telegramDeepLink,
    this.status,
  });

  factory OtpRequestResponse.fromJson(Map<String, dynamic> json) => OtpRequestResponse(
    requestId: json['request_id'] as String,
    expiresInSeconds: (json['expires_in_seconds'] as num).toInt(),
    telegramDeepLink: json['telegram_deep_link'] as String?,
    status: json['status'] as String?,
  );
}

/// Ответ на верификацию OTP.
/// [purpose] возвращается бэкендом после изменений (registration / login / password_reset).
class OtpVerifyResponse {
  final String verificationToken;
  final String phone;
  final String? purpose;

  OtpVerifyResponse({
    required this.verificationToken,
    required this.phone,
    this.purpose,
  });

  factory OtpVerifyResponse.fromJson(Map<String, dynamic> json) => OtpVerifyResponse(
    verificationToken: json['verification_token'] as String,
    phone: json['phone'] as String,
    purpose: json['purpose'] as String?,
  );
}

/// Ответ на регистрацию (нам тут важен статус).
class RegisterResponse {
  final String status;
  RegisterResponse({required this.status});

  factory RegisterResponse.fromJson(Map<String, dynamic> json) => RegisterResponse(status: json['status'] as String);
}

/// Ответ на отправку email OTP (POST /api/v1/auth/email-otp/request).
class EmailOtpRequestResponse {
  final String requestId;
  final int expiresInSeconds;
  final String email;
  final int resendAfterSeconds;

  EmailOtpRequestResponse({
    required this.requestId,
    required this.expiresInSeconds,
    required this.email,
    required this.resendAfterSeconds,
  });

  factory EmailOtpRequestResponse.fromJson(Map<String, dynamic> json) => EmailOtpRequestResponse(
    requestId: json['request_id'] as String,
    expiresInSeconds: (json['expires_in_seconds'] as num).toInt(),
    email: json['email'] as String,
    resendAfterSeconds: (json['resend_after_seconds'] as num).toInt(),
  );
}

/// Ответ на проверку email OTP (POST /api/v1/auth/email-otp/verify).
class EmailOtpVerifyResponse {
  final String requestId;
  final String email;
  final bool verified;

  EmailOtpVerifyResponse({
    required this.requestId,
    required this.email,
    required this.verified,
  });

  factory EmailOtpVerifyResponse.fromJson(Map<String, dynamic> json) => EmailOtpVerifyResponse(
    requestId: json['request_id'] as String,
    email: json['email'] as String,
    verified: json['verified'] as bool,
  );
}
