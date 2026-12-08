import 'package:flutter/material.dart';
import 'package:uikit_1/colors.dart';
import 'package:uikit_1/logg.dart';
import 'package:uikit_1/typography.dart';
import 'package:vize/vize.dart';

// Основная кнопка проекта
// Дата создания: 20-11-2026
// Автор создания: 1

class CustomButton extends StatefulWidget {
  final double width; // Ширина
  final VoidCallback? onTap; // Действие при нажатии
  final String text; // Текст кнопки

  const CustomButton({super.key, required this.width, this.onTap, required this.text});

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> with LoggingMixin<CustomButton> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        logInfo('Нажатие', 'Произошло нажатие на кнопку');
        widget.onTap?.call();
      },
      child: Container(
        width: widget.width,
        padding: ps(v: 18.fh),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(100.r), gradient: main_gradient),
        child: Center(child: Text(widget.text, style: poppins_bold)),
      ),
    );
  }
}
