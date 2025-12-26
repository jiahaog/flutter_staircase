import 'dart:ui' as ui;

/// Level 4: Dart UI
///
/// This is the "bare metal" of Flutter. We communicate directly with
/// the Flutter Engine using the dart:ui library. No widgets, no
/// elements, no render objects.
void main() {
  // We register a callback that the engine calls when it's time to
  // draw a frame.
  ui.PlatformDispatcher.instance.onDrawFrame = () {
    if (ui.PlatformDispatcher.instance.views.isEmpty) return;

    final view = ui.PlatformDispatcher.instance.views.first;
    final width = view.physicalSize.width / view.devicePixelRatio;
    final height = view.physicalSize.height / view.devicePixelRatio;

    final builder = ui.SceneBuilder();

    // 1. Create a paragraph of text
    final paragraphBuilder =
        ui.ParagraphBuilder(
            ui.ParagraphStyle(
              textAlign: ui.TextAlign.center,
              textDirection: ui.TextDirection.ltr,
            ),
          )
          ..pushStyle(
            ui.TextStyle(color: const ui.Color(0xFFFFFFFF), fontSize: 32),
          )
          ..addText('hello world');

    final paragraph = paragraphBuilder.build();
    paragraph.layout(ui.ParagraphConstraints(width: width));

    // 2. Record the painting commands
    final recorder = ui.PictureRecorder();
    final canvas = ui.Canvas(recorder);

    // Paint a background
    canvas.drawRect(
      ui.Rect.fromLTWH(0, 0, width, height),
      ui.Paint()..color = const ui.Color(0xFF000000),
    );

    // Centering the paragraph
    final y = (height - paragraph.height) / 2;
    canvas.drawParagraph(paragraph, ui.Offset(0, y));

    // 3. Add the recorded picture to the scene
    builder.addPicture(ui.Offset.zero, recorder.endRecording());

    // 4. Build the scene and render it
    view.render(builder.build());
  };

  // Tell the engine we want a frame
  ui.PlatformDispatcher.instance.scheduleFrame();
}
