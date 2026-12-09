import 'package:flutter/material.dart';
import 'package:uikit_1/colors.dart';
import 'package:uikit_1/logg.dart';
import 'package:uikit_1/typography.dart';
import 'package:vize/vize.dart';

// Универсальный компонент всплывающего окна
// Дата создания: 20-11-2026
// Автор создания: 1

class CustomSheet extends StatefulWidget {
  final List<String> items; // Список пунктов
  final String current; // Выбранный пункт
  final ValueChanged<String> onTap; // Действие при выборе пункта

  const CustomSheet({super.key, required this.items, required this.current, required this.onTap});

  @override
  State<CustomSheet> createState() => _CustomSheetState();
}

class _CustomSheetState extends State<CustomSheet> with Log<CustomSheet> {
  // Создание пункта списка
  Widget _item(String item) {
    return ListTile(
      title: Text(item, style: poppins_reg.copyWith(color: item == widget.current ? pink : black)),
      onTap: () {
        logInfo('Нажатие', 'Выбран пункт: $item');
        widget.onTap(item);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
      ),
      child: ListView.builder(shrinkWrap: true, itemCount: widget.items.length, itemBuilder: (context, index) => _item(widget.items[index])),
    );
  }
}
