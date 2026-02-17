import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/login_bloc.dart';
import '../bloc/login_state.dart';

/// Виджет для отображения статуса логина
///
/// Использует BlocListener для обработки side effects (навигация, показ сообщений)
/// и BlocBuilder для отображения состояния
class LoginStatusIndicator extends StatelessWidget {
  const LoginStatusIndicator({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginBloc, LoginState>(
      listenWhen: (previous, current) => previous.status != current.status,
      listener: (context, state) {
        if (state.status == LoginStatus.success) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Успешный вход!'),
              backgroundColor: Colors.green,
            ),
          );
        } else if (state.status == LoginStatus.error) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Неверный email или пароль'),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      child: BlocBuilder<LoginBloc, LoginState>(
        buildWhen: (previous, current) => previous.status != current.status,
        builder: (context, state) {
          final status = state.status;
          switch (status) {
            case LoginStatus.initial:
              return const SizedBox.shrink();
            case LoginStatus.loading:
              return const Card(
                child: Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                      SizedBox(width: 16),
                      Text('Выполняется вход...'),
                    ],
                  ),
                ),
              );
            case LoginStatus.success:
              return Card(
                color: Colors.green.shade50,
                child: const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Row(
                    children: [
                      Icon(Icons.check_circle, color: Colors.green),
                      SizedBox(width: 16),
                      Text('Вход выполнен успешно!'),
                    ],
                  ),
                ),
              );
            case LoginStatus.error:
              return Card(
                color: Colors.red.shade50,
                child: const Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Row(
                    children: [
                      Icon(Icons.error, color: Colors.red),
                      SizedBox(width: 16),
                      Text('Ошибка входа. Проверьте данные.'),
                    ],
                  ),
                ),
              );
          }
        },
      ),
    );
  }
}
