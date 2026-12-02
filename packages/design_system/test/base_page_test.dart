import 'package:design_system/design_system.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

const device = EdgeInsets.only(top: 47, bottom: 34, left: 10, right: 10);
const page = EdgeInsets.symmetric(horizontal: 20, vertical: 16);

Widget app(Widget child, {EdgeInsets viewPadding = device, Size? size}) =>
    MediaQuery(
      data: MediaQueryData(
        size: size ?? const Size(390, 844),
        viewPadding: viewPadding,
        padding: viewPadding,
      ),
      child: Directionality(textDirection: TextDirection.ltr, child: child),
    );

void main() {
  group('resolve', () {
    test('default ignores half of the device inset and takes the larger', () {
      final r = BasePage.resolve(page: page, device: device);
      expect(r.top, 23.5); // max(16, 47 * 0.5)
      expect(r.bottom, 17); // max(16, 34 * 0.5)
      expect(r.left, 20); // max(20, 10): sides are not ignored
    });

    test('rules differ', () {
      expect(
        BasePage.resolve(page: page, device: device, rule: InsetRule.add).top,
        16 + 23.5,
      );
      expect(
        BasePage.resolve(page: page, device: device, rule: InsetRule.min).top,
        16,
      );
    });

    test('ignore factors', () {
      expect(
        BasePage.resolve(
          page: EdgeInsets.zero,
          device: device,
          ignore: SafeAreaIgnore.none,
        ).top,
        47,
      );
      expect(
        BasePage.resolve(
          page: EdgeInsets.zero,
          device: device,
          ignore: const SafeAreaIgnore(top: 1, bottom: 1),
        ).top,
        0,
      );
    });
  });

  testWidgets('pads the child and strips the device insets below', (
    tester,
  ) async {
    EdgeInsets? seen;
    tester.view
      ..devicePixelRatio = 1
      ..physicalSize = const Size(390, 844);
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      app(
        BasePage(
          padding: page,
          child: Builder(
            builder: (context) {
              seen = MediaQuery.paddingOf(context);
              return const SizedBox.expand(key: Key('body'));
            },
          ),
        ),
      ),
    );
    expect(seen, EdgeInsets.zero);
    final body = tester.getTopLeft(find.byKey(const Key('body')));
    expect(body, const Offset(20, 23.5));
    final size = tester.getSize(find.byKey(const Key('body')));
    expect(size.height, 844 - 23.5 - 17);
  });

  testWidgets('provide mode hands the insets over without padding', (
    tester,
  ) async {
    late BasePageInsets insets;
    await tester.pumpWidget(
      app(
        BasePage(
          mode: InsetsMode.provide,
          child: Builder(
            builder: (context) {
              insets = BasePage.insetsOf(context);
              return const SizedBox.expand(key: Key('body'));
            },
          ),
        ),
      ),
    );
    expect(tester.getTopLeft(find.byKey(const Key('body'))), Offset.zero);
    expect(insets.top, 23.5);
  });

  testWidgets('page padding can be overridden from outside', (tester) async {
    late BasePageInsets insets;
    await tester.pumpWidget(
      app(
        BasePage(
          padding: const EdgeInsets.all(40),
          mode: InsetsMode.provide,
          child: Builder(
            builder: (context) {
              insets = BasePage.insetsOf(context);
              return const SizedBox();
            },
          ),
        ),
      ),
    );
    expect(insets.top, 40);
    expect(insets.left, 40);
  });

  testWidgets('the default padding follows the screen size', (tester) async {
    late BasePageInsets compact;
    late BasePageInsets expanded;
    Widget probe(void Function(BasePageInsets) sink) => BasePage(
      mode: InsetsMode.provide,
      child: Builder(
        builder: (context) {
          sink(BasePage.insetsOf(context));
          return const SizedBox();
        },
      ),
    );
    await tester.pumpWidget(
      app(probe((i) => compact = i), viewPadding: EdgeInsets.zero),
    );
    await tester.pumpWidget(
      app(
        probe((i) => expanded = i),
        viewPadding: EdgeInsets.zero,
        size: const Size(1000, 800),
      ),
    );
    expect(compact.left, 20);
    expect(expanded.left, 44);
  });

  testWidgets('basePageRoute shows the BasePage', (tester) async {
    final route = basePageRoute<void>(
      const RouteSettings(name: '/'),
      (context) => const BasePage(child: Text('hello')),
    );
    await tester.pumpWidget(app(Navigator(onGenerateRoute: (_) => route)));
    await tester.pumpAndSettle();
    expect(find.text('hello'), findsOneWidget);
  });

  testWidgets('lockPortrait asks the system for portrait only', (tester) async {
    final calls = <MethodCall>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        calls.add(call);
        return null;
      },
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      ),
    );
    await lockPortrait();
    final call = calls.singleWhere(
      (c) => c.method == 'SystemChrome.setPreferredOrientations',
    );
    expect(call.arguments, ['DeviceOrientation.portraitUp']);
  });
}
