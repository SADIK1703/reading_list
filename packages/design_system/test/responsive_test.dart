import 'package:design_system/design_system.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> pumpAtWidth(WidgetTester tester, double width, Widget child) {
  tester.view
    ..devicePixelRatio = 1
    ..physicalSize = Size(width, 800);
  addTearDown(tester.view.reset);
  return tester.pumpWidget(
    Directionality(textDirection: TextDirection.ltr, child: child),
  );
}

void main() {
  test('size classes start at their minimum width', () {
    expect(ScreenSize.fromWidth(0), ScreenSize.compact);
    expect(ScreenSize.fromWidth(599.9), ScreenSize.compact);
    expect(ScreenSize.fromWidth(600), ScreenSize.medium);
    expect(ScreenSize.fromWidth(839.9), ScreenSize.medium);
    expect(ScreenSize.fromWidth(840), ScreenSize.expanded);
    expect(ScreenSize.fromWidth(1200), ScreenSize.large);
    expect(ScreenSize.fromWidth(4000), ScreenSize.large);
  });

  test('ordering helpers', () {
    expect(ScreenSize.expanded.isAtLeast(ScreenSize.medium), isTrue);
    expect(ScreenSize.compact.isAtLeast(ScreenSize.medium), isFalse);
    expect(ScreenSize.medium.isAtMost(ScreenSize.medium), isTrue);
  });

  test('ResponsiveValue falls back to the next smaller size', () {
    const v = ResponsiveValue<int>(compact: 1, expanded: 3);
    expect(v.resolve(ScreenSize.compact), 1);
    expect(v.resolve(ScreenSize.medium), 1);
    expect(v.resolve(ScreenSize.expanded), 3);
    expect(v.resolve(ScreenSize.large), 3);
  });

  testWidgets('context reads the viewport width', (tester) async {
    late ScreenSize seen;
    await pumpAtWidth(
      tester,
      700,
      Builder(
        builder: (context) {
          seen = context.screenSize;
          return const SizedBox();
        },
      ),
    );
    expect(seen, ScreenSize.medium);
  });

  testWidgets('large text counts as a narrower screen', (tester) async {
    late ScreenSize seen;
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = const Size(900, 800);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MediaQuery(
        data: const MediaQueryData(
          size: Size(900, 800),
          textScaler: TextScaler.linear(2),
        ),
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: Builder(
            builder: (context) {
              seen = context.screenSize;
              return const SizedBox();
            },
          ),
        ),
      ),
    );
    expect(seen, ScreenSize.compact);
  });

  testWidgets('ResponsiveLayout shows the child for the size', (tester) async {
    const layout = ResponsiveLayout(compact: Text('c'), expanded: Text('e'));
    await pumpAtWidth(tester, 400, layout);
    expect(find.text('c'), findsOneWidget);
    await pumpAtWidth(tester, 1000, layout);
    expect(find.text('e'), findsOneWidget);
  });

  testWidgets('fluid is min at the low end, max at the high end', (
    tester,
  ) async {
    late double low;
    late double high;
    Widget probe(void Function(double) sink) => Builder(
      builder: (context) {
        sink(fluidSize(context, 10, 30));
        return const SizedBox();
      },
    );
    await pumpAtWidth(tester, 300, probe((v) => low = v));
    await pumpAtWidth(tester, 2000, probe((v) => high = v));
    expect(low, 10);
    expect(high, 30);
  });
}
