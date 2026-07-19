// Basic smoke test for the Picture Helper app.

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:picture_helper/app/app.dart';

void main() {
  testWidgets('Home screen renders the app title and tools', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: PictureHelperApp(),
      ),
    );
    await tester.pumpAndSettle();

    // App title in the AppBar.
    expect(find.text('Picture Helper'), findsOneWidget);

    // A couple of the tool cards from the home grid.
    expect(find.text('Compress'), findsOneWidget);
    expect(find.text('PDF Tools'), findsOneWidget);
  });
}
