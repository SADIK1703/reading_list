import 'package:material_ui/material_ui.dart';

import '../app_state.dart';
import '../content/content.dart';
import '../theme/landing_theme.dart';
import '../theme/layout.dart';
import '../theme/typography.dart';
import '../widgets/panel.dart';
import '../widgets/reveal.dart';

class Skills extends StatelessWidget {
  const Skills({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.pal;
    final wide = isWide(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final group in skillGroups)
          Reveal(
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 26),
              decoration: BoxDecoration(border: topRule(context)),
              child: Flex(
                direction: wide ? Axis.horizontal : Axis.vertical,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: wide ? 300 : null,
                    child: Padding(
                      padding: EdgeInsets.only(
                        top: wide ? 4 : 0,
                        bottom: wide ? 0 : 14,
                      ),
                      child: Text(
                        context.t(group.title),
                        style: display(
                          22,
                          color: p.ink,
                          wght: 700,
                          height: 1.15,
                        ),
                      ),
                    ),
                  ),
                  if (wide)
                    Expanded(child: _Chips(group.items))
                  else
                    _Chips(group.items),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _Chips extends StatelessWidget {
  const _Chips(this.items);

  final List<String> items;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        for (final item in items)
          if (item.endsWith('*'))
            Tag(item.substring(0, item.length - 1), highlight: true, size: 14)
          else
            Tag(item, size: 14),
      ],
    );
  }
}
