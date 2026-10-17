import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:time_leak_flutter/feature/login/data/repository/auth_repository.dart';

abstract class ResetPasswordState {}

class ResetInitial extends ResetPasswordState {}

class ResetLoading extends ResetPasswordState {}

class ResetOtpSent extends ResetPasswordState {
  final String requestId;
  ResetOtpSent(this.requestId);
}

class ResetOtpVerified extends ResetPasswordState {
  final String token;
  ResetOtpVerified(this.token);
}

class ResetSuccess extends ResetPasswordState {}

class ResetError extends ResetPasswordState {
  final String message;
  ResetError(this.message);
}

class ResetPasswordCubit extends Cubit<ResetPasswordState> {
  final AuthRepository _repository;

  ResetPasswordCubit(this._repository) : super(ResetInitial());

  void _safeEmit(ResetPasswordState state) {
    if (!isClosed) emit(state);
  }

  Future<void> sendResetOtp(String phone) async {
    _safeEmit(ResetLoading());
    try {
      final res = await _repository.requestPasswordResetOtp(phone);
      _safeEmit(ResetOtpSent(res.requestId));
    } catch (e) {
      _safeEmit(ResetError(e.toString()));
    }
  }

  Future<void> verifyResetCode(String requestId, String code) async {
    _safeEmit(ResetLoading());
    try {
      final res = await _repository.verifyPasswordResetOtp(requestId, code);
      _safeEmit(ResetOtpVerified(res.verificationToken));
    } catch (e) {
      _safeEmit(ResetError(e.toString()));
    }
  }

  Future<void> confirmNewPassword({
    required String phone,
    required String newPassword,
    required String confirmPassword,
    required String token,
  }) async {
    _safeEmit(ResetLoading());
    try {
      await _repository.confirmPasswordReset(
        phone: phone,
        newPassword: newPassword,
        confirmPassword: confirmPassword,
        verificationToken: token,
      );
      _safeEmit(ResetSuccess());
    } catch (e) {
      _safeEmit(ResetError(e.toString()));
    }
  }
}
