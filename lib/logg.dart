import 'package:flutter/widgets.dart';
import 'package:logger/logger.dart';

// Логирование событий различного уровня
// Дата создания: 08-12-2026
// Автор создания: 1

mixin Log<T extends StatefulWidget> on State<T> {
  var log = Logger();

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
    log.i(_format(event, details));
  }

  // Лог уровня debug
  // Параметры: событие, детали
  // Действие: лог в консоль
  void logDebug(String event, String details) {
    log.d(_format(event, details));
  }

  // Лог уровня error
  // Параметры: событие, детали, ошибка
  // Действие: лог в консоль
  void logError(String event, String details, Object error) {
    log.e(_format(event, details), error: error);
  }
}