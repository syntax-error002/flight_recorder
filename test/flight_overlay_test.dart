import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flight_blackbox/flight_blackbox.dart';

void main() {
  final recorder = FlightRecorder.instance;

  setUp(() {
    recorder.start(
      config: FlightConfig(
        enablePointerRecording: false,
        enableNavigationRecording: false,
        enableLifecycleRecording: false,
        enableHttpRecording: false,
        enableWebSocketRecording: false,
        enableCrashRecording: false,
        enableTextInputRecording: false,
        enablePlatformChannelRecording: false,
      ),
    );
  });

  tearDown(() => recorder.stop());

  Future<void> openOverlay(WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: FlightRecorderOverlay(
            child: const Text('Overlay child'),
          ),
        ),
      ),
    );
  }

  testWidgets('renders its child', (tester) async {
    await openOverlay(tester);
    expect(find.text('Overlay child'), findsOneWidget);
  });

  testWidgets('opens session panel with export actions', (tester) async {
    await openOverlay(tester);
    await tester.tap(find.byIcon(Icons.fiber_smart_record));
    await tester.pumpAndSettle();

    expect(find.text('Flight Recorder'), findsOneWidget);
    expect(find.text('Copy Dart Test'), findsOneWidget);
    expect(find.text('Export .flightlog'), findsOneWidget);
  });

  testWidgets('Clear Buffer empties recorder events', (tester) async {
    recorder.addBreadcrumb('overlay_test_event');
    expect(recorder.getRecentEvents(), isNotEmpty);

    await openOverlay(tester);
    await tester.tap(find.byIcon(Icons.fiber_smart_record));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Clear Buffer'));
    await tester.pumpAndSettle();

    expect(recorder.getRecentEvents(), isEmpty);
  });
}
