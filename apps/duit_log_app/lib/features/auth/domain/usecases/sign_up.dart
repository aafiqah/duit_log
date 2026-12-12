import '../../index.dart';

class SignUp {
  const SignUp(this._repository);

  final AuthRepository _repository;

  Future<AuthUser?> call({
    required String email,
    required String password,
  }) {
    return _repository.signUp(
      email: email,
      password: password,
    );
  }
}