import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(home: AnimationLab()));

class AnimationLab extends StatefulWidget {
  const AnimationLab({super.key});

  @override
  State<AnimationLab> createState() => _AnimationLabState();
}

// 1. SingleTickerProviderStateMixin — це "квиток", який дозволяє
// контролеру синхронізуватися з частотою оновлення екрана (60 кадрів/сек)
class _AnimationLabState extends State<AnimationLab> with SingleTickerProviderStateMixin {
  
  // Оголошуємо наш "Двигун"
  late AnimationController _controller;
  
  // Оголошуємо зміни (анімації), які будуть обчислені
  late Animation<double> _sizeAnimation;
  late Animation<Color?> _colorAnimation;

  @override
  void initState() {
    super.initState();

    // КРОК 1: Налаштовуємо Двигун (Controller)
    _controller = AnimationController(
      vsync: this, 
      duration: const Duration(seconds: 2), // Анімація триває 2 секунди
    );

    // КРОК 2 і 3: Додаємо Криву (Curve) і Діапазон (Tween)
    
    // Спочатку "викривлюємо" час. Робимо ефект "пружини" (Bounce)
    final curvedAnimation = CurvedAnimation(
      parent: _controller, 
      curve: Curves.bounceOut, // Спробуйте змінити на Curves.easeIn
    );

    // Налаштовуємо зміну розміру від 100 до 300 пікселів
    _sizeAnimation = Tween<double>(begin: 100.0, end: 300.0)
        .animate(curvedAnimation); // Передаємо сюди вже "викривлений" час

    // Налаштовуємо зміну кольору від Червоного до Зеленого
    _colorAnimation = ColorTween(begin: Colors.red, end: Colors.green)
        .animate(curvedAnimation);
  }

  @override
  void dispose() {
    _controller.dispose(); // Завжди зупиняйте двигун, коли виходите!
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        // AnimatedBuilder слухає контролер і перемальовує лише цей шматок екрана
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return GestureDetector(
              onTap: () {
                // Логіка запуску:
                if (_controller.status == AnimationStatus.completed) {
                  _controller.reverse(); // Якщо в кінці — їдемо назад
                } else {
                  _controller.forward(); // Інакше — їдемо вперед
                }
              },
              child: Container(
                // Використовуємо значення з наших Tween-ів
                width: _sizeAnimation.value,
                height: _sizeAnimation.value,
                decoration: BoxDecoration(
                  color: _colorAnimation.value,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: _colorAnimation.value!.withOpacity(0.5),
                      blurRadius: 20,
                      spreadRadius: 5,
                    )
                  ]
                ),
                child: const Center(
                  child: Text(
                    "ТИЦЬ!", 
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}