part of 'auth_bloc.dart';

enum AuthStatus { unknown, authenticated, unauthenticated }

enum AuthOperation { idle, signingIn, signingUp, signingOut, resettingPassword }

@freezed
sealed class AuthState with _$AuthState {
  const factory AuthState({
    @Default(AuthStatus.unknown) AuthStatus status,
    AuthUser? user,
    @Default(AuthOperation.idle) AuthOperation operation,
    String? errorMessage,
    String? successMessage,
  }) = _AuthState;

  factory AuthState.initial() => AuthState(
    status: AuthStatus.unknown,
    user: null,
    operation: AuthOperation.idle,
    errorMessage: null,
    successMessage: null,
  );
}
