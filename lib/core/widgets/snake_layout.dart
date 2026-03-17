import 'dart:math';
import 'package:flutter/rendering.dart';
import 'package:flutter/material.dart';

/// PUBLIC API: використовується у Flutter widget tree
class SnakeRenderWidget extends MultiChildRenderObjectWidget {
  final double height;
  final int count;
  final double spacing;     // відстань між центрами по X
  final double amplitude;   // амплітуда в px
  final double wavelength;  // довжина одного повного циклу (px)
  final double leftPadding; // зсув зліва
  final Color lineColor;
  final double strokeWidth;
  final bool vertical;      // напрямок: true => вертикальна змійка

  const SnakeRenderWidget({
    super.key,
    required super.children, // children.length == count бажано
    this.height = 200,
    this.count = 20,
    this.spacing = 80,
    this.amplitude = 60,
    this.wavelength = 300,
    this.leftPadding = 20,
    this.lineColor = Colors.blue,
    this.strokeWidth = 3.0,
    this.vertical = false,
  });

  @override
  RenderObject createRenderObject(BuildContext context) {
    return RenderSnakeBox(
      height: height,
      count: count,
      spacing: spacing,
      amplitude: amplitude,
      wavelength: wavelength,
      leftPadding: leftPadding,
      lineColor: lineColor,
      strokeWidth: strokeWidth,
      vertical: vertical,
    );
  }

  @override
  void updateRenderObject(BuildContext context, covariant RenderSnakeBox renderObject) {
    renderObject
      ..height = height
      ..count = count
      ..spacing = spacing
      ..amplitude = amplitude
      ..wavelength = wavelength
      ..leftPadding = leftPadding
      ..lineColor = lineColor
      ..strokeWidth = strokeWidth
      ..vertical = vertical;
  }
}

/// ParentData використовуємо стандартний BoxParentData (має offset)
class SnakeParentData extends ContainerBoxParentData<RenderBox> {}

