part of 'auth_bloc.dart';

@freezed
sealed class AuthEvent with _$AuthEvent {
  const factory AuthEvent.statusChanged({required AuthUser? user}) =
      AuthStatusChanged;

  const factory AuthEvent.signInRequested({
    required String email,
    required String password,
  }) = AuthSignInRequested;

  const factory AuthEvent.signUpRequested({
    required String fullName,
    required String email,
    required String phoneNumber,
    required String password,
  }) = AuthSignUpRequested;

  const factory AuthEvent.signOutRequested() = AuthSignOutRequested;

  const factory AuthEvent.passwordResetRequested({required String email}) =
      AuthPasswordResetRequested;
}
