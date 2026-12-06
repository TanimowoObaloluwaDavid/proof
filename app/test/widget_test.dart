import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:proof/main.dart';

void main() {
  testWidgets('Proof opens on the welcome screen', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: ProofApp()));
    await tester.pumpAndSettle();

    expect(find.text('PROOF'), findsOneWidget);
    expect(find.text('Open today\'s bake'), findsOneWidget);
  });
}
