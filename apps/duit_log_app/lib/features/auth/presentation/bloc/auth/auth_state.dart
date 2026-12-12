part of 'auth_bloc.dart';

@freezed
sealed class AuthState with _$AuthState {
  const factory AuthState.initial() = AuthInitial;

  const factory AuthState.loading() = AuthLoading;

  const factory AuthState.authenticated({
    required AuthUser user,
  }) = AuthAuthenticated;

  const factory AuthState.unauthenticated({
    String? message,
  }) = AuthUnauthenticated;

  const factory AuthState.passwordResetSent() = AuthPasswordResetSent;

  const factory AuthState.failure({
    required String message,
  }) = AuthFailure;
}