import 'package:flutter/cupertino.dart';

class WondrousPanel extends StatelessWidget {
  const WondrousPanel({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.height,
    this.width,
    this.radius = 22,
    this.backgroundColor,
  });

  final Widget child;
  final EdgeInsets padding;
  final double? height;
  final double? width;
  final double radius;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width,
      padding: padding,
      decoration: BoxDecoration(
        color: backgroundColor ?? const Color(0xFF151A24),
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(
          color: const Color(0x22FFFFFF),
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x55000000),
            blurRadius: 18,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: child,
    );
  }
}
