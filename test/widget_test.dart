import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:dev_journel/app.dart';
import 'package:dev_journel/core/services/app_bootstrap.dart';

void main() {
  testWidgets('DEV Journal app boots', (WidgetTester tester) async {
    await AppBootstrap.initialize();
    await tester.pumpWidget(const ProviderScope(child: DevJournalApp()));
    await tester.pump();

    expect(find.text('DEV Journal'), findsAtLeastNWidgets(1));
  });
}
