import 'dart:async';

import 'package:flutter/material.dart';
import 'package:uikit_1/colors.dart';
import 'package:uikit_1/logg.dart';
import 'package:uikit_1/typography.dart';
import 'package:vize/vize.dart';

// Универсальный таймер
// Дата создания: 20-11-2026
// Автор создания: 1

class CustomTimer extends StatefulWidget {
  final double width; // Ширина
  final VoidCallback? onTap; // Действие при нажатии
  final bool isRunning; // Флаг: включен ли таймер

  const CustomTimer({super.key, required this.width, this.onTap, required this.isRunning});

  @override
  State<CustomTimer> createState() => _CustomTimerState();
}

class _CustomTimerState extends State<CustomTimer> with LoggingMixin<CustomTimer> {
  Timer? _timer; // Объект таймера
  int seconds = 0; // Количество прошедших секунд

  @override
  void initState() {
    super.initState();
    if (widget.isRunning) _start();
  }

  @override
  void didUpdateWidget(covariant CustomTimer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isRunning && !oldWidget.isRunning) _start();
    if (!widget.isRunning && oldWidget.isRunning) _stop();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  // Запуск таймера с обновлением времени каждую секунду
  void _start() {
    logInfo('Запуск', 'Таймер запустился');
    _timer = Timer.periodic(Duration(seconds: 1), (_) {
      setState(() {
        seconds++;
      });
    });
  }

  // Остановка таймера и сброс счетчика секунд
  void _stop() {
    logInfo('Остановка', 'Таймер остановился');
    _timer?.cancel();
    seconds = 0;
  }

  // Преобразование секунд в минуты и секунды
  // Выходные данные: строка в формате мм:сс
  String time() {
    var minute = (seconds ~/ 60).toString().padLeft(2, '0');
    var second = (seconds % 60).toString().padLeft(2, '0');
    return ('$minute:$second');
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: widget.width,
          padding: po(t: 7.fh, b: 15.82.fh),
          decoration: BoxDecoration(gradient: main_gradient, borderRadius: BorderRadius.circular(10.r)),
          child: Column(
            children: [
              Text(
                'Timer',
                style: poppins_reg.copyWith(fontSize: 12.fh, letterSpacing: 0.3, color: Colors.white),
              ),
              SizedBox(height: 14.fh),
              Text(time(), style: poppins_bold.copyWith(fontSize: 30.fh, letterSpacing: 0.3)),
            ],
          ),
        ),
      ],
    );
  }
}
