import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

import '../../../index.dart';

part 'auth_bloc.freezed.dart';
part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc({
    required this._getCurrentUser,
    required this._signIn,
    required this._signUp,
    required this._signOut,
    required this._resetPassword,
    required Stream<AuthUser?> authStateChanges,
  }) : super(AuthState.initial()) {
    on<AuthStatusChanged>(_onAuthStatusChanged);
    on<AuthSignInRequested>(_onSignInRequested);
    on<AuthSignUpRequested>(_onSignUpRequested);
    on<AuthSignOutRequested>(_onSignOutRequested);
    on<AuthPasswordResetRequested>(_onPasswordResetRequested);

    _authSubscription = authStateChanges.listen(
      (user) => add(AuthEvent.statusChanged(user: user)),
      onError: (Object error, StackTrace stackTrace) {
        addError(error, stackTrace);
      },
    );

    add(AuthEvent.statusChanged(user: _getCurrentUser()));
  }

  final GetCurrentUser _getCurrentUser;
  final SignIn _signIn;
  final SignUp _signUp;
  final SignOut _signOut;
  final ResetPassword _resetPassword;

  late final StreamSubscription<AuthUser?> _authSubscription;

  // ---------------------------------------------------------------------------
  // Authentication status
  // ---------------------------------------------------------------------------

  void _onAuthStatusChanged(AuthStatusChanged event, Emitter<AuthState> emit) {
    final user = event.user;

    emit(
      state.copyWith(
        status: user == null
            ? AuthStatus.unauthenticated
            : AuthStatus.authenticated,
        user: user,
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Sign in
  // ---------------------------------------------------------------------------

  Future<void> _onSignInRequested(
    AuthSignInRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(
      state.copyWith(
        operation: AuthOperation.signingIn,
        errorMessage: null,
        successMessage: null,
      ),
    );

    try {
      await _signIn(email: event.email.trim(), password: event.password);

      final user = _getCurrentUser();

      emit(
        state.copyWith(
          status: user == null
              ? AuthStatus.unauthenticated
              : AuthStatus.authenticated,
          user: user,
          operation: AuthOperation.idle,
        ),
      );
    } catch (error, stackTrace) {
      addError(error, stackTrace);

      emit(
        state.copyWith(
          operation: AuthOperation.idle,
          errorMessage: _mapError(error),
        ),
      );
    }
  }

  // ---------------------------------------------------------------------------
  // Sign up
  // ---------------------------------------------------------------------------

  Future<void> _onSignUpRequested(
    AuthSignUpRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(
      state.copyWith(
        operation: AuthOperation.signingUp,
        errorMessage: null,
        successMessage: null,
      ),
    );

    try {
      await _signUp(
        fullName: event.fullName,
        email: event.email.trim(),
        phoneNumber: event.phoneNumber,
        password: event.password,
      );

      final user = _getCurrentUser();

      if (user == null) {
        emit(
          state.copyWith(
            status: AuthStatus.unauthenticated,
            user: null,
            operation: AuthOperation.idle,
            successMessage: 'Please check your email to confirm your account.',
          ),
        );
      } else {
        emit(
          state.copyWith(
            status: AuthStatus.authenticated,
            user: user,
            operation: AuthOperation.idle,
          ),
        );
      }
    } catch (error, stackTrace) {
      addError(error, stackTrace);

      emit(
        state.copyWith(
          operation: AuthOperation.idle,
          errorMessage: _mapError(error),
        ),
      );
    }
  }

  // ---------------------------------------------------------------------------
  // Sign out
  // ---------------------------------------------------------------------------

  Future<void> _onSignOutRequested(
    AuthSignOutRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(
      state.copyWith(
        operation: AuthOperation.signingOut,
        errorMessage: null,
        successMessage: null,
      ),
    );

    try {
      await _signOut();

      emit(
        state.copyWith(
          status: AuthStatus.unauthenticated,
          user: null,
          operation: AuthOperation.idle,
        ),
      );
    } catch (error, stackTrace) {
      addError(error, stackTrace);

      emit(
        state.copyWith(
          operation: AuthOperation.idle,
          errorMessage: _mapError(error),
        ),
      );
    }
  }

  // ---------------------------------------------------------------------------
  // Password reset
  // ---------------------------------------------------------------------------

  Future<void> _onPasswordResetRequested(
    AuthPasswordResetRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(
      state.copyWith(
        operation: AuthOperation.resettingPassword,
        errorMessage: null,
        successMessage: null,
      ),
    );

    try {
      await _resetPassword(email: event.email.trim());

      emit(
        state.copyWith(
          operation: AuthOperation.idle,
          successMessage: 'Password reset email sent successfully.',
        ),
      );
    } catch (error, stackTrace) {
      addError(error, stackTrace);

      emit(
        state.copyWith(
          operation: AuthOperation.idle,
          errorMessage: _mapError(error),
        ),
      );
    }
  }

  // ---------------------------------------------------------------------------
  // Error handling
  // ---------------------------------------------------------------------------

  String _mapError(Object error) {
    return 'Something went wrong. Please try again.';
  }

  @override
  Future<void> close() async {
    await _authSubscription.cancel();
    return super.close();
  }
}
