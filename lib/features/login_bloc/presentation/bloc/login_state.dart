import 'package:equatable/equatable.dart';

/// Состояния для LoginBloc
class LoginState extends Equatable {
  final String email;
  final String password;
  final bool isValid;
  final String? emailError;
  final String? passwordError;
  final LoginStatus status;

  const LoginState({
    this.email = '',
    this.password = '',
    this.isValid = false,
    this.emailError,
    this.passwordError,
    this.status = LoginStatus.initial,
  });

  LoginState copyWith({
    String? email,
    String? password,
    bool? isValid,
    String? emailError,
    String? passwordError,
    LoginStatus? status,
  }) {
    return LoginState(
      email: email ?? this.email,
      password: password ?? this.password,
      isValid: isValid ?? this.isValid,
      emailError: emailError,
      passwordError: passwordError,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [
    email,
    password,
    isValid,
    emailError,
    passwordError,
    status,
  ];
}

/// Статус процесса логина
enum LoginStatus { initial, loading, success, error }
