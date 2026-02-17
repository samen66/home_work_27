import 'package:equatable/equatable.dart';

/// События для LoginBloc
abstract class LoginEvent extends Equatable {
  const LoginEvent();

  @override
  List<Object?> get props => [];
}

/// Изменение email
class LoginEmailChanged extends LoginEvent {
  final String email;

  const LoginEmailChanged(this.email);

  @override
  List<Object> get props => [email];
}

/// Изменение пароля
class LoginPasswordChanged extends LoginEvent {
  final String password;

  const LoginPasswordChanged(this.password);

  @override
  List<Object> get props => [password];
}

/// Отправка формы логина
class LoginSubmitted extends LoginEvent {
  const LoginSubmitted();
}

/// Сброс формы
class LoginReset extends LoginEvent {
  const LoginReset();
}
