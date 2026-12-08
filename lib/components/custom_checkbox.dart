import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:uikit_1/colors.dart';
import 'package:uikit_1/logg.dart';
import 'package:vize/vize.dart';

// Универсальный чекбокс
// Дата создания: 20-11-2026
// Автор создания: 1

class CustomCheckbox extends StatefulWidget {
  final bool isChecked; // Начальное состояние чекбокса
  final ValueChanged<bool>? onChanged; // Действие при изменении состояния

  const CustomCheckbox({super.key, required this.isChecked, this.onChanged});

  @override
  State<CustomCheckbox> createState() => _CustomCheckboxState();
}

class _CustomCheckboxState extends State<CustomCheckbox> with LoggingMixin<CustomCheckbox> {
  late bool _isChecked; // Текущее состояние чекбокса

  @override
  void initState() {
    super.initState();
    _isChecked = widget.isChecked;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        logInfo('Нажатие', 'Произошло нажатие на чекбокс');
        setState(() {
          _isChecked = !_isChecked;
        });
      },
      child: Container(
        width: 14.fw,
        height: 14.fh,
        padding: ps(h: 3.fw),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(2.r),
          border: Border.all(color: pink, width: 1),
        ),
        child: _isChecked ? SvgPicture.asset('assets/Checkmark.svg', width: 5.fw, height: 7.fh) : null,
      ),
    );
  }
}
