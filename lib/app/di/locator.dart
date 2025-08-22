import 'package:app_clean_arch/app/config/env.dart';
import 'package:app_clean_arch/core/network/dio_client.dart';
import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';

import '../../features/auth/data/remote/auth_api.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/login_usecase.dart';
import '../../features/auth/presentation/viewmodel/bloc/login_bloc.dart';

final di = GetIt.instance;

Future<void> setupLocator() async {
  // Env
  di.registerLazySingleton<AppConfig>(() => AppConfig.fromDartDefine());

  // Logger
  di.registerLazySingleton<Logger>(() => Logger());

  // Dio
  di.registerLazySingleton<Dio>(() => buildDio(di<AppConfig>()));

  // API
  di.registerLazySingleton<AuthApi>(() => AuthApi(di<Dio>()));

  // Repository
  di.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(di<AuthApi>()));

  // Usecases
  di.registerLazySingleton<LoginUseCase>(() => LoginUseCase(di<AuthRepository>()));

  // ViewModel (Bloc)
  di.registerFactory<LoginBloc>(() => LoginBloc(di<LoginUseCase>()));
}

class Logger {
  void d(Object msg) => print('[D] $msg');
  void e(Object msg) => print('[E] $msg');
}