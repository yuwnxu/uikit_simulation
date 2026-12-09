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
  final bool isRunning; // Состояние таймера

  const CustomTimer({super.key, required this.width, required this.isRunning});

  @override
  State<CustomTimer> createState() => _CustomTimerState();
}

class _CustomTimerState extends State<CustomTimer> with Log<CustomTimer> {
  Timer? timer; // Объект таймера
  int seconds = 0; // Количество секунд

  @override
  void initState() {
    super.initState();
    if (widget.isRunning) updateTimer();
  }

  @override
  void didUpdateWidget(CustomTimer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isRunning != oldWidget.isRunning) updateTimer();
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  // Запуск или остановка таймера
  void updateTimer() {
    if (widget.isRunning) {
      logInfo('Запуск', 'Таймер запустился');
      timer = Timer.periodic(Duration(seconds: 1), (_) {
        setState(() {
          seconds++;
        });
      });
    } else {
      logInfo('Остановка', 'Таймер остановился');
      timer?.cancel();
      seconds = 0;
    }
  }

  // Преобразование секунд в минуты и секунды
  String time() {
    var minute = (seconds ~/ 60).toString().padLeft(2, '0');
    var second = (seconds % 60).toString().padLeft(2, '0');
    return '$minute:$second';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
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
    );
  }
}
