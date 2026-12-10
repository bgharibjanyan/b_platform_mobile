/// Validates URLs that come from the server or CMS content.
abstract final class UrlPolicy {
  static const Set<String> linkSchemes = {
    'https',
    'http',
    'tel',
    'mailto',
    'geo',
  };

  /// Image URL: absolute https (http only for local dev hosts in [devHosts]).
  static Uri? image(String? raw, {Set<String> devHosts = const {}}) {
    final uri = _parse(raw);
    if (uri == null || uri.host.isEmpty) return null;
    if (uri.scheme == 'https') return uri;
    if (uri.scheme == 'http' && devHosts.contains(uri.host)) return uri;
    return null;
  }

  /// Link the user can open: allow-listed schemes only.
  static Uri? link(String? raw) {
    final uri = _parse(raw);
    if (uri == null || !linkSchemes.contains(uri.scheme)) return null;
    final needsHost = uri.scheme == 'https' || uri.scheme == 'http';
    if (needsHost && uri.host.isEmpty) return null;
    return uri;
  }

  static Uri? _parse(String? raw) {
    final value = raw?.trim();
    if (value == null || value.isEmpty) return null;
    final uri = Uri.tryParse(value);
    if (uri == null || !uri.hasScheme) return null;
    return uri.replace(scheme: uri.scheme.toLowerCase());
  }
}
