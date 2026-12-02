import 'package:flutter/widgets.dart';

/// Which dimension of the device drives a scale factor.
enum FontScaleBasis {
  /// Width relative to the reference (good for phones in portrait).
  width,

  /// Height relative to the reference.
  height,

  /// The shorter side, so rotating the device does not change sizes.
  shortestSide,

  /// Both: the smaller of the width and height factors.
  both,
}

/// How device dimensions turn into scale factors. All defaults are usable as is.
@immutable
class ScreenScale {
  const ScreenScale({
    this.reference = const Size(390, 844),
    this.minFactor = 0.85,
    this.maxFactor = 1.3,
    this.fontBasis = FontScaleBasis.shortestSide,
  });

  /// The design size: at this viewport every factor is 1.
  final Size reference;

  /// Factors are clamped to this range so a desktop window never gets 5x text.
  final double minFactor;
  final double maxFactor;
  final FontScaleBasis fontBasis;

  double _clamp(double v) => v.clamp(minFactor, maxFactor);

  double widthFactor(Size s) => _clamp(s.width / reference.width);

  double heightFactor(Size s) => _clamp(s.height / reference.height);

  double fontFactor(Size s) => switch (fontBasis) {
    FontScaleBasis.width => widthFactor(s),
    FontScaleBasis.height => heightFactor(s),
    FontScaleBasis.shortestSide => _clamp(
      s.shortestSide / reference.shortestSide,
    ),
    FontScaleBasis.both =>
      widthFactor(s) < heightFactor(s) ? widthFactor(s) : heightFactor(s),
  };
}

/// What the device offers, read once per build.
@immutable
class ScreenMetrics {
  const ScreenMetrics(this.size, this.scale);

  final Size size;
  final ScreenScale scale;

  double get width => size.width;

  double get height => size.height;

  double get shortestSide => size.shortestSide;

  double get aspectRatio => size.aspectRatio;

  bool get isPortrait => size.height >= size.width;

  /// [percent] (0..100) of the width.
  double widthPercent(double percent) => width * percent / 100;

  /// [percent] (0..100) of the height.
  double heightPercent(double percent) => height * percent / 100;

  /// A horizontal size designed for the reference width, scaled to this device.
  double w(double value) => value * scale.widthFactor(size);

  /// A vertical size designed for the reference height, scaled to this device.
  double h(double value) => value * scale.heightFactor(size);

  /// A font size designed for the reference device, scaled to this one.
  /// The user's text scale is applied on top by `Text` itself.
  double sp(double fontSize) => fontSize * scale.fontFactor(size);
}

extension ScreenMetricsContext on BuildContext {
  /// Device dimensions with the default [ScreenScale].
  ScreenMetrics get metrics =>
      ScreenMetrics(MediaQuery.sizeOf(this), const ScreenScale());

  /// Device dimensions with a custom [ScreenScale].
  ScreenMetrics metricsWith(ScreenScale scale) =>
      ScreenMetrics(MediaQuery.sizeOf(this), scale);

  double get screenWidth => MediaQuery.sizeOf(this).width;

  double get screenHeight => MediaQuery.sizeOf(this).height;

  /// Scaled width/height/font helpers (see [ScreenMetrics]).
  double w(double value) => metrics.w(value);

  double h(double value) => metrics.h(value);

  double sp(double fontSize) => metrics.sp(fontSize);
}
