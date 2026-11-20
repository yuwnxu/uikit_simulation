import 'package:flutter/material.dart';
import 'package:uikit_1/color.dart';
import 'package:uikit_1/logg.dart';
import 'package:uikit_1/typography.dart';
import 'package:vize/vize.dart';

// Основое текстовое поле проекта
// Дата создания: 20-11-2026
// Автор создания: 1

// Состояние поля
enum InputState { normal, error }

class CustomInput extends StatefulWidget {
  final InputState state; // Состояние поля
  final TextEditingController? controller; // Контроллер
  final String hint; // Текст-подсказка
  final double width; // Ширина
  final String? errorText; // Текст ошибки

  const CustomInput({super.key, this.controller, required this.hint, required this.width, required this.state, this.errorText});

  @override
  State<CustomInput> createState() => _CustomInputState();
}

class _CustomInputState extends State<CustomInput> {
  @override
  void initState() {
    super.initState();
    Logging().info('CustomInput', 'Создание', 'Текстовое поле создано');
  }

  @override
  void dispose() {
    Logging().info('CustomInput', 'Уничтожение', 'Текстовое поле уничтожено');
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool hasError = InputState.error == widget.state;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: widget.controller,
          style: poppins_reg,
          decoration: InputDecoration.collapsed(hintText: widget.hint, hintStyle: poppins_reg),
          onTap: () {
            Logging().info('CustomInput', 'Нажатие', 'Произошло нажатие на текстовое поле');
          },
        ),
        SizedBox(height: 8.fh),
        Container(
          width: widget.width,
          height: 1.fh,
          decoration: BoxDecoration(gradient: hasError ? null : main_gradient, color: hasError ? error : null),
        ),
        if (hasError) SizedBox(height: 5.fh),
        if (hasError) Text(widget.errorText ?? '', style: poppins_reg.copyWith(color: error)),
      ],
    );
  }
}
