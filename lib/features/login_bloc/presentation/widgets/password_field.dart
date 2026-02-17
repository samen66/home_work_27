import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/login_bloc.dart';
import '../bloc/login_state.dart';
import '../bloc/login_event.dart';

/// Виджет поля ввода пароля
///
/// Использует BlocSelector для оптимизации - перестраивается только
/// при изменении пароля или ошибки пароля
class PasswordField extends StatefulWidget {
  const PasswordField({super.key});

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return BlocSelector<
      LoginBloc,
      LoginState,
      ({String password, String? error})
    >(
      selector: (state) =>
          (password: state.password, error: state.passwordError),
      builder: (context, data) {
        return TextField(
          key: const Key('loginForm_passwordInput_textField'),
          onChanged: (password) {
            context.read<LoginBloc>().add(LoginPasswordChanged(password));
          },
          obscureText: _obscureText,
          decoration: InputDecoration(
            labelText: 'Пароль',
            hintText: 'Введите пароль',
            prefixIcon: const Icon(Icons.lock),
            suffixIcon: IconButton(
              icon: Icon(
                _obscureText ? Icons.visibility : Icons.visibility_off,
              ),
              onPressed: () {
                setState(() {
                  _obscureText = !_obscureText;
                });
              },
            ),
            errorText: data.error,
            border: const OutlineInputBorder(),
          ),
        );
      },
    );
  }
}
