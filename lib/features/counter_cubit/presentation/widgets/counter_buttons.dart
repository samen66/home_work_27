import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/counter_cubit.dart';

/// Виджет с кнопками управления счётчиком
class CounterButtons extends StatelessWidget {
  const CounterButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        // Кнопка уменьшения
        FloatingActionButton(
          heroTag: 'decrement',
          onPressed: () => context.read<CounterCubit>().decrement(),
          tooltip: 'Уменьшить',
          child: const Icon(Icons.remove),
        ),
        // Кнопка сброса
        ElevatedButton.icon(
          onPressed: () => context.read<CounterCubit>().reset(),
          icon: const Icon(Icons.refresh),
          label: const Text('Сброс'),
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          ),
        ),
        // Кнопка увеличения
        FloatingActionButton(
          heroTag: 'increment',
          onPressed: () => context.read<CounterCubit>().increment(),
          tooltip: 'Увеличить',
          child: const Icon(Icons.add),
        ),
      ],
    );
  }
}
