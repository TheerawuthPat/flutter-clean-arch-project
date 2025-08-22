import 'package:app_clean_arch/features/auth/domain/entities/user.dart';
import 'package:app_clean_arch/features/auth/domain/repositories/auth_repository.dart';

import '../../../../core/result/result.dart';

class LoginUseCase {
  final AuthRepository _repo;
  const LoginUseCase(this._repo);

  Future<Result<User>> call(String email, String password) {
    return _repo.login(email, password);
  }
}
