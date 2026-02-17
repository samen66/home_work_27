import 'package:equatable/equatable.dart';

/// События для DataLoadingBloc
abstract class DataLoadingEvent extends Equatable {
  const DataLoadingEvent();

  @override
  List<Object?> get props => [];
}

/// Загрузка данных
class LoadData extends DataLoadingEvent {
  const LoadData();
}

/// Повторная загрузка данных
class RetryLoadData extends DataLoadingEvent {
  const RetryLoadData();
}
