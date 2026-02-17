import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/login_bloc.dart';
import '../bloc/login_state.dart';
import '../bloc/login_event.dart';

/// Виджет кнопки входа
///
/// Использует BlocSelector для оптимизации - перестраивается только
/// при изменении статуса или валидности формы
class LoginButton extends StatelessWidget {
  const LoginButton({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<
      LoginBloc,
      LoginState,
      ({bool isValid, LoginStatus status})
    >(
      selector: (state) => (isValid: state.isValid, status: state.status),
      builder: (context, data) {
        final isLoading = data.status == LoginStatus.loading;

        return ElevatedButton(
          key: const Key('loginForm_submit_button'),
          onPressed: (data.isValid && !isLoading)
              ? () {
                  context.read<LoginBloc>().add(const LoginSubmitted());
                }
              : null,
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 16),
          ),
          child: isLoading
              ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Text('Войти'),
        );
      },
    );
  }
}
