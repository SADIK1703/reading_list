import 'dart:ui' show PlatformDispatcher;

import 'package:material_ui/material_ui.dart';

import 'content/models.dart';
import 'theme/landing_theme.dart';

class AppState extends ChangeNotifier {
  /// `?design=`, `?theme=` and `?lang=` in the URL preset the state; the
  /// side-by-side comparison page (compare.html) relies on this.
  AppState() {
    final q = Uri.base.queryParameters;
    design = Design.values.asNameMap()[q['design']] ?? Design.brutal;
    mode = switch (q['theme']) {
      'dark' => ThemeMode.dark,
      'light' => ThemeMode.light,
      _ => ThemeMode.system,
    };
    lang = switch (q['lang']) {
      'tr' => Lang.tr,
      'en' => Lang.en,
      _ =>
        PlatformDispatcher.instance.locale.languageCode == 'tr'
            ? Lang.tr
            : Lang.en,
    };
  }

  late Lang lang;
  late ThemeMode mode;
  late Design design;

  void setLang(Lang value) {
    if (value == lang) return;
    lang = value;
    notifyListeners();
  }

  void setMode(ThemeMode value) {
    if (value == mode) return;
    mode = value;
    notifyListeners();
  }

  void setDesign(Design value) {
    if (value == design) return;
    design = value;
    notifyListeners();
  }
}

class AppScope extends InheritedNotifier<AppState> {
  const AppScope({required AppState state, required super.child, super.key})
    : super(notifier: state);

  /// Reading this subscribes the caller to language/theme/design changes.
  static AppState of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<AppScope>()!.notifier!;
}

extension LocalizedContext on BuildContext {
  String t(Localized text) => text.of(AppScope.of(this).lang);
}
