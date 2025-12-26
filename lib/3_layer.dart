import 'package:flutter/widgets.dart';
import 'package:flutter/rendering.dart';
import 'dart:ui' as ui;

/// Level 3: Layers
///
/// The compositor layer. Instead of drawing directly, we organize
/// painting commands into Layers. These layers are then sent to the
/// GPU to be composited.
void main() {
  runApp(const HelloWorldLayerWidget());
}

class HelloWorldLayerWidget extends LeafRenderObjectWidget {
  const HelloWorldLayerWidget({super.key});

  @override
  RenderObject createRenderObject(BuildContext context) =>
      RenderHelloWorldLayer();
}

class RenderHelloWorldLayer extends RenderBox {
  @override
  void performLayout() {
    size = constraints.biggest;
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    // In Level 2, we painted to context.canvas.
    // In Level 3, we manually create a PictureLayer and add it to the
    // context. This is what Rendering actually does under the hood.

    final recorder = ui.PictureRecorder();
    final canvas = ui.Canvas(recorder);

    final painter = TextPainter(
      text: const TextSpan(
        text: 'hello world',
        style: TextStyle(color: Color(0xFFFFFFFF), fontSize: 32),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    final center =
        size.center(offset) - Offset(painter.width / 2, painter.height / 2);

    // Draw background and text into our own recorder
    canvas.drawRect(offset & size, Paint()..color = const Color(0xFF000000));
    painter.paint(canvas, center);

    // Create a layer and add it to the tree
    // PictureLayer now requires canvasBounds in recent Flutter versions.
    final pictureLayer = PictureLayer(offset & size);
    pictureLayer.picture = recorder.endRecording();

    // We "composite" by adding this layer to the current painting context
    context.addLayer(pictureLayer);
  }
}
