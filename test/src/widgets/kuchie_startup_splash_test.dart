import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kuchie/src/widgets/kuchie_startup_splash.dart';

void main() {
  final destination = Semantics(
    label: 'Startup destination',
    textDirection: TextDirection.ltr,
    child: const SizedBox.expand(),
  );

  Future<void> show(
    WidgetTester tester, {
    required bool ready,
    bool reduceMotion = false,
  }) => tester.pumpWidget(
    MediaQuery(
      data: MediaQueryData(disableAnimations: reduceMotion),
      child: KuchieStartupSplash(
        ready: ready,
        child: ready ? destination : null,
      ),
    ),
  );

  String imageAsset(Image image) => (image.image as ExactAssetImage).assetName;

  testWidgets('shows Cheddar artwork while loading', (tester) async {
    final semantics = tester.ensureSemantics();
    await show(tester, ready: false, reduceMotion: true);
    expect(
      tester.widgetList<Image>(find.byType(Image)).map(imageAsset),
      ['assets/kuchie/splash/cheddar-launch.jpg'],
    );
    expect(find.bySemanticsLabel('Loading Cheddar'), findsOneWidget);
    semantics.dispose();
  });

  testWidgets('skips the splash when Reduce Motion is enabled and ready', (
    tester,
  ) async {
    await show(tester, ready: true, reduceMotion: true);
    expect(find.byType(Image), findsNothing);
    expect(find.bySemanticsLabel('Startup destination'), findsOneWidget);
  });

  testWidgets('does not show the splash when it mounts already ready', (
    tester,
  ) async {
    await show(tester, ready: true);
    expect(find.byType(Image), findsNothing);
    expect(find.byWidget(destination), findsOneWidget);
  });

  testWidgets('fades from Cheddar artwork to the app when ready', (
    tester,
  ) async {
    await show(tester, ready: false);
    expect(
      tester.widgetList<Image>(find.byType(Image)).map(imageAsset),
      contains('assets/kuchie/splash/cheddar-launch.jpg'),
    );

    await show(tester, ready: true);
    expect(find.byType(Image), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.byType(Image), findsNothing);
    expect(find.byWidget(destination), findsOneWidget);
  });
}
