import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:showcase_web/motion/appear.dart';
import 'package:showcase_web/motion/hover.dart';
import 'package:showcase_web/motion/motion.dart';
import 'package:showcase_web/theme/landing_theme.dart';

Widget host(Widget child, {bool reduceMotion = false}) => MaterialApp(
  theme: landingTheme(Brightness.light),
  home: MediaQuery(
    data: MediaQueryData(disableAnimations: reduceMotion),
    child: Scaffold(body: child),
  ),
);

double opacityOf(WidgetTester tester) =>
    tester.widget<Opacity>(find.byType(Opacity).first).opacity;

void main() {
  test('motion speeds are ordered and instant is zero', () {
    expect(Motion.instant.duration, Duration.zero);
    expect(Motion.fast.duration < Motion.normal.duration, isTrue);
    expect(Motion.normal.duration < Motion.slow.duration, isTrue);
  });

  testWidgets('HoverSurface animates progress to 1 over its speed', (
    tester,
  ) async {
    var t = -1.0;
    Widget build({required bool active}) => host(
      HoverSurface(
        active: active,
        builder: (context, value) {
          t = value;
          return const SizedBox(width: 40, height: 20);
        },
      ),
    );
    await tester.pumpWidget(build(active: false));
    expect(t, 0);
    await tester.pumpWidget(build(active: true));
    await tester.pump(Motion.normal.duration ~/ 2);
    expect(t, inExclusiveRange(0, 1));
    await tester.pump(Motion.normal.duration);
    expect(t, 1);
  });

  testWidgets('HoverSurface lift moves the content up', (tester) async {
    await tester.pumpWidget(
      host(
        HoverSurface(
          active: true,
          effect: HoverEffect.lift,
          liftBy: 4,
          speed: Motion.instant,
          builder: (context, t) => const SizedBox(width: 40, height: 20),
        ),
      ),
    );
    await tester.pump();
    final lifted = tester.widget<Transform>(
      find.descendant(
        of: find.byType(HoverSurface),
        matching: find.byType(Transform),
      ),
    );
    expect(lifted.transform.getTranslation().y, -4);
  });

  testWidgets('Appear fades in after its delay', (tester) async {
    await tester.pumpWidget(
      host(
        const Appear(
          entrance: Entrance.fade,
          trigger: Trigger.immediately,
          delay: Duration(milliseconds: 200),
          child: Text('hi'),
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 100));
    expect(opacityOf(tester), 0);
    await tester.pump(const Duration(seconds: 1));
    expect(opacityOf(tester), 1);
  });

  testWidgets('Appear shows at once when animations are disabled', (
    tester,
  ) async {
    await tester.pumpWidget(
      host(
        const Appear(trigger: Trigger.immediately, child: Text('hi')),
        reduceMotion: true,
      ),
    );
    expect(opacityOf(tester), 1);
  });
}
