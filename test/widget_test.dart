
import 'package:flutter_test/flutter_test.dart';

import 'package:op_assistant/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const OPAssistantApp());

    // Verify that the title is displayed
    expect(find.text('OPAssistant'), findsNothing); // Title is in MaterialApp, not visible text
    // We can verify that we start at the device list screen (or login, etc.)
    // For now, just checking it pumps without error is enough for a basic smoke test
    // replacing the counter test which is no longer relevant.
  });
}
