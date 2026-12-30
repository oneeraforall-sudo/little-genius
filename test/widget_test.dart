import 'package:flutter_test/flutter_test.dart';
import 'package:little_genius/main.dart';

void main() {
  testWidgets('Little Genius welcome screen renders', (tester) async {
    await tester.pumpWidget(const LittleGeniusApp());

    expect(find.text('Little Genius'), findsOneWidget);
    expect(find.text('Start Exploring'), findsOneWidget);
  });

  testWidgets('Role entry screen offers all app roles', (tester) async {
    await tester.pumpWidget(const LittleGeniusApp());
    await tester.tap(find.text('Start Exploring'));
    await tester.pumpAndSettle();

    expect(find.text('Child'), findsOneWidget);
    expect(find.text('Parent'), findsOneWidget);
    expect(find.text('Admin'), findsOneWidget);
  });
}
