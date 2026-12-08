import 'package:flutter/widgets.dart';
import 'package:logger/logger.dart';

// Логирование событий различного уровня
// Дата создания: 20-11-2026
// Автор создания: 1

class Logging {
  var log = Logger();

  // Форматирование событий в консоль
  // Входные параметры: тег, событие, детали
  // Выходные данные: формат сообщения
  String _format(String tag, String event, String details) {
    return '[$tag]: $event — $details';
  }

  // Лог уровня debug
  // Входные параметры: тег, событие, детали
  // Действие: лог в консоль
  void debug(String tag, String event, String details) {
    log.d(_format(tag, event, details));
  }

  // Лог уровня info
  // Входные параметры: тег, событие, детали
  // Действие: лог в консоль
  void info(String tag, String event, String details) {
    log.i(_format(tag, event, details));
  }

  // Лог уровня error
  // Входные параметры: тег, событие, детали, ошибка
  // Действие: лог в консоль
  void error(String tag, String event, String details, error) {
    log.e(_format(tag, event, details), error: error);
  }
}

// Автоматическое логирование жизненного цикла компонентов
// Дата создания: 08-12-2026
// Автор создания: 1
mixin LoggingMixin<T extends StatefulWidget> on State<T> {
  static final _logger = Logging();

  String get _tag => widget.runtimeType.toString();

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

  // INFO: событие и детали, результат отсутствует.
  void logInfo(String event, String details) {
    _logger.info(_tag, event, details);
  }

  // DEBUG: событие и детали, результат отсутствует.
  void logDebug(String event, String details) {
    _logger.debug(_tag, event, details);
  }

  // ERROR: событие, детали и ошибка, результат отсутствует.
  void logError(String event, String details, Object error) {
    _logger.error(_tag, event, details, error);
  }

  // INFO о нажатии: детали, результат отсутствует.
  void logTap([String details = 'Нажатие на компонент']) {
    logInfo('Нажатие', details);
  }
}
