import 'package:dio/dio.dart';
import '../../../../core/result/result.dart';
import '../../../../core/errors/failure.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../remote/auth_api.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthApi _api;
  AuthRepositoryImpl(this._api);

  @override
  Future<Result<User>> login(String email, String password) async {
    try {
      final res = await _api.login({"email": email, "password": password});
      if (res.access_token != null) {
        return Ok(User(res.access_token!, res.refresh_token!));
      } else {
        return Err(Failure(res.error ?? "Unknown error"));
      }
    } on DioException catch (e) {
      return Err(Failure("Network error", cause: e, code: e.response?.statusCode));
    } catch (e) {
      return Err(Failure("Unexpected error", cause: e));
    }
  }
}