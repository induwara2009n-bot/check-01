import 'package:flutter_test/flutter_test.dart';
import 'package:astra_al/app.dart';

void main() {
  testWidgets('ASTRA A/L dashboard renders', (tester) async {
    await tester.pumpWidget(const AstraApp());
    expect(find.text('ASTRA A/L'), findsOneWidget);
    expect(find.text('Your core subjects'), findsOneWidget);
    expect(find.text('Combined Mathematics'), findsOneWidget);
    expect(find.text('Chemistry'), findsOneWidget);
    expect(find.text('Physics'), findsOneWidget);
  });
}
