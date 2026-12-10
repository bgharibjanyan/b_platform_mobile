import '../../core/api/api_exception.dart';
import '../../core/l10n/l10n.dart';

/// Localised, user-facing text for any error thrown by a repository.
String errorMessage(AppLocalizations l10n, Object error) {
  if (error is! ApiException) return l10n.errorTitle;
  return switch (error.kind) {
    ApiErrorKind.network => l10n.errorNetwork,
    ApiErrorKind.timeout => l10n.errorTimeout,
    ApiErrorKind.notFound => l10n.errorNotFound,
    ApiErrorKind.unauthorized => l10n.errorUnauthorized,
    ApiErrorKind.forbidden => l10n.errorForbidden,
    ApiErrorKind.rateLimited => l10n.errorRateLimited,
    ApiErrorKind.server => l10n.errorServer,
    ApiErrorKind.validation ||
    ApiErrorKind.conflict ||
    ApiErrorKind.unknown => l10n.errorTitle,
  };
}
