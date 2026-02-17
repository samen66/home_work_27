import 'dart:math';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'data_loading_event.dart';
import 'data_loading_state.dart';

/// Bloc для загрузки данных с состояниями loading/success/error
///
/// Практическое задание: экран загрузки данных с 3 состояниями и кнопкой "Повторить"
class DataLoadingBloc extends Bloc<DataLoadingEvent, DataLoadingState> {
  DataLoadingBloc() : super(const DataLoadingInitial()) {
    on<LoadData>(_onLoadData);
    on<RetryLoadData>(_onRetryLoadData);
  }

  /// Загрузка данных
  Future<void> _onLoadData(
    LoadData event,
    Emitter<DataLoadingState> emit,
  ) async {
    emit(const DataLoadingLoading());

    // Имитация загрузки данных
    await Future.delayed(const Duration(seconds: 2));

    // Имитация случайной ошибки (30% вероятность)
    final random = Random();
    if (random.nextDouble() < 0.3) {
      emit(
        const DataLoadingError(
          'Ошибка загрузки данных. Проверьте подключение к интернету.',
        ),
      );
      return;
    }

    // Генерация тестовых данных
    final data = List.generate(
      random.nextInt(10) + 5, // От 5 до 14 элементов
      (index) => 'Элемент данных ${index + 1}',
    );

    emit(DataLoadingSuccess(data));
  }

  /// Повторная загрузка данных
  Future<void> _onRetryLoadData(
    RetryLoadData event,
    Emitter<DataLoadingState> emit,
  ) async {
    add(const LoadData());
  }
}
