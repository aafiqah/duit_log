import '../../index.dart';

class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl(this._remoteDataSource);

  final AuthRemoteDataSource _remoteDataSource;

  @override
  AuthUser? get currentUser => _remoteDataSource.currentUser;

  @override
  Stream<AuthUser?> get authStateChanges => _remoteDataSource.authStateChanges;

  @override
  Future<AuthUser> signIn({required String email, required String password}) async {
    final user = await _remoteDataSource.signIn(email: email, password: password);

    if (user == null) {
      throw Exception('Unable to sign in. No user returned.');
    }

    return user;
  }

  @override
  Future<AuthUser?> signUp({
    required String fullName,
    required String email,
    required String password,
  }) {
    return _remoteDataSource.signUp(fullName: fullName, email: email, password: password);
  }

  @override
  Future<void> signOut() {
    return _remoteDataSource.signOut();
  }

  @override
  Future<void> resetPassword({required String email}) {
    return _remoteDataSource.resetPassword(email: email);
  }

  @override
  Future<void> updatePassword({required String password}) {
    return _remoteDataSource.updatePassword(password: password);
  }
}
