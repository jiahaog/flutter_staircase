# Flutter Staircase

An educational project designed to "descend" through the layers of the Flutter framework, from high-level widgets down to the bare-metal `dart:ui` library.

Inspired from [The Mahogany Staircase - Flutter's Layered Design](https://www.youtube.com/watch?v=dkyY9WCGMi0).

## The Staircase Levels

Each file in this project demonstrates how to render "Hello World" at a different level of abstraction.

1.  **Level 0: Widgets (`lib/0_widgets.dart`)**
    *   The standard declarative way of building UIs.
    *   Uses `runApp` and the `Widget` tree.

2.  **Level 1: Elements (`lib/1_element.dart`)**
    *   The "glue" between Widgets and RenderObjects.
    *   Manages the lifecycle and tree reconciliation.

3.  **Level 2: RenderObjects (`lib/2_render_object.dart`)**
    *   The workhorse layer.
    *   Manual handling of constraints, layout, and painting.

4.  **Level 3: Layers (`lib/3_layer.dart`)**
    *   The compositor layer.
    *   Organizes painting commands for the GPU.

5.  **Level 4: Dart UI (`lib/4_dart_ui.dart`)**
    *   The bare metal.
    *   Direct communication with the Flutter Engine.

## Usage

To run a specific level, use the `flutter run` command on the file:

```bash
flutter run lib/0_widgets.dart
flutter run lib/1_element.dart
flutter run lib/2_render_object.dart
flutter run lib/3_layer.dart
flutter run lib/4_dart_ui.dart
```