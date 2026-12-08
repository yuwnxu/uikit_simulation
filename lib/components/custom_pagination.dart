import 'package:flutter/material.dart';
import 'package:uikit_1/colors.dart';
import 'package:uikit_1/components/custom_button.dart';
import 'package:uikit_1/logg.dart';
import 'package:uikit_1/typography.dart';
import 'package:vize/vize.dart';

// Универсальный компонент индексации страниц
// Дата создания: 20-11-2026
// Автор создания: 1

class CustomPagination extends StatefulWidget {
  final ValueChanged<int> onChanged; // Действие при смене страницы
  final VoidCallback? onFinish; // Действие при нажатии на кнопку
  final int current; // Текущий индекс

  const CustomPagination({super.key, required this.onChanged, this.onFinish, required this.current});

  @override
  State<CustomPagination> createState() => _CustomPaginationState();
}

class _CustomPaginationState extends State<CustomPagination> with LoggingMixin<CustomPagination> {
  // Переключение страницы в зависимости от направления свайпа
  // Входные параметры: данные жеста
  // Действие: изменение индекса страницы
  void _onSwipe(DragEndDetails details) {
    final double speed = details.primaryVelocity ?? 0;

    if (speed < 0 && widget.current < 2) {
      logInfo('Свайп', 'Переход на следующую страницу');
      widget.onChanged(widget.current + 1);
    } else if (speed > 0 && widget.current > 0) {
      logInfo('Свайп', 'Переход на предыдущую страницу');
      widget.onChanged(widget.current - 1);
    }
  }

  // Создание индикатора страницы
  // Входные параметры: индекс страницы
  // Выходные данные: индикатор с учетом активности страницы
  Widget _dot(int current) {
    return Container(
      width: 10.fw,
      height: 10.fh,
      decoration: BoxDecoration(shape: BoxShape.circle, color: current == widget.current ? pink : pink.withOpacity(0.35)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Center(
          child: widget.current == 2
              ? CustomButton(width: 210.fw, text: 'Lets combat!', onTap: widget.onFinish)
              : GestureDetector(
                  onTap: () {
                    logInfo('Нажатие', 'Произошло нажатие на Skip');
                    widget.onChanged.call(2);
                  },
                  child: Text('Skip', style: poppins_bold.copyWith(color: pink)),
                ),
        ),
        SizedBox(height: 10.fh),
        GestureDetector(
          onHorizontalDragEnd: _onSwipe,
          behavior: HitTestBehavior.opaque,
          child: SizedBox(
            height: 50.fh,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _dot(0),
                SizedBox(width: 10.fw),
                _dot(1),
                SizedBox(width: 10.fw),
                _dot(2),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
