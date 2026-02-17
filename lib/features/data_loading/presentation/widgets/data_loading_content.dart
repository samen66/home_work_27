import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/data_loading_bloc.dart';
import '../bloc/data_loading_state.dart';

/// Виджет контента с данными
///
/// Отображает разные состояния: loading, success, error
class DataLoadingContent extends StatelessWidget {
  const DataLoadingContent({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<DataLoadingBloc, DataLoadingState>(
      builder: (context, state) {
        return state.when(
          initial: () => const _EmptyState(),
          loading: () => const _LoadingState(),
          success: (data) => _SuccessState(data: data),
          error: (message) => _ErrorState(message: message),
        );
      },
    );
  }
}

/// Начальное состояние
class _EmptyState extends StatelessWidget {
  const _EmptyState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.cloud_download_outlined,
            size: 64,
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
          const SizedBox(height: 16),
          Text(
            'Нажмите "Загрузить" для получения данных',
            style: Theme.of(context).textTheme.bodyLarge,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

/// Состояние загрузки
class _LoadingState extends StatelessWidget {
  const _LoadingState();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircularProgressIndicator(),
          const SizedBox(height: 24),
          Text(
            'Загрузка данных...',
            style: Theme.of(context).textTheme.titleMedium,
          ),
        ],
      ),
    );
  }
}

/// Состояние успеха
class _SuccessState extends StatelessWidget {
  final List<String> data;

  const _SuccessState({required this.data});

  @override
  Widget build(BuildContext context) {
    if (data.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.inbox_outlined,
              size: 64,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
            const SizedBox(height: 16),
            Text(
              'Данные отсутствуют',
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Загружено элементов: ${data.length}',
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 16),
        Expanded(
          child: ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              return Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: CircleAvatar(child: Text('${index + 1}')),
                  title: Text(data[index]),
                  subtitle: Text('Индекс: $index'),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

/// Состояние ошибки
class _ErrorState extends StatelessWidget {
  final String message;

  const _ErrorState({required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            size: 64,
            color: Theme.of(context).colorScheme.error,
          ),
          const SizedBox(height: 16),
          Text(
            'Ошибка',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: Theme.of(context).colorScheme.error,
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32.0),
            child: Text(
              message,
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}

/// Расширение для удобной работы с состояниями
extension DataLoadingStateExtension on DataLoadingState {
  T when<T>({
    required T Function() initial,
    required T Function() loading,
    required T Function(List<String> data) success,
    required T Function(String message) error,
  }) {
    final state = this;
    if (state is DataLoadingInitial) {
      return initial();
    } else if (state is DataLoadingLoading) {
      return loading();
    } else if (state is DataLoadingSuccess) {
      return success(state.data);
    } else if (state is DataLoadingError) {
      return error(state.message);
    }
    throw Exception('Unknown state: $this');
  }
}
