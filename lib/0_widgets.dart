import 'package:flutter/widgets.dart';

void main() {
  runApp(const HelloWorld());
}

class HelloWorld extends StatelessWidget {
  const HelloWorld({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Text(
        'hello world',
        textDirection: TextDirection.ltr,
      ),
    );
  }
}