import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:merlino_tracker/main.dart';

void main() {
  testWidgets('MerlinoTrackerApp mostra i controlli principali', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MerlinoTrackerApp());
    await tester.pumpAndSettle();

    expect(find.text('Merlino'), findsOneWidget);
    expect(find.text('Trova ora'), findsOneWidget);
    expect(find.text('Modalità live'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Fai suonare il collare'),
      100,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pump();
    expect(find.text('Fai suonare il collare'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Geofence casa'),
      100,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pump();

    expect(find.text('Geofence casa'), findsOneWidget);
    expect(find.text('Raggio 250 metri'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Dentro zona sicura'),
      100,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pump();
    expect(find.text('Dentro zona sicura'), findsOneWidget);
  });
}
