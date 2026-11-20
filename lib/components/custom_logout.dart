import 'package:flutter/material.dart';
import 'package:uikit_1/color.dart';
import 'package:uikit_1/logg.dart';
import 'package:uikit_1/typography.dart';
import 'package:vize/vize.dart';

// Универсальная кнопка выхода
// Дата создания: 20-11-2026
// Автор создания: 1

class CustomLogout extends StatefulWidget {
  final String text; // Текст рядом с иконкой
  final VoidCallback? onTap; // Действие при нажатии

  const CustomLogout({super.key, required this.text, this.onTap});

  @override
  State<CustomLogout> createState() => _CustomLogoutState();
}

class _CustomLogoutState extends State<CustomLogout> {
  @override
  void initState() {
    super.initState();
    Logging().info('CustomLogout', 'Создание', 'Кнопка выхода создана');
  }

  @override
  void dispose() {
    Logging().info('CustomLogout', 'Уничтожение', 'Кнопка выхода уничтожена');
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Logging().info('CustomLogout', 'Нажатие', 'Произошло нажатие на кнопку выхода');
        widget.onTap?.call();
      },
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 18.fw,
            height: 18.fw,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(2.r),
              border: Border.all(color: pink, width: 1),
            ),
            child: Transform.translate(
              offset: Offset(2.fw, 0),
              child: Icon(Icons.arrow_back, color: pink, size: 15),
            ),
          ),
          SizedBox(width: 18.fw),
          Text(widget.text, style: poppins_reg.copyWith(letterSpacing: -0.3, fontSize: 16.fh)),
        ],
      ),
    );
  }
}
