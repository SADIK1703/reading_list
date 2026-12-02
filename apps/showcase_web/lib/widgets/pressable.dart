import 'package:material_ui/material_ui.dart';

import '../theme/landing_theme.dart';

/// Tap target with hover + keyboard focus state and a visible focus ring.
class Pressable extends StatefulWidget {
  const Pressable({
    required this.onTap,
    required this.builder,
    this.label,
    this.isLink = false,
    super.key,
  });

  final VoidCallback onTap;
  final Widget Function(BuildContext context, bool hovered) builder;

  /// Replaces the child's semantics when set.
  final String? label;
  final bool isLink;

  @override
  State<Pressable> createState() => _PressableState();
}

class _PressableState extends State<Pressable> {
  bool _hovered = false;
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final accent = context.pal.accent;
    return Semantics(
      button: !widget.isLink,
      link: widget.isLink,
      label: widget.label,
      excludeSemantics: widget.label != null,
      child: FocusableActionDetector(
        mouseCursor: SystemMouseCursors.click,
        onShowHoverHighlight: (v) => setState(() => _hovered = v),
        onShowFocusHighlight: (v) => setState(() => _focused = v),
        actions: {
          ActivateIntent: CallbackAction<ActivateIntent>(
            onInvoke: (_) {
              widget.onTap();
              return null;
            },
          ),
        },
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.onTap,
          child: DecoratedBox(
            position: DecorationPosition.foreground,
            decoration: BoxDecoration(
              border: _focused ? Border.all(color: accent, width: 2) : null,
              borderRadius: BorderRadius.circular(2),
            ),
            child: widget.builder(context, _hovered || _focused),
          ),
        ),
      ),
    );
  }
}
