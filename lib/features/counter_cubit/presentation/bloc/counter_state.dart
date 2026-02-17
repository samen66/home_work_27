part of 'counter_cubit.dart';

/// Состояние счётчика
class CounterState extends Equatable {
  final int? count;
  final List<CounterAction> actions;

  const CounterState({this.count, this.actions = const []});

  /// Начальное состояние
  const CounterState.initial() : count = 0, actions = const [];

  CounterState copyWith({int? count, List<CounterAction>? actions}) {
    return CounterState(
      count: count ?? this.count,
      actions: actions ?? this.actions,
    );
  }

  @override
  List<Object?> get props => [count, actions];
}
