import 'package:web/web.dart' as web;

const _storageKey = 'leoando.portfolio.language';

String? readSavedLanguage() {
  try {
    return web.window.localStorage.getItem(_storageKey);
  } catch (_) {
    // Private browsing or browser policy can disable storage.
    return null;
  }
}

void saveLanguage(String languageCode) {
  try {
    web.window.localStorage.setItem(_storageKey, languageCode);
  } catch (_) {
    // Switching still works when the browser does not permit persistence.
  }

  // Keep the app path, other query parameters, and Flutter's route fragment.
  final current = Uri.parse(web.window.location.href);
  final query = <String, dynamic>{...current.queryParametersAll};
  query['lang'] = languageCode;
  final updated = current.replace(queryParameters: query);
  web.window.history.replaceState(
    web.window.history.state,
    '',
    updated.toString(),
  );
}

void updateDocumentLanguage({
  required String languageCode,
  required String title,
  required String description,
}) {
  web.document.documentElement?.setAttribute('lang', languageCode);
  web.document.title = title;
  web.document
      .querySelector('meta[name="description"]')
      ?.setAttribute('content', description);
}
