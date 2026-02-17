import 'package:flutter/material.dart';

/// Страница с конспектом по дню 27
///
/// Содержит ключевые определения, чек-листы и вопросы для самопроверки
class NotesPage extends StatelessWidget {
  const NotesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Конспект: Day 27')),
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          _Section(
            title: 'Зачем нужен BLoC: события → состояния, предсказуемость',
            content: '''
BLoC (Business Logic Component) — это паттерн управления состоянием, который обеспечивает предсказуемый поток данных в приложении. Основная идея: события (Events) преобразуются в состояния (States) через бизнес-логику.

Ключевые преимущества:
• Предсказуемость: каждое состояние является результатом конкретных событий
• Разделение ответственности: бизнес-логика отделена от UI
• Тестируемость: легко тестировать логику без UI
• Отладка: можно отследить все события и состояния

Типичные ошибки:
• Смешивание бизнес-логики с UI компонентами
• Создание слишком больших Bloc'ов, которые управляют всем приложением
• Игнорирование обработки ошибок в состояниях
            ''',
            checklist: [
              'Нужна сложная обработка событий с разными типами',
              'Требуется отслеживание истории изменений',
              'Необходима предсказуемость и тестируемость',
            ],
          ),
          _Section(
            title: 'Cubit как более простой вход в BLoC',
            content: '''
Cubit — это упрощённая версия Bloc, которая использует методы вместо событий. Это делает его идеальным для простых случаев управления состоянием.

Основные отличия от Bloc:
• Нет событий: вызываются методы напрямую
• Проще в использовании: меньше boilerplate кода
• Меньше абстракций: проще понять новичкам

Когда использовать:
• Простые операции (счётчик, переключатели)
• Не нужна сложная обработка событий
• Быстрый прототип или MVP

Типичные ошибки:
• Использование Cubit для сложной логики, где нужны события
• Прямое изменение состояния без emit()
• Отсутствие обработки ошибок
            ''',
            checklist: [
              'Простые операции без сложной логики',
              'Быстрый прототип или MVP',
              'Не нужна обработка множества типов событий',
            ],
          ),
          _Section(
            title: 'BlocProvider, BlocBuilder, BlocListener',
            content: '''
BlocProvider — предоставляет Bloc/Cubit в дереве виджетов. Используется для dependency injection.

BlocBuilder — перестраивает виджет при изменении состояния. Можно использовать buildWhen для оптимизации.

BlocListener — обрабатывает side effects (навигация, показ сообщений) без перестройки UI. Используется для одноразовых действий.

BlocSelector — оптимизированная версия BlocBuilder, которая перестраивается только при изменении выбранной части состояния.

Типичные ошибки:
• Использование BlocBuilder для side effects вместо BlocListener
• Отсутствие buildWhen, что приводит к лишним перестройкам
• Создание BlocProvider на каждом уровне вместо правильной иерархии
            ''',
            checklist: [
              'BlocProvider: для предоставления Bloc/Cubit',
              'BlocBuilder: для перестройки UI при изменении состояния',
              'BlocListener: для side effects (навигация, сообщения)',
            ],
          ),
          _Section(
            title: 'Паттерн состояний: loading / success / error',
            content: '''
Стандартный паттерн для асинхронных операций включает три основных состояния:
• Loading: процесс выполнения операции
• Success: успешное завершение с данными
• Error: ошибка с сообщением

Это обеспечивает:
• Понятную обратную связь пользователю
• Единообразный подход к обработке асинхронных операций
• Легкую обработку всех сценариев

Типичные ошибки:
• Отсутствие состояния loading, что приводит к плохому UX
• Неинформативные сообщения об ошибках
• Игнорирование edge cases (пустые данные, таймауты)
            ''',
            checklist: [
              'Асинхронные операции (загрузка данных, отправка форм)',
              'Нужна обратная связь пользователю',
              'Требуется обработка ошибок',
            ],
          ),
          const SizedBox(height: 32),
          _QuestionsSection(),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final String content;
  final List<String> checklist;

  const _Section({
    required this.title,
    required this.content,
    required this.checklist,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Text(content.trim(), style: Theme.of(context).textTheme.bodyMedium),
            const SizedBox(height: 16),
            Text(
              'Когда использовать:',
              style: Theme.of(
                context,
              ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            ...checklist.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 4.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.check_circle_outline, size: 20),
                    const SizedBox(width: 8),
                    Expanded(child: Text(item)),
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

class _QuestionsSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Card(
      color: Theme.of(context).colorScheme.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Вопросы для самопроверки',
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _Question(
              question: 'В чём основное отличие Bloc от Cubit?',
              answer:
                  'Bloc использует события (Events) для обработки действий, а Cubit использует методы напрямую. Bloc подходит для сложной логики, Cubit — для простых операций.',
            ),
            const SizedBox(height: 16),
            _Question(
              question: 'Когда использовать BlocListener вместо BlocBuilder?',
              answer:
                  'BlocListener используется для side effects (навигация, показ сообщений), которые выполняются один раз при изменении состояния. BlocBuilder используется для перестройки UI.',
            ),
          ],
        ),
      ),
    );
  }
}

class _Question extends StatelessWidget {
  final String question;
  final String answer;

  const _Question({required this.question, required this.answer});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.help_outline, size: 20),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                question,
                style: Theme.of(
                  context,
                ).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.only(left: 28.0),
          child: Text(answer, style: Theme.of(context).textTheme.bodySmall),
        ),
      ],
    );
  }
}
