import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../../../core/result/result.dart';
import '../../../domain/entities/user.dart';
import '../../../domain/usecases/login_usecase.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final LoginUseCase _login;
  LoginBloc(this._login) : super(const LoginState.initial()) {
    on<LoginSubmitted>((event, emit) async {
      emit(state.copyWith(status: LoginStatus.loading, error: null));
      final res = await _login(event.email, event.password);
      if (res is Ok<User>) {
        emit(state.copyWith(status: LoginStatus.success, user: res.value));
      } else {
        final failure = (res as Err<User>).failure;
        emit(state.copyWith(status: LoginStatus.failure, error: failure.message));
      }
    });
  }
}