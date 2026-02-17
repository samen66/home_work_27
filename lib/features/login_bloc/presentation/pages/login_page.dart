import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/login_bloc.dart';
import '../bloc/login_state.dart';
import '../bloc/login_event.dart';
import '../widgets/email_field.dart';
import '../widgets/password_field.dart';
import '../widgets/login_button.dart';
import '../widgets/login_status_indicator.dart';

/// Страница с примером использования Bloc
///
/// Демонстрирует:
/// - Обработку событий через Bloc
/// - Валидацию формы
/// - Состояния loading/success/error
/// - Разделение UI на маленькие виджеты
class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => LoginBloc(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Bloc: Форма логина'),
          actions: [
            BlocBuilder<LoginBloc, LoginState>(
              builder: (context, state) {
                if (state.status == LoginStatus.initial) {
                  return const SizedBox.shrink();
                }
                return IconButton(
                  icon: const Icon(Icons.refresh),
                  tooltip: 'Сбросить',
                  onPressed: () {
                    context.read<LoginBloc>().add(const LoginReset());
                  },
                );
              },
            ),
          ],
        ),
        body: const SingleChildScrollView(
          padding: EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 32),
              // Индикатор статуса
              LoginStatusIndicator(),
              SizedBox(height: 24),
              // Поле email
              EmailField(),
              SizedBox(height: 16),
              // Поле пароля
              PasswordField(),
              SizedBox(height: 24),
              // Кнопка входа
              LoginButton(),
              SizedBox(height: 16),
              // Подсказка
              _LoginHint(),
            ],
          ),
        ),
      ),
    );
  }
}

/// Подсказка для тестирования
class _LoginHint extends StatelessWidget {
  const _LoginHint();

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Для тестирования:',
              style: Theme.of(context).textTheme.titleSmall,
            ),
            const SizedBox(height: 8),
            Text(
              'Email: user@example.com\nПароль: password123',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}
