import 'package:flutter/material.dart';
import 'package:expandable_page_view/expandable_page_view.dart';
import 'package:uikit_1/colors.dart';
import 'package:uikit_1/components/custom_button.dart';
import 'package:uikit_1/logg.dart';
import 'package:uikit_1/typography.dart';
import 'package:vize/vize.dart';

// Универсальный компонент пагинации
// Дата создания: 20-11-2026
// Автор создания: 1

class CustomPagination extends StatefulWidget {
  final List<Widget> pages; // Список страниц
  final VoidCallback? onFinish; // Действие при завершении

  const CustomPagination({super.key, required this.pages, this.onFinish});

  @override
  State<CustomPagination> createState() => _CustomPaginationState();
}

class _CustomPaginationState extends State<CustomPagination> with Log<CustomPagination> {
  final PageController controller = PageController();
  int current = 0; // Текущий индекс страницы

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  // Создание индикатора страницы
  Widget _dot(int index) {
    return Container(
      width: 10.fw,
      height: 10.fh,
      decoration: BoxDecoration(shape: BoxShape.circle, color: index == current ? pink : pink.withOpacity(0.35)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ExpandablePageView(
          controller: controller,
          children: widget.pages,
          onPageChanged: (index) {
            logInfo('Смена страницы', 'Открыта страница $index');
            setState(() {
              current = index;
            });
          },
        ),
        Center(
          child: current == 2
              ? CustomButton(width: 210.fw, text: 'Lets combat!', onTap: widget.onFinish)
              : GestureDetector(
                  onTap: () {
                    logInfo('Нажатие', 'Произошло нажатие на Skip');
                    controller.jumpToPage(2);
                  },
                  child: Text('Skip', style: poppins_bold.copyWith(color: pink)),
                ),
        ),
        SizedBox(height: 10.fh),
        SizedBox(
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
      ],
    );
  }
}
