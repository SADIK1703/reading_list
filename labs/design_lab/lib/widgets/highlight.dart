import 'package:material_ui/material_ui.dart';

import '../theme/landing_theme.dart';

/// Wipes a highlighter-yellow block in behind [child] once it appears.
class Highlight extends StatefulWidget {
  const Highlight({required this.child, super.key});

  final Widget child;

  @override
  State<Highlight> createState() => _HighlightState();
}

class _HighlightState extends State<Highlight>
    with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  );
  late final _curve = CurvedAnimation(
    parent: _controller,
    curve: const Interval(0.35, 1, curve: Curves.easeOutCubic),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _controller.value = 1;
    } else if (!_controller.isAnimating && _controller.value == 0) {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _curve.dispose();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _MarkPainter(_curve, context.pal.mark),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5),
        child: widget.child,
      ),
    );
  }
}

class _MarkPainter extends CustomPainter {
  _MarkPainter(this.progress, this.color) : super(repaint: progress);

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
  bool shouldRepaint(_MarkPainter old) => old.color != color;
}
