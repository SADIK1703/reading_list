import 'package:material_ui/material_ui.dart';

import '../theme/landing_theme.dart';
import 'motion.dart';

/// How content shows up.
enum Entrance {
  /// Fades in while rising [Appear.distance] pixels.
  fadeUp,

  /// Fades in.
  fade,

  /// A highlighter block is drawn behind the content, left to right.
  wipe,
}

/// When the entrance starts.
enum Trigger {
  /// The first time the content scrolls into view.
  inView,

  /// As soon as it is built.
  immediately,
}

/// Plays an [Entrance] once. Everything has a default, so `Appear(child: …)`
/// is a fade-up when scrolled into view.
class Appear extends StatefulWidget {
  const Appear({
    required this.child,
    this.entrance = Entrance.fadeUp,
    this.trigger = Trigger.inView,
    this.speed = Motion.slow,
    this.delay = Duration.zero,
    this.distance = 14,
    this.color,
    super.key,
  });

  /// The hand-swiped highlighter behind a word.
  const Appear.highlight({required this.child, this.color, super.key})
    : entrance = Entrance.wipe,
      trigger = Trigger.immediately,
      speed = Motion.draw,
      delay = const Duration(milliseconds: 400),
      distance = 0;

  final Widget child;
  final Entrance entrance;
  final Trigger trigger;
  final Motion speed;

  /// Wait before starting (for staggering).
  final Duration delay;

  /// Rise distance for [Entrance.fadeUp].
  final double distance;

  /// Block colour for [Entrance.wipe]; defaults to the highlighter colour.
  final Color? color;

  @override
  State<Appear> createState() => _AppearState();
}

class _AppearState extends State<Appear> with SingleTickerProviderStateMixin {
  late final Duration _total = widget.speed.duration + widget.delay;
  late final _controller = AnimationController(vsync: this, duration: _total);
  late final _curve = CurvedAnimation(
    parent: _controller,
    curve: Interval(
      _total == Duration.zero
          ? 0
          : widget.delay.inMilliseconds / _total.inMilliseconds,
      1,
      curve: widget.speed.curve,
    ),
  );
  ScrollPosition? _position;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.value = 1;
      return;
    }
    if (widget.trigger == Trigger.immediately) {
      if (_controller.value == 0 && !_controller.isAnimating) {
        _controller.forward();
      }
      return;
    }
    _position?.removeListener(_checkInView);
    _position = Scrollable.maybeOf(context)?.position;
    _position?.addListener(_checkInView);
    WidgetsBinding.instance.addPostFrameCallback((_) => _checkInView());
  }

  void _checkInView() {
    if (!mounted || _controller.value > 0 || _controller.isAnimating) return;
    final box = context.findRenderObject() as RenderBox?;
    if (box == null || !box.attached) return;
    if (box.localToGlobal(Offset.zero).dy <
        MediaQuery.sizeOf(context).height * 0.92) {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _position?.removeListener(_checkInView);
    _curve.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    switch (widget.entrance) {
      case Entrance.fade:
      case Entrance.fadeUp:
        final rise = widget.entrance == Entrance.fadeUp ? widget.distance : 0;
        return AnimatedBuilder(
          animation: _curve,
          child: widget.child,
          builder: (context, child) => Opacity(
            opacity: _curve.value,
            child: Transform.translate(
              offset: Offset(0, rise * (1 - _curve.value)),
              child: child,
            ),
          ),
        );
      case Entrance.wipe:
        return CustomPaint(
          painter: _WipePainter(_curve, widget.color ?? context.pal.mark),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5),
            child: widget.child,
          ),
        );
    }
  }
}

class _WipePainter extends CustomPainter {
  _WipePainter(this.progress, this.color) : super(repaint: progress);

  final Animation<double> progress;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width * progress.value;
    // A touch of skew so the block looks swiped on, not placed.
    final path = Path()
      ..moveTo(0, size.height * 0.1)
      ..lineTo(w, size.height * 0.04)
      ..lineTo(w, size.height * 0.96)
      ..lineTo(0, size.height * 0.92)
      ..close();
    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(_WipePainter old) => old.color != color;
}
