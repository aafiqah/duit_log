import '../../index.dart';

class SignUp {
  const SignUp(this._repository);

  final AuthRepository _repository;

  Future<AuthUser?> call({
    required String fullName, 
    required String email, 
    required String phoneNumber, 
    required String password,
  }) {
    return _repository.signUp(
      fullName: fullName,
      email: email,
      phoneNumber: phoneNumber,
      password: password,
    );
  }
}
