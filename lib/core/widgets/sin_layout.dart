import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class CircularParentData extends ContainerBoxParentData<RenderBox> {}

class RenderCircularBox extends RenderBox
    with
        ContainerRenderObjectMixin<RenderBox, CircularParentData>,
        RenderBoxContainerDefaultsMixin<RenderBox, CircularParentData> {
  RenderCircularBox({required double radius, required double startAngle})
    : _radius = radius,
      _startAngle = startAngle;

  double _radius;
  double _startAngle;

  double get radius => _radius;
  double get startAngle => _startAngle;

  set startAngle(double value) {
    if (_startAngle == value) return;
    _startAngle = value;
    markNeedsLayout(); 
  }

  set radius(double value) {
    if (_radius == value) return;
    _radius = value;
    markNeedsLayout();
  }

  @override
  void setupParentData(RenderBox child) {
    if (child.parentData is! CircularParentData) {
      child.parentData = CircularParentData();
    }
  }

  @override
  void performLayout() {
    size = constraints.biggest;

    final double centerX = size.width / 2;
    final double centerY = size.height / 2;

    final int childCount = this.childCount;

    if (childCount == 0) return;

    final double angleStep = (2 * pi) / childCount;

    var child = firstChild;
    int i = 0;
    while (child != null) {
      final double angle = _startAngle + (i * angleStep); 

      final double childCenterX = centerX + cos(angle) * _radius;
      final double childCenterY = centerY + sin(angle) * _radius;

      child.layout(constraints.loosen(), parentUsesSize: true);

      final double dx = childCenterX - child.size.width / 2;
      final double dy = childCenterY - child.size.height / 2;

      final childParentData = child.parentData as CircularParentData;
      childParentData.offset = Offset(dx, dy);

      child = childParentData.nextSibling;
      i++;
    }
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    final paint = Paint()
      ..color = Colors.blue
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;

    final Offset center = offset + Offset(size.width / 2, size.height / 2);

    context.canvas.drawCircle(center, _radius, paint);

    defaultPaint(context, offset);
  }

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) {
    return defaultHitTestChildren(result, position: position);
  }
}

class CircularLayoutWidget extends MultiChildRenderObjectWidget {
  final double radius;
  final double startAngle;

  const CircularLayoutWidget({
    this.startAngle = 0.0,
    super.key,
    required super.children,
    this.radius = 100,
  });

  @override
  RenderObject createRenderObject(BuildContext context) {
    return RenderCircularBox(radius: radius, startAngle: startAngle);
  }

  @override
  void updateRenderObject(
    BuildContext context,
    covariant RenderCircularBox renderObject,
  ) {
    renderObject.radius = radius;
    renderObject.startAngle = startAngle;
  }
}
