import 'package:design_system/design_system.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> pumpWith(
  WidgetTester tester,
  Size size,
  void Function(BuildContext) read, {
  double textScale = 1,
  bool clamp = false,
}) {
  Widget inner = Builder(
    builder: (context) {
      read(context);
      return const SizedBox();
    },
  );
  if (clamp) inner = ClampedTextScale(child: inner);
  return tester.pumpWidget(
    MediaQuery(
      data: MediaQueryData(
        size: size,
        textScaler: TextScaler.linear(textScale),
      ),
      child: Directionality(textDirection: TextDirection.ltr, child: inner),
    ),
  );
}

void main() {
  testWidgets('reference device scales by 1', (tester) async {
    late ScreenMetrics m;
    await pumpWith(tester, const Size(390, 844), (c) => m = c.metrics);
    expect(m.w(100), 100);
    expect(m.h(100), 100);
    expect(m.sp(16), 16);
    expect(m.widthPercent(50), 195);
    expect(m.isPortrait, isTrue);
  });

  testWidgets('factors follow the device and are clamped', (tester) async {
    late ScreenMetrics small;
    late ScreenMetrics huge;
    await pumpWith(tester, const Size(360, 760), (c) => small = c.metrics);
    await pumpWith(tester, const Size(1920, 1080), (c) => huge = c.metrics);
    expect(small.w(100), closeTo(100 * 360 / 390, 1e-9));
    expect(small.h(100), closeTo(100 * 760 / 844, 1e-9));
    expect(huge.w(100), 130); // clamped to maxFactor 1.3
    expect(huge.sp(10), 13);
  });

  testWidgets('font basis and custom scale are parameters', (tester) async {
    late double byWidth;
    late double byHeight;
    await pumpWith(tester, const Size(780, 844), (c) {
      byWidth = c
          .metricsWith(const ScreenScale(fontBasis: FontScaleBasis.width))
          .sp(10);
      byHeight = c
          .metricsWith(const ScreenScale(fontBasis: FontScaleBasis.height))
          .sp(10);
    });
    expect(byWidth, 13); // 780/390 = 2, clamped to 1.3
    expect(byHeight, 10);
  });

  testWidgets('text scale is held between 80% and 120%', (tester) async {
    late double high;
    late double low;
    await pumpWith(
      tester,
      const Size(390, 844),
      (c) => high = MediaQuery.textScalerOf(c).scale(10),
      textScale: 2,
      clamp: true,
    );
    await pumpWith(
      tester,
      const Size(390, 844),
      (c) => low = MediaQuery.textScalerOf(c).scale(10),
      textScale: 0.5,
      clamp: true,
    );
    expect(high, closeTo(12, 1e-9));
    expect(low, closeTo(8, 1e-9));
  });
}