/// RenderBox, який містить багато дітей та малює синус
class RenderSnakeBox extends RenderBox
    with
        ContainerRenderObjectMixin<RenderBox, SnakeParentData>,
        RenderBoxContainerDefaultsMixin<RenderBox, SnakeParentData> {
  RenderSnakeBox({
    required double height,
    required int count,
    required double spacing,
    required double amplitude,
    required double wavelength,
    required double leftPadding,
    required Color lineColor,
    required double strokeWidth,
    required bool vertical,
  })  : _height = height,
        _count = count,
        _spacing = spacing,
        _amplitude = amplitude,
        _wavelength = wavelength,
        _leftPadding = leftPadding,
        _lineColor = lineColor,
        _strokeWidth = strokeWidth,
        _vertical = vertical;

  // Параметри з геттерами/сеттерами (щоб викликати markNeedsLayout/paint)
  double _height;
  int _count;
  double _spacing;
  double _amplitude;
  double _wavelength;
  double _leftPadding;
  Color _lineColor;
  double _strokeWidth;
  bool _vertical;

  double get height => _height;
  set height(double v) { if (_height != v) { _height = v; markNeedsLayout(); } }

  int get count => _count;
  set count(int v) { if (_count != v) { _count = v; markNeedsLayout(); } }

  double get spacing => _spacing;
  set spacing(double v) { if (_spacing != v) { _spacing = v; markNeedsLayout(); } }

  double get amplitude => _amplitude;
  set amplitude(double v) { if (_amplitude != v) { _amplitude = v; markNeedsLayout(); } }

  double get wavelength => _wavelength;
  set wavelength(double v) { if (_wavelength != v) { _wavelength = v; markNeedsLayout(); } }

  double get leftPadding => _leftPadding;
  set leftPadding(double v) { if (_leftPadding != v) { _leftPadding = v; markNeedsLayout(); } }

  Color get lineColor => _lineColor;
  set lineColor(Color v) { if (_lineColor != v) { _lineColor = v; markNeedsPaint(); } }

  double get strokeWidth => _strokeWidth;
  set strokeWidth(double v) { if (_strokeWidth != v) { _strokeWidth = v; markNeedsPaint(); } }

  bool get vertical => _vertical;
  set vertical(bool v) { if (_vertical != v) { _vertical = v; markNeedsLayout(); } }

  // total width, яку ми хочемо зайняти (щоб ScrollView знав розмір)
  double get totalWidth => leftPadding + ((_count - 1) * spacing) + leftPadding;
  double get totalHeight => leftPadding + ((_count - 1) * spacing) + leftPadding;

  // --- Layout ---
  @override
  void performLayout() {
    // Ми дозволяємо дочірнім віджетам обирати їхній комфортний розмір,
    // але обмежуємо по висоті.
    // Наш RenderBox має фіксовану висоту (height) незалежно від constraints,
    // але ми повинні врахувати обмеження батька.
    // Constrain our size based on orientation
    if (vertical) {
      size = constraints.constrain(Size(height, totalHeight));
    } else {
      size = constraints.constrain(Size(totalWidth, height));
    }

    // Layout кожного child. Ми передаємо їм BoxConstraints.loose для можливості wrap/size.
    var child = firstChild;
    int i = 0;
    while (child != null) {
      final childParentData = child.parentData as SnakeParentData;
      if (vertical) {
        child.layout(BoxConstraints.loose(Size(height, spacing)), parentUsesSize: true);
        final centerY = leftPadding + i * spacing;
        final angle = (centerY / wavelength) * 2 * pi;
        final sinVal = sin(angle);
        final centerX = (height / 2) - sinVal * amplitude;
        final dx = centerX - child.size.width / 2;
        final dy = centerY - child.size.height / 2;
        childParentData.offset = Offset(dx, dy);
      } else {
        child.layout(BoxConstraints.loose(Size(spacing, height)), parentUsesSize: true);
        final centerX = leftPadding + i * spacing;
        final angle = (centerX / wavelength) * 2 * pi;
        final sinVal = sin(angle);
        final centerY = (height / 2) - sinVal * amplitude;
        final dx = centerX - child.size.width / 2;
        final dy = centerY - child.size.height / 2;
        childParentData.offset = Offset(dx, dy);
      }

      child = childParentData.nextSibling;
      i++;
    }
    // Якщо children менше ніж count — решта не вираховується. Ми використовуємо список children як є.
  }

  @override
  void setupParentData(RenderBox child) {
    if (child.parentData is! SnakeParentData) {
      child.parentData = SnakeParentData();
    }
  }

  // --- Paint: спочатку фон (синусоїда), потім children ---
  @override
  void paint(PaintingContext context, Offset offset) {
    final canvas = context.canvas;
    final paint = Paint()
      ..color = lineColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    final path = Path();
    if (vertical) {
      final midX = offset.dx + size.width / 2;
      for (double y = 0; y <= size.height; y += 1) {
        final angle = ((y + 0) / wavelength) * 2 * pi;
        final x = midX - sin(angle) * amplitude;
        if (y == 0) path.moveTo(x, offset.dy + y);
        else path.lineTo(x, offset.dy + y);
      }
      canvas.drawPath(path, paint);
    } else {
      final midY = offset.dy + size.height / 2;
      for (double x = 0; x <= size.width; x += 1) {
        final angle = ((x + 0) / wavelength) * 2 * pi;
        final y = midY - sin(angle) * amplitude;
        if (x == 0) path.moveTo(offset.dx + x, y);
        else path.lineTo(offset.dx + x, y);
      }
      canvas.drawPath(path, paint);
    }

    // Після фону — малюємо children стандартним способом
    defaultPaint(context, offset);
  }

  // --- Hit testing ---
  @override
  bool hitTestSelf(Offset position) => false; // ми делегуємо дітям

  @override
  bool hitTestChildren(BoxHitTestResult result, { required Offset position }) {
    // використовуємо дефолтну перевірку - але треба перевести позицію у координати дітей
    var child = lastChild; // перевірка зверху вниз (top-most)
    while (child != null) {
      final parentData = child.parentData as SnakeParentData;
      final childOffset = parentData.offset;
      final relative = position - childOffset;
      if (child.hitTest(result, position: relative)) {
        return true;
      }
      child = parentData.previousSibling;
    }
    return false;
  }

  // --- intrinsic sizes (необов'язково, але корисно) ---
  @override
  double computeMinIntrinsicWidth(double heightConstraint) => totalWidth;
  @override
  double computeMaxIntrinsicWidth(double heightConstraint) => totalWidth;
  @override
  double computeMinIntrinsicHeight(double width) => _height;
  @override
  double computeMaxIntrinsicHeight(double width) => _height;

  // --- semantics & accessibility (базове) ---
  @override
  void assembleSemanticsNode(SemanticsNode root, SemanticsConfiguration configuration, Iterable<SemanticsNode> children) {
    // використовуємо стандартну реалізацію (можна налаштувати)
    super.assembleSemanticsNode(root, configuration, children);
  }
}