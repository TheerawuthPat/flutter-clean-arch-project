part of 'login_bloc.dart';

enum LoginStatus { initial, loading, success, failure }

class LoginState extends Equatable {
  final LoginStatus status;
  final User? user;
  final String? error;

  const LoginState({required this.status, this.user, this.error});

  const LoginState.initial() : this(status: LoginStatus.initial);

  LoginState copyWith({LoginStatus? status, User? user, String? error}) {
    return LoginState(
      status: status ?? this.status,
      user: user ?? this.user,
      error: error,
    );
  }

  @override
  List<Object?> get props => [status, user, error];
}