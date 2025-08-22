import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../dto/auth_response_dto.dart';

part 'auth_api.g.dart';

@RestApi()
abstract class AuthApi {
  factory AuthApi(Dio dio, {String baseUrl}) = _AuthApi;

  @POST('/api/v1/auth/login')
  Future<AuthResponseDto> login(@Body() Map<String, dynamic> body);
}
