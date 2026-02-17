import 'package:equatable/equatable.dart';

/// Состояния для DataLoadingBloc
abstract class DataLoadingState extends Equatable {
  const DataLoadingState();

  @override
  List<Object?> get props => [];
}

/// Начальное состояние
class DataLoadingInitial extends DataLoadingState {
  const DataLoadingInitial();
}

/// Состояние загрузки
class DataLoadingLoading extends DataLoadingState {
  const DataLoadingLoading();
}

/// Состояние успешной загрузки
class DataLoadingSuccess extends DataLoadingState {
  final List<String> data;

  const DataLoadingSuccess(this.data);

  @override
  List<Object> get props => [data];
}

/// Состояние ошибки
class DataLoadingError extends DataLoadingState {
  final String message;

  const DataLoadingError(this.message);

  @override
  List<Object> get props => [message];
}
