enum Lang { tr, en }

/// A string that exists in both site languages.
class Localized {
  const Localized(this.tr, this.en);
  final String tr;
  final String en;

  String of(Lang lang) => lang == Lang.tr ? tr : en;
}

class SiteLink {
  const SiteLink(this.label, this.url);
  final Localized label;
  final String url;
}

class SkillGroup {
  const SkillGroup(this.title, this.items);
  final Localized title;

  /// Technical terms stay in English; a trailing `*` marks a headline skill.
  final List<String> items;
}

class Experience {
  const Experience({
    required this.company,
    required this.role,
    required this.period,
    required this.place,
    required this.summary,
    required this.bullets,
  });
  final String company;
  final Localized role;
  final Localized period;
  final Localized place;
  final Localized summary;
  final List<Localized> bullets;
}

class Project {
  const Project({
    required this.name,
    required this.description,
    required this.tech,
    this.links = const [],
    this.note,
  });
  final String name;
  final Localized description;
  final List<String> tech;
  final List<SiteLink> links;

  /// Small accent label above the name (e.g. "coming soon").
  final Localized? note;
}
