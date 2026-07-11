import 'package:flutter_test/flutter_test.dart';
import 'package:merlino_tracker/main.dart';

void main() {
  testWidgets('MerlinoTrackerApp mostra i controlli principali', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MerlinoTrackerApp());
    await tester.pump();

    expect(find.text('Merlino'), findsOneWidget);
    expect(find.text('Trova ora'), findsOneWidget);
    expect(find.text('Modalità live'), findsOneWidget);
    expect(find.text('Geofence casa'), findsOneWidget);
    expect(find.text('Fai suonare il collare'), findsOneWidget);
  });
}
