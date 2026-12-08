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

class _CustomSheetState extends State<CustomSheet> with LoggingMixin<CustomSheet> {
  // Создание пункта списка с выделением выбранного значения
  // Входные параметры: название пункта
  // Выходные данные: виджет пункта списка
  Widget _item(String item) {
    return GestureDetector(
      onTap: () {
        logInfo('Нажатие', 'Выбран пункт: $item');
        widget.onTap(item);
      },
      child: Text(item, style: poppins_reg.copyWith(color: item == widget.current ? pink : black)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.vertical(top: Radius.circular(10.r)),
        color: Colors.white,
      ),
      child: ListView.builder(shrinkWrap: true, itemCount: widget.items.length, padding: pa(10), itemBuilder: (context, index) => _item(widget.items[index])),
    );
  }
}
