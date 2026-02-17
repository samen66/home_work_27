import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'counter_state.dart';

/// Cubit для управления счётчиком с историей действий
///
/// Демонстрирует простой способ управления состоянием без событий.
/// Подходит для простых операций, где не нужна сложная логика обработки событий.
class CounterCubit extends Cubit<CounterState> {
  CounterCubit() : super(const CounterState.initial());

  /// Увеличить счётчик на 1
  void increment() {
    final newCount = (state.count ?? 0) + 1;
    final action = CounterAction(
      type: ActionType.increment,
      timestamp: DateTime.now(),
      previousValue: state.count,
      newValue: newCount,
    );

    emit(state.copyWith(count: newCount, actions: _addActionToHistory(action)));
  }

  /// Уменьшить счётчик на 1
  void decrement() {
    final newCount = (state.count ?? 0) - 1;
    final action = CounterAction(
      type: ActionType.decrement,
      timestamp: DateTime.now(),
      previousValue: state.count,
      newValue: newCount,
    );

    emit(state.copyWith(count: newCount, actions: _addActionToHistory(action)));
  }

  /// Сбросить счётчик и очистить историю
  void reset() {
    final action = CounterAction(
      type: ActionType.reset,
      timestamp: DateTime.now(),
      previousValue: state.count,
      newValue: 0,
    );

    emit(state.copyWith(count: 0, actions: _addActionToHistory(action)));
  }

  /// Очистить только историю действий
  void clearHistory() {
    emit(state.copyWith(actions: []));
  }

  /// Добавить действие в историю (максимум 10 последних)
  List<CounterAction> _addActionToHistory(CounterAction action) {
    final updatedHistory = [action, ...state.actions];
    return updatedHistory.take(10).toList();
  }
}

/// Тип действия со счётчиком
enum ActionType { increment, decrement, reset }

/// Действие со счётчиком для истории
class CounterAction extends Equatable {
  final ActionType type;
  final DateTime timestamp;
  final int? previousValue;
  final int newValue;

  const CounterAction({
    required this.type,
    required this.timestamp,
    this.previousValue,
    required this.newValue,
  });

  String get typeName {
    switch (type) {
      case ActionType.increment:
        return 'Увеличить';
      case ActionType.decrement:
        return 'Уменьшить';
      case ActionType.reset:
        return 'Сброс';
    }
  }

  @override
  List<Object?> get props => [type, timestamp, previousValue, newValue];
}
