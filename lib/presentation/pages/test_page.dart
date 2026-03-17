import 'dart:math';

import 'package:eng_dictionary_ai/core/widgets/sin_layout.dart';
import 'package:eng_dictionary_ai/core/widgets/wondrous_panel.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
// Твій TestPage, але тепер він StatefulWidget
class TestPage extends StatefulWidget {
  const TestPage({super.key});

  @override
  State<TestPage> createState() => _TestPageState();
}

class _TestPageState extends State<TestPage> {
  // 1. Змінні для зберігання кутів
  
  // Поточний кут повороту віджета (який ми передаємо)
  double _currentAngle = 0.0;
  
  // Кут повороту віджета в МОМЕНТ початку жесту
  double _circleStartAngle = 0.0;
  
  // Кут пальця в МОМЕНТ початку жесту
  double _dragStartAngle = 0.0;
  
  // Задамо фіксований розмір нашої зони для обертання
  final double layoutSize = 300.0; // Має бути той самий, що у SizedBox

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: CupertinoColors.transparent,
      child: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const SizedBox(height: 12),
            
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onPanStart: (details) {
                final Offset center = Offset(layoutSize / 2, layoutSize / 2);
                
                final Offset tapPosition = details.localPosition;
                
                _dragStartAngle = atan2(
                  tapPosition.dy - center.dy,
                  tapPosition.dx - center.dx,
                );
                
                _circleStartAngle = _currentAngle;
              },
              onPanUpdate: (details) {
                final Offset center = Offset(layoutSize / 2, layoutSize / 2);
                final Offset dragPosition = details.localPosition;

                // Рахуємо НОВИЙ кут пальця
                final double currentDragAngle = atan2(
                  dragPosition.dy - center.dy,
                  dragPosition.dx - center.dx,
                );

                // Рахуємо різницю (на скільки палець повернувся)
                final double angleDelta = currentDragAngle - _dragStartAngle;

                // Оновлюємо стан, щоб перебудувати віджет
                setState(() {
                  // Новий кут = кут, з якого ми почали + різниця
                  _currentAngle = _circleStartAngle + angleDelta;
                });
              },
              
              // 5. Наш віджет, обернутий у SizedBox
              child: SizedBox(
                width: layoutSize,  // Даємо чіткий розмір, щоб уникнути помилок
                height: layoutSize, // Даємо чіткий розмір, щоб уникнути помилок
                child: CircularLayoutWidget(
                  radius: 100,
                  startAngle: _currentAngle, // 👈 ПЕРЕДАЄМО КУТ
                  children: [
                    WondrousPanel(
                      height: 100,
                      width: 100,
                      padding: EdgeInsets.zero,
                      radius: 24,
                      backgroundColor: const Color(0xFF111821),
                      child: const Center(
                        child: Text('A'),
                      ),
                    ),
                    // Додай ще, щоб побачити обертання
                    WondrousPanel(
                      height: 100,
                      width: 100,
                      padding: EdgeInsets.zero,
                      radius: 24,
                      backgroundColor: const Color(0xFF111821),
                      child: const Center(
                        child: Text('B'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
