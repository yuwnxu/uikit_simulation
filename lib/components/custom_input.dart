import 'package:flutter/material.dart';
import 'package:uikit_1/colors.dart';
import 'package:uikit_1/logg.dart';
import 'package:uikit_1/typography.dart';
import 'package:vize/vize.dart';

// Состояния текстового поля
enum InputState { normal, error }

// Основное текстовое поле проекта
// Дата создания: 20-11-2026
// Автор создания: 1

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

class _CustomInputState extends State<CustomInput> with LoggingMixin<CustomInput> {
  @override
  Widget build(BuildContext context) {
    final bool hasError = InputState.error == widget.state; // Наличие ошибки

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: widget.controller,
          style: poppins_reg,
          decoration: InputDecoration.collapsed(hintText: widget.hint, hintStyle: poppins_reg),
          onTap: () {
            logInfo('Нажатие', 'Произошло нажатие на текстовое поле');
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
