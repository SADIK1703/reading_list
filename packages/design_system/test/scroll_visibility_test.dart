import 'package:design_system/design_system.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

Widget page(ScrollVisibilityController c, {Widget? bar}) => Directionality(
  textDirection: TextDirection.ltr,
  child: MediaQuery(
    data: const MediaQueryData(size: Size(400, 600)),
    child: Stack(
      children: [
        NotificationListener<ScrollNotification>(
          onNotification: c.handle,
          child: ListView(children: const [SizedBox(height: 5000)]),
        ),
        ?bar,
      ],
    ),
  ),
);

void main() {
  testWidgets('whileScrolling hides on movement and shows after being still', (
    tester,
  ) async {
    final c = ScrollVisibilityController();
    addTearDown(c.dispose);
    await tester.pumpWidget(page(c));
    expect(c.value, isTrue);
    await tester.drag(find.byType(ListView), const Offset(0, -200));
    await tester.pump();
    expect(c.value, isFalse);
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    expect(c.value, isTrue);
  });

  testWidgets('onScrollDown hides going down and shows going up', (
    tester,
  ) async {
    final c = ScrollVisibilityController(mode: ScrollHide.onScrollDown);
    addTearDown(c.dispose);
    await tester.pumpWidget(page(c));
    await tester.drag(find.byType(ListView), const Offset(0, -300));
    await tester.pump();
    expect(c.value, isFalse);
    await tester.drag(find.byType(ListView), const Offset(0, 100));
    await tester.pump();
    expect(c.value, isTrue);
  });

  testWidgets('tiny movements below the threshold are ignored', (tester) async {
    final c = ScrollVisibilityController(threshold: 50);
    addTearDown(c.dispose);
    await tester.pumpWidget(page(c));
    await tester.drag(find.byType(ListView), const Offset(0, -30));
    await tester.pump();
    expect(c.value, isTrue);
  });

  testWidgets('HideOnScroll slides away and blocks taps while hidden', (
    tester,
  ) async {
    final c = ScrollVisibilityController();
    addTearDown(c.dispose);
    var taps = 0;
    await tester.pumpWidget(
      page(
        c,
        bar: Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          child: HideOnScroll(
            controller: c,
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => taps++,
              child: const SizedBox(key: Key('bar'), height: 50),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.byKey(const Key('bar')));
    expect(taps, 1);
    c.handle(
      ScrollUpdateNotification(
        metrics: FixedScrollMetrics(
          minScrollExtent: 0,
          maxScrollExtent: 5000,
          pixels: 100,
          viewportDimension: 600,
          axisDirection: AxisDirection.down,
          devicePixelRatio: 1,
        ),
        context: tester.element(find.byType(ListView)),
        scrollDelta: 40,
      ),
    );
    await tester.pump(); // builds the hidden state, the slide starts here
    // Past the slide (220 ms) but before the page counts as still (350 ms).
    await tester.pump(const Duration(milliseconds: 250));
    expect(c.value, isFalse);
    expect(tester.getTopLeft(find.byKey(const Key('bar'))).dy, 600);
    await tester.tapAt(const Offset(200, 580));
    expect(taps, 1);
    await tester.pump(const Duration(seconds: 1));
  });
}
