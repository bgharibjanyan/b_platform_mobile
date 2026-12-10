import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/config/app_config.dart';
import '../../core/security/url_policy.dart';

/// Network image that only loads validated URLs and shows a neutral
/// placeholder for missing, rejected or broken images.
class AppNetworkImage extends ConsumerWidget {
  const AppNetworkImage({
    super.key,
    required this.url,
    required this.semanticLabel,
    this.fit = BoxFit.cover,
    this.width,
    this.height,
  });

  final String? url;

  /// Alt text; pass an empty string for decorative images.
  final String semanticLabel;
  final BoxFit fit;
  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final config = ref.watch(appConfigProvider);
    final uri = UrlPolicy.image(url, devHosts: _devHosts(config));
    final placeholder = _Placeholder(width: width, height: height);
    if (uri == null) return placeholder;
    return Semantics(
      label: semanticLabel.isEmpty ? null : semanticLabel,
      image: semanticLabel.isNotEmpty,
      excludeSemantics: true,
      child: CachedNetworkImage(
        imageUrl: uri.toString(),
        fit: fit,
        width: width,
        height: height,
        placeholder: (_, _) => placeholder,
        errorWidget: (_, _, _) => placeholder,
      ),
    );
  }

  /// Plain http is accepted only from the configured dev origins.
  static Set<String> _devHosts(AppConfig config) => {
    if (config.apiUrl.scheme == 'http') config.apiUrl.host,
    if (config.siteUrl.scheme == 'http') config.siteUrl.host,
  };
}

class _Placeholder extends StatelessWidget {
  const _Placeholder({this.width, this.height});

  final double? width;
  final double? height;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: SizedBox(
        width: width,
        height: height,
        child: ColoredBox(
          color: Theme.of(context).colorScheme.surfaceContainerHigh,
        ),
      ),
    );
  }
}
