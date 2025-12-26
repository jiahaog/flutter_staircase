import 'package:flutter/widgets.dart';

/// Level 2: RenderObjects
///
/// RenderObjects are the workhorses. They handle constraints, layout,
/// and painting. They are persistent across frames.
void main() {
  runApp(const HelloWorldRenderObjectWidget());
}

class HelloWorldRenderObjectWidget extends LeafRenderObjectWidget {
  const HelloWorldRenderObjectWidget({super.key});

  @override
  RenderObject createRenderObject(BuildContext context) => RenderHelloWorld();
}

class RenderHelloWorld extends RenderBox {
  @override
  void performLayout() {
    size = constraints.biggest;
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    // We are now manually painting onto the canvas
    final painter = TextPainter(
      text: const TextSpan(
        text: 'hello world',
        style: TextStyle(color: Color(0xFFFFFFFF), fontSize: 32),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    final center =
        size.center(offset) - Offset(painter.width / 2, painter.height / 2);

    // Draw a background
    context.canvas.drawRect(
      offset & size,
      Paint()..color = const Color(0xFF000000),
    );

    // Paint the text
    painter.paint(context.canvas, center);
  }
}
