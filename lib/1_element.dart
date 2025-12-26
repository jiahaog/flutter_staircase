import 'package:flutter/widgets.dart';

/// Level 1: Elements
///
/// Elements are the "glue" between the declarative Widgets and the
/// imperative RenderObjects. They manage the lifecycle of the tree.
void main() {
  runApp(const HelloWorldElementWidget());
}

class HelloWorldElementWidget extends Widget {
  const HelloWorldElementWidget({super.key});

  @override
  Element createElement() => HelloWorldElement(this);
}

class HelloWorldElement extends ComponentElement {
  HelloWorldElement(super.widget);

  @override
  Widget build() {
    // Elements call the build method to expand the tree
    return const Center(
      child: Text('hello world', textDirection: TextDirection.ltr),
    );
  }
}
