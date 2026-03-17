import 'package:eng_dictionary_ai/core/widgets/circle_reveal_clipper.dart';
import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(home: RevealPage()));

class RevealPage extends StatefulWidget {
  @override
  _RevealPageState createState() => _RevealPageState();
}

class _RevealPageState extends State<RevealPage> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  Offset _tapPosition = Offset.zero;
  bool _isFinished = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000), // Тривалість анімації
    );

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        setState(() => _isFinished = true);
      }
    });
  }

  void _handleTap(TapUpDetails details) {
    if (_isFinished) {
      _controller.reverse();
      setState(() => _isFinished = false);
    } else {
      setState(() => _tapPosition = details.localPosition);
      _controller.forward();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        onTapUp: _handleTap,
        child: Stack(
          children: [
            // ПЕРША СТОРІНКА (Нижня)
            _buildPage(
              title: "Подорож до Кенії",
              subtitle: "Натисніть будь-де, щоб розкрити деталі",
              color: Colors.grey,
              textColor: Colors.black,
              image: "https://picsum.photos/800/600?random=1",
            ),

            // ДРУГА СТОРІНКА (Верхня, яка вирізається)
            AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return ClipPath(
                  clipper: CircularRevealClipper(
                    fraction: _controller.value,
                    center: _tapPosition,
                  ),
                  child: child,
                );
              },
              child: _buildPage(
                title: "Пустельна дорога",
                subtitle: "Короткий фільм про дику природу",
                color: Color(0xFF1A1A1A),
                textColor: Colors.white,
                image: "https://picsum.photos/800/600?random=2",
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Віджет для створення вмісту сторінки
  Widget _buildPage({required String title, required String subtitle, required Color color, required Color textColor, required String image}) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      color: color,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Image.network(
              image,
              width: 250,
              height: 350,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 250,
                  height: 350,
                  color: Colors.grey[300],
                  child: Icon(Icons.error, color: Colors.grey[600]),
                );
              },
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Container(
                  width: 250,
                  height: 350,
                  color: Colors.grey[200],
                  child: Center(
                    child: CircularProgressIndicator(
                      value: loadingProgress.expectedTotalBytes != null
                          ? loadingProgress.cumulativeBytesLoaded / loadingProgress.expectedTotalBytes!
                          : null,
                    ),
                  ),
                );
              },
            ),
          ),
          SizedBox(height: 40),
          Text(title, style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: textColor, letterSpacing: 2)),
          SizedBox(height: 10),
          Text(subtitle, style: TextStyle(fontSize: 16, color: textColor.withOpacity(0.6))),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}