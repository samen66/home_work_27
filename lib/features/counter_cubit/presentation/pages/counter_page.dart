import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/counter_cubit.dart';
import '../widgets/counter_display.dart';
import '../widgets/counter_buttons.dart';
import '../widgets/action_history.dart';

/// Страница с примером использования Cubit
///
/// Демонстрирует:
/// - Простое управление состоянием через Cubit
/// - Отслеживание истории действий
/// - Разделение UI на маленькие виджеты
class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CounterCubit(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Cubit: Счётчик'),
          actions: [
            BlocBuilder<CounterCubit, CounterState>(
              buildWhen: (previous, current) =>
                  previous.actions.length != current.actions.length,
              builder: (context, state) {
                if (state.actions.isEmpty) {
                  return const SizedBox.shrink();
                }
                return IconButton(
                  icon: const Icon(Icons.clear_all),
                  tooltip: 'Очистить историю',
                  onPressed: () {
                    context.read<CounterCubit>().clearHistory();
                  },
                );
              },
            ),
          ],
        ),
        body: const Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            children: [
              // Отображение счётчика
              CounterDisplay(),
              SizedBox(height: 24),
              // Кнопки управления
              CounterButtons(),
              SizedBox(height: 24),
              // История действий
              Expanded(child: ActionHistory()),
            ],
          ),
        ),
      ),
    );
  }
}
