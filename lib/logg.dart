import 'package:flutter/widgets.dart';
import 'package:logger/logger.dart';

// Логирование событий компонентов
// Дата создания: 08-12-2026
// Автор создания: 1

mixin LoggingMixin<T extends StatefulWidget> on State<T> {
  static final _logger = Logger();

  // Форматирование сообщения
  // Параметры: событие, детали
  // Результат: формат сообщения
  String _format(String event, String details) {
    return '[$T]: $event — $details';
  }

  @override
  void initState() {
    super.initState();
    logInfo('Создание', 'Компонент создан');
  }

  @override
  void dispose() {
    logInfo('Уничтожение', 'Компонент уничтожен');
    super.dispose();
  }

  // Лог уровня info
  // Параметры: событие, детали
  // Действие: лог в консоль
  void logInfo(String event, String details) {
    _logger.i(_format(event, details));
  }

  // Лог уровня debug
  // Параметры: событие, детали
  // Действие: лог в консоль
  void logDebug(String event, String details) {
    _logger.d(_format(event, details));
  }

  // Лог уровня error
  // Параметры: событие, детали, ошибка
  // Действие: лог в консоль
  void logError(String event, String details, Object error) {
    _logger.e(_format(event, details), error: error);
  }
}
