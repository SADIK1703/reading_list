import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:url_launcher/url_launcher.dart';

part 'link_opener.g.dart';

/// Opens external links; a provider so tests and embedders can replace it.
abstract interface class LinkOpener {
  Future<void> open(String url);
}

class UrlLauncherLinkOpener implements LinkOpener {
  const UrlLauncherLinkOpener();

  @override
  Future<void> open(String url) async {
    await launchUrl(Uri.parse(url), webOnlyWindowName: '_blank');
  }
}

@Riverpod(keepAlive: true)
LinkOpener linkOpener(Ref ref) => const UrlLauncherLinkOpener();
