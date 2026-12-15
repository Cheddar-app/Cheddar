import 'package:flutter_test/flutter_test.dart';
import 'package:kuchie/src/features/app_icon/presentation/app_icon_settings_tile.dart';
import 'package:kuchie/src/l10n/generated/app_localizations.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('app icon settings shows Coming Soon', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: AppIconSettingsTile()),
      ),
    );

    await tester.tap(find.text('App icon'));
    await tester.pumpAndSettle();

    expect(find.text('Coming Soon!'), findsOneWidget);
    expect(find.text('Kiri'), findsNothing);
    expect(find.text('Frame Peek'), findsNothing);
    expect(find.text('Paper Seal'), findsNothing);
    expect(find.text('Set up in Shortcuts'), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
