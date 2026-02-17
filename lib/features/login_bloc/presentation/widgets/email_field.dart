import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/login_bloc.dart';
import '../bloc/login_state.dart';
import '../bloc/login_event.dart';

/// Виджет поля ввода email
///
/// Использует BlocSelector для оптимизации - перестраивается только
/// при изменении email или ошибки email
class EmailField extends StatelessWidget {
  const EmailField({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<LoginBloc, LoginState, ({String email, String? error})>(
      selector: (state) => (email: state.email, error: state.emailError),
      builder: (context, data) {
        return TextField(
          key: const Key('loginForm_emailInput_textField'),
          onChanged: (email) {
            context.read<LoginBloc>().add(LoginEmailChanged(email));
          },
          keyboardType: TextInputType.emailAddress,
          decoration: InputDecoration(
            labelText: 'Email',
            hintText: 'example@mail.com',
            prefixIcon: const Icon(Icons.email),
            errorText: data.error,
            border: const OutlineInputBorder(),
          ),
        );
      },
    );
  }
}
