import 'package:flutter/widgets.dart';

import 'screen_size.dart';

/// A value per screen size. Only [compact] is required; a missing size uses
/// the next smaller one that is set.
@immutable
class ResponsiveValue<T> {
  const ResponsiveValue({
    required this.compact,
    this.medium,
    this.expanded,
    this.large,
  });

  final T compact;
  final T? medium;
  final T? expanded;
  final T? large;

  T resolve(ScreenSize size) => switch (size) {
    ScreenSize.large => large ?? expanded ?? medium ?? compact,
    ScreenSize.expanded => expanded ?? medium ?? compact,
    ScreenSize.medium => medium ?? compact,
    ScreenSize.compact => compact,
  };
}

extension ResponsiveContext on BuildContext {
  /// Size class of the viewport (rebuilds the caller when it crosses a break).
  ///
  /// Large text counts as a narrower screen: the width is divided by the text
  /// scale, so 200% text on an 840 px window lays out like a 420 px one.
  ScreenSize get screenSize {
    final textScale = MediaQuery.textScalerOf(this).scale(1);
    final width = MediaQuery.sizeOf(this).width;
    return ScreenSize.fromWidth(textScale > 1 ? width / textScale : width);
  }

  bool isAtLeast(ScreenSize size) => screenSize.isAtLeast(size);

  /// The value of [value] for the current screen size.
  T responsive<T>(ResponsiveValue<T> value) => value.resolve(screenSize);
}

/// Builds from the current [ScreenSize].
class ResponsiveBuilder extends StatelessWidget {
  const ResponsiveBuilder({required this.builder, super.key});

  final Widget Function(BuildContext context, ScreenSize size) builder;

  @override
  Widget build(BuildContext context) => builder(context, context.screenSize);
}

/// Shows one child per screen size; same fallback rule as [ResponsiveValue].
class ResponsiveLayout extends StatelessWidget {
  const ResponsiveLayout({
    required this.compact,
    this.medium,
    this.expanded,
    this.large,
    super.key,
  });

  final Widget compact;
  final Widget? medium;
  final Widget? expanded;
  final Widget? large;

  @override
  Widget build(BuildContext context) => ResponsiveValue<Widget>(
    compact: compact,
    medium: medium,
    expanded: expanded,
    large: large,
  ).resolve(context.screenSize);
}
