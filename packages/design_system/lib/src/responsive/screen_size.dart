/// Window size classes, after Material 3: pick a layout by the width of the
/// viewport, not by device type.
enum ScreenSize {
  /// Phones in portrait.
  compact(0),

  /// Large phones, small tablets, foldables.
  medium(600),

  /// Tablets and small desktop windows.
  expanded(840),

  /// Desktop.
  large(1200);

  const ScreenSize(this.minWidth);

  /// Smallest viewport width (logical pixels) of this class.
  final double minWidth;

  /// The class a viewport of [width] falls in.
  static ScreenSize fromWidth(double width) {
    var result = ScreenSize.compact;
    for (final size in values) {
      if (width >= size.minWidth) result = size;
    }
    return result;
  }

  bool isAtLeast(ScreenSize other) => index >= other.index;

  bool isAtMost(ScreenSize other) => index <= other.index;
}
