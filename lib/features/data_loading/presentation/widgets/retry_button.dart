import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/data_loading_bloc.dart';
import '../bloc/data_loading_state.dart';
import '../bloc/data_loading_event.dart';

/// Виджет кнопки повтора загрузки
///
/// Использует BlocSelector для оптимизации - перестраивается только
/// при изменении состояния
class RetryButton extends StatelessWidget {
  const RetryButton({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocSelector<DataLoadingBloc, DataLoadingState, bool>(
      selector: (state) => state is DataLoadingLoading,
      builder: (context, isLoading) {
        return SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: isLoading
                ? null
                : () {
                    context.read<DataLoadingBloc>().add(const RetryLoadData());
                  },
            icon: const Icon(Icons.refresh),
            label: const Text('Повторить'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
          ),
        );
      },
    );
  }
}
