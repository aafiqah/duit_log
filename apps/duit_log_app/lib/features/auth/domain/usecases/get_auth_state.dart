import '../../index.dart';

class GetCurrentUser {
  const GetCurrentUser(this._repository);

  final AuthRepository _repository;

  AuthUser? call() => _repository.currentUser;
}
