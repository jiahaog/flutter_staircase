import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_staircase/0_widgets.dart' as widgets;

void main() {
  testWidgets('Hello world smoke test', (WidgetTester tester) async {
    widgets.main();
    await tester.pump();

    expect(find.text('hello world'), findsOneWidget);
  });
}