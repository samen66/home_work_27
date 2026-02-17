import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/counter_cubit.dart';

/// Виджет для отображения истории действий
///
/// Использует BlocBuilder с buildWhen для оптимизации -
/// перестраивается только при изменении списка действий
class ActionHistory extends StatelessWidget {
  const ActionHistory({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CounterCubit, CounterState>(
      buildWhen: (previous, current) =>
          previous.actions.length != current.actions.length,
      builder: (context, state) {
        if (state.actions.isEmpty) {
          return Center(
            child: Text(
              'История действий пуста',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          );
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Последние действия (${state.actions.length}/10):',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                itemCount: state.actions.length,
                itemBuilder: (context, index) {
                  final action = state.actions[index];
                  return _ActionHistoryItem(action: action);
                },
              ),
            ),
          ],
        );
      },
    );
  }
}

/// Элемент истории действия
class _ActionHistoryItem extends StatelessWidget {
  final CounterAction action;

  const _ActionHistoryItem({required this.action});

  @override
  Widget build(BuildContext context) {
    final timeStr =
        '${action.timestamp.hour.toString().padLeft(2, '0')}:'
        '${action.timestamp.minute.toString().padLeft(2, '0')}:'
        '${action.timestamp.second.toString().padLeft(2, '0')}';

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: _getActionIcon(),
        title: Text(action.typeName),
        subtitle: Text(
          action.previousValue != null
              ? '${action.previousValue} → ${action.newValue}'
              : '→ ${action.newValue}',
        ),
        trailing: Text(timeStr, style: Theme.of(context).textTheme.bodySmall),
      ),
    );
  }

  Icon _getActionIcon() {
    switch (action.type) {
      case ActionType.increment:
        return const Icon(Icons.add, color: Colors.green);
      case ActionType.decrement:
        return const Icon(Icons.remove, color: Colors.red);
      case ActionType.reset:
        return const Icon(Icons.refresh, color: Colors.orange);
    }
  }
}
