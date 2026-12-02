import 'package:flutter/widgets.dart';

import '../responsive/responsive.dart';

/// How the page's own padding and the device's safe-area inset combine on a side.
enum InsetRule {
  /// The larger of the two: never stacked, never less than either. (Default.)
  max,

  /// The smaller of the two.
  min,

  /// Both added.
  add;

  double merge(double page, double device) => switch (this) {
    InsetRule.max => page > device ? page : device,
    InsetRule.min => page < device ? page : device,
    InsetRule.add => page + device,
  };
}

/// How much of the device's top/bottom inset (notch, status bar, home
/// indicator) content may extend into: 0 = none ignored, 1 = fully ignored.
@immutable
class SafeAreaIgnore {
  const SafeAreaIgnore({this.top = 0.5, this.bottom = 0.5})
    : assert(top >= 0 && top <= 1),
      assert(bottom >= 0 && bottom <= 1);

  /// Respect the whole inset.
  static const none = SafeAreaIgnore(top: 0, bottom: 0);

  final double top;
  final double bottom;
}

/// Whether [BasePage] pads its child or only hands the insets to it.
enum InsetsMode {
  /// The child is padded by the resulting insets.
  apply,

  /// The child fills the page and reads [BasePage.insetsOf] itself (for
  /// full-bleed pages: scrolling content, sticky bars).
  provide,
}

/// The resulting insets of a [BasePage] (page padding combined with the device).
@immutable
class BasePageInsets {
  const BasePageInsets(this.padding);

  final EdgeInsets padding;

  double get top => padding.top;

  double get bottom => padding.bottom;

  double get left => padding.left;

  double get right => padding.right;
}

class _BasePageScope extends InheritedWidget {
  const _BasePageScope({required this.insets, required super.child});

  final BasePageInsets insets;

  @override
  bool updateShouldNotify(_BasePageScope old) =>
      old.insets.padding != insets.padding;
}

/// Every route's page. It owns the device insets: descendants see none, so
/// nothing is padded twice. By default the child is padded by
/// `rule(page padding, device inset after ignoring part of it)`.
class BasePage extends StatelessWidget {
  const BasePage({
    required this.child,
    this.padding,
    this.safeAreaIgnore = const SafeAreaIgnore(),
    this.rule = InsetRule.max,
    this.mode = InsetsMode.apply,
    this.avoidKeyboard = true,
    this.background,
    super.key,
  });

  /// Default page padding per screen size; override per page with [padding].
  static const defaultPadding = ResponsiveValue<EdgeInsets>(
    compact: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
    medium: EdgeInsets.symmetric(horizontal: 32, vertical: 24),
    expanded: EdgeInsets.symmetric(horizontal: 44, vertical: 32),
  );

  final Widget child;

  /// The page's own padding; null uses [defaultPadding].
  final EdgeInsets? padding;
  final SafeAreaIgnore safeAreaIgnore;
  final InsetRule rule;
  final InsetsMode mode;

  /// Lift the bottom inset above the on-screen keyboard.
  final bool avoidKeyboard;
  final Color? background;

  /// The insets of the nearest [BasePage].
  static BasePageInsets insetsOf(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<_BasePageScope>();
    assert(scope != null, 'No BasePage above this widget.');
    return scope!.insets;
  }

  /// The resulting padding for the given inputs; public so it can be tested
  /// and reused.
  static EdgeInsets resolve({
    required EdgeInsets page,
    required EdgeInsets device,
    SafeAreaIgnore ignore = const SafeAreaIgnore(),
    InsetRule rule = InsetRule.max,
  }) => EdgeInsets.fromLTRB(
    rule.merge(page.left, device.left),
    rule.merge(page.top, device.top * (1 - ignore.top)),
    rule.merge(page.right, device.right),
    rule.merge(page.bottom, device.bottom * (1 - ignore.bottom)),
  );

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    var insets = resolve(
      page: padding ?? context.responsive(defaultPadding),
      device: media.viewPadding,
      ignore: safeAreaIgnore,
      rule: rule,
    );
    if (avoidKeyboard && media.viewInsets.bottom > insets.bottom) {
      insets = insets.copyWith(bottom: media.viewInsets.bottom);
    }
    final content = mode == InsetsMode.apply
        ? Padding(padding: insets, child: child)
        : child;
    return _BasePageScope(
      insets: BasePageInsets(insets),
      child: ColoredBox(
        color: background ?? const Color(0x00000000),
        // The page now owns the insets; nothing below applies them again.
        child: MediaQuery(
          data: media.copyWith(
            padding: EdgeInsets.zero,
            viewPadding: EdgeInsets.zero,
          ),
          child: content,
        ),
      ),
    );
  }
}
