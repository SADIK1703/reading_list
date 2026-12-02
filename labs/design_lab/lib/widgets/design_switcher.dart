import 'package:material_ui/material_ui.dart';

import '../app_state.dart';
import '../theme/landing_theme.dart';

/// Temporary picker for comparing designs; delete once one is chosen.
class DesignSwitcher extends StatelessWidget {
  const DesignSwitcher({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    // Fixed colours on purpose: it must look the same in every design.
    return Material(
      color: const Color(0xFF111111),
      borderRadius: BorderRadius.circular(999),
      elevation: 6,
      child: Padding(
        padding: const EdgeInsets.all(4),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final d in Design.values)
              GestureDetector(
                onTap: () => state.setDesign(d),
                child: MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: state.design == d
                          ? const Color(0xFFFFFFFF)
                          : const Color(0x00000000),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      d.label,
                      style: TextStyle(
                        fontFamily: 'Geist',
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: state.design == d
                            ? const Color(0xFF111111)
                            : const Color(0xFFFFFFFF),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
