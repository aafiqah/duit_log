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
  })  : super(const AuthState.initial()) {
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

  void _onAuthStatusChanged(
    AuthStatusChanged event,
    Emitter<AuthState> emit,
  ) {
    final user = event.user;

    if (user == null) {
      emit(const AuthState.unauthenticated());
    } else {
      emit(AuthState.authenticated(user: user));
    }
  }

  Future<void> _onSignInRequested(
    AuthSignInRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthState.loading());

    try {
      await _signIn(
        email: event.email.trim(),
        password: event.password,
      );
    } catch (error, stackTrace) {
      addError(error, stackTrace);

      emit(AuthState.failure(message: _mapError(error)));
    }
  }

  Future<void> _onSignUpRequested(
    AuthSignUpRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthState.loading());

    try {
      final user = await _signUp(
        email: event.email.trim(),
        password: event.password,
      );

      if (user == null) {
        emit(
          const AuthState.unauthenticated(
            message: 'Please check your email to confirm your account.',
          ),
        );
      }
    } catch (error, stackTrace) {
      addError(error, stackTrace);

      emit(AuthState.failure(message: _mapError(error)));
    }
  }

  Future<void> _onSignOutRequested(
    AuthSignOutRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthState.loading());

    try {
      await _signOut();
    } catch (error, stackTrace) {
      addError(error, stackTrace);

      emit(AuthState.failure(message: _mapError(error)));
    }
  }

  Future<void> _onPasswordResetRequested(
    AuthPasswordResetRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthState.loading());

    try {
      await _resetPassword(email: event.email.trim());

      emit(const AuthState.passwordResetSent());
    } catch (error, stackTrace) {
      addError(error, stackTrace);

      emit(AuthState.failure(message: _mapError(error)));
    }
  }

  String _mapError(Object error) {
    return 'Something went wrong. Please try again.';
  }

  @override
  Future<void> close() async {
    await _authSubscription.cancel();
    return super.close();
  }
}
