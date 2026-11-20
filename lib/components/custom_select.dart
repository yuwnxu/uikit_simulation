import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:uikit_1/color.dart';
import 'package:uikit_1/components/custom_sheet.dart';
import 'package:uikit_1/logg.dart';
import 'package:uikit_1/typography.dart';
import 'package:vize/vize.dart';

// Универсальный компонент выпадающего списка
// Дата создания: 20-11-2026
// Автор создания: 1

class CustomSelect extends StatefulWidget {
  final List<String> items; // Список пунктов
  final String current; // Выбранный пункт
  final ValueChanged<String> onTap; // Действие при нажатии
  final String label; // Текст для заголовка

  const CustomSelect({super.key, required this.items, required this.current, required this.onTap, required this.label});

  @override
  State<CustomSelect> createState() => _CustomSelectState();
}

class _CustomSelectState extends State<CustomSelect> {
  @override
  void initState() {
    super.initState();
    Logging().info('CustomSelect', 'Создание', 'Выпадающий список создан');
  }

  @override
  void dispose() {
    Logging().info('CustomSelect', 'Уничтожение', 'Выпадающий список уничтожен');
    super.dispose();
  }

  void _openSheet() {
    showMaterialModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => CustomSheet(items: widget.items, current: widget.current, onTap: widget.onTap),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Logging().info('CustomSelect', 'Нажатие', 'Произошло нажатие на выпадающий список');
        _openSheet();
      },
      child: SizedBox(
        height: 50.fh,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.label,
              style: poppins_reg.copyWith(fontSize: 8.fh, letterSpacing: 0, color: pink),
            ),
            SizedBox(height: 10.fh),
            Row(
              children: [
                Text(widget.current, style: poppins_reg),
                SizedBox(width: 16.fw),
                SvgPicture.asset('assets/Dropdown.svg'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
