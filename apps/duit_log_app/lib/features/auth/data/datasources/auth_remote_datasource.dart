
import 'package:supabase_flutter/supabase_flutter.dart' as supabase;

import '../../index.dart';

class AuthRemoteDataSource {
  const AuthRemoteDataSource(this._client);

  final supabase.SupabaseClient _client;

  AuthUserModel? get currentUser {
    final user = _client.auth.currentUser;

    if (user == null) return null;

    return AuthUserModel.fromSupabaseUser(user);
  }

  Stream<AuthUserModel?> get authStateChanges {
    return _client.auth.onAuthStateChange.map((data) {
      final user = data.session?.user;

      if (user == null) return null;

      return AuthUserModel.fromSupabaseUser(user);
    });
  }

  Future<AuthUserModel?> signIn({
    required String email,
    required String password,
  }) async {
    final response = await _client.auth.signInWithPassword(
      email: email,
      password: password,
    );

    final user = response.user;

    if (user == null) return null;

    return AuthUserModel.fromSupabaseUser(user);
  }

  Future<AuthUserModel?> signUp({
    required String email,
    required String password,
  }) async {
    final response = await _client.auth.signUp(
      email: email,
      password: password,
    );

    final user = response.user;

    if (user == null) return null;

    return AuthUserModel.fromSupabaseUser(user);
  }

  Future<void> signOut() async {
    await _client.auth.signOut();
  }

  Future<void> resetPassword({
    required String email,
  }) async {
    await _client.auth.resetPasswordForEmail(email);
  }
}
