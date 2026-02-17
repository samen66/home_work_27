import 'package:flutter/material.dart';
import '../widgets/example_card.dart';
import '../../../counter_cubit/presentation/pages/counter_page.dart';
import '../../../login_bloc/presentation/pages/login_page.dart';
import '../../../data_loading/presentation/pages/data_loading_page.dart';
import 'notes_page.dart';

/// Страница с примерами и навигацией
///
/// Содержит ссылки на все примеры и практические задания
class ExamplesPage extends StatelessWidget {
  const ExamplesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Day 27: BLoC и Cubit'),
        actions: [
          IconButton(
            icon: const Icon(Icons.book),
            tooltip: 'Конспект',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const NotesPage()),
              );
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          const Text(
            'Примеры для изучения',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 24),
          ExampleCard(
            title: 'Cubit: Счётчик с историей',
            description:
                'Простой пример использования Cubit для управления счётчиком. '
                'Демонстрирует историю действий (последние 10) и очистку состояния.',
            icon: Icons.add_circle_outline,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CounterPage()),
              );
            },
          ),
          const SizedBox(height: 16),
          ExampleCard(
            title: 'Bloc: Форма логина',
            description:
                'Пример использования Bloc с событиями. '
                'Демонстрирует валидацию email/пароль и состояния loading/success/error.',
            icon: Icons.login,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const LoginPage()),
              );
            },
          ),
          const SizedBox(height: 16),
          ExampleCard(
            title: 'Практика: Загрузка данных',
            description:
                'Практическое задание: экран загрузки данных с 3 состояниями '
                '(loading/success/error) и кнопкой "Повторить".',
            icon: Icons.cloud_download,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const DataLoadingPage()),
              );
            },
          ),
          const SizedBox(height: 32),
          const Text(
            'Ключевые концепции',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          _ConceptCard(
            title: 'Зачем нужен BLoC',
            concepts: [
              'События → Состояния: предсказуемый поток данных',
              'Разделение бизнес-логики и UI',
              'Тестируемость и отладка',
            ],
          ),
          const SizedBox(height: 16),
          _ConceptCard(
            title: 'Cubit vs Bloc',
            concepts: [
              'Cubit: простой вход, методы вместо событий',
              'Bloc: сложная логика, события для обработки',
              'Выбор зависит от сложности задачи',
            ],
          ),
          const SizedBox(height: 16),
          _ConceptCard(
            title: 'BlocProvider, BlocBuilder, BlocListener',
            concepts: [
              'BlocProvider: предоставляет Bloc/Cubit',
              'BlocBuilder: перестраивает UI при изменении состояния',
              'BlocListener: обрабатывает side effects (навигация, сообщения)',
            ],
          ),
          const SizedBox(height: 16),
          _ConceptCard(
            title: 'Паттерн состояний',
            concepts: [
              'Loading: процесс выполнения',
              'Success: успешное завершение',
              'Error: обработка ошибок',
            ],
          ),
        ],
      ),
    );
  }
}

class _ConceptCard extends StatelessWidget {
  final String title;
  final List<String> concepts;

  const _ConceptCard({required this.title, required this.concepts});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(
                context,
              ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            ...concepts.map(
              (concept) => Padding(
                padding: const EdgeInsets.only(bottom: 4.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('• '),
                    Expanded(child: Text(concept)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
