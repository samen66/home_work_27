import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/data_loading_bloc.dart';
import '../bloc/data_loading_event.dart';
import '../widgets/data_loading_content.dart';
import '../widgets/retry_button.dart';

/// Страница загрузки данных
///
/// Практическое задание: экран с 3 состояниями (loading/success/error)
/// и кнопкой "Повторить"
class DataLoadingPage extends StatelessWidget {
  const DataLoadingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => DataLoadingBloc()..add(const LoadData()),
      child: Scaffold(
        appBar: AppBar(title: const Text('Загрузка данных')),
        body: const Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            children: [
              // Контент с данными
              Expanded(child: DataLoadingContent()),
              SizedBox(height: 16),
              // Кнопка повтора
              RetryButton(),
            ],
          ),
        ),
      ),
    );
  }
}
