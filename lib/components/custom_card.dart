import 'package:flutter/material.dart';
import 'package:uikit_1/color.dart';
import 'package:uikit_1/logg.dart';
import 'package:uikit_1/typography.dart';
import 'package:vize/vize.dart';
import 'package:flutter_svg/flutter_svg.dart';

// Универсальный компонент карточки
// Дата создания: 20-11-2026
// Автор создания: 1

class CustomCard extends StatefulWidget {
  final String label; // Заголовок
  final String text; // Основной текст
  final String icon; // Путь к иконке
  final String image; // Путь к картике
  final VoidCallback? onTap; // Действие при нажатии

  const CustomCard({super.key, required this.label, required this.text, required this.icon, required this.image, this.onTap});

  @override
  State<CustomCard> createState() => _CustomCardState();
}

class _CustomCardState extends State<CustomCard> {
  @override
  void initState() {
    super.initState();
    Logging().info('CustomLogout', 'Создание', 'Карточка создана');
  }

  @override
  void dispose() {
    Logging().info('CustomLogout', 'Уничтожение', 'Карточка уничтожена');
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: po(l: 24.fw, t: 30.fh, b: 20.fh, r: 33.fw),
      decoration: BoxDecoration(gradient: main_gradient, borderRadius: BorderRadius.circular(10.r)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(widget.label, style: caption2_2.copyWith(color: Colors.white, letterSpacing: -0.3, height: 0)),
              SizedBox(height: 14.fh),
              Text(
                widget.text,
                style: caption1_1.copyWith(color: Colors.white, letterSpacing: -0.3, height: 0, fontSize: 10.fh),
              ),
              SizedBox(height: 42.fh),
              GestureDetector(
                onTap: () {
                  Logging().info('CustomLogout', 'Нажатие', 'Произошло нажатие на иконку');
                  widget.onTap?.call();
                },
                child: SvgPicture.asset(widget.icon, width: 14.fw, height: 9.fh),
              ),
            ],
          ),
          Image.asset(widget.image),
        ],
      ),
    );
  }
}
