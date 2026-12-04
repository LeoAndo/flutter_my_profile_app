# Leo Ando — Portfolio

Flutterで公開している、開発・講師経歴、制作物、保有資格のポートフォリオです。
The portfolio includes development and teaching experience, projects, and certifications in Japanese and English.

## 公開ページ / Live site

- 日本語: https://leoando.github.io/flutter_my_profile_app/?lang=ja
- English: https://leoando.github.io/flutter_my_profile_app/?lang=en

各画面の「日本語 / English」で切り替えられます。Webでは選択した言語をブラウザーに保存し、URLの `lang` も更新します。保存が許可されない環境でも切り替えは利用できます。

Language selection follows this order: a supported `?lang=ja` / `?lang=en` URL parameter, a saved browser preference, the first supported browser/device language, then Japanese. An explicit language link always takes precedence. Switching keeps the current screen open.

## SDK

- Flutter **3.50.1 stable**
- Dart **3.14.0** (bundled with Flutter)
- Version checked against the official stable release manifest on **2026-12-04**.
- `.fvmrc` and GitHub Actions use the same Flutter version.

With FVM installed, run `fvm install` followed by `fvm flutter` in place of `flutter` below. Otherwise select Flutter 3.50.1 in your local SDK installation.

## 開発 / Development

```sh
flutter pub get
flutter gen-l10n
flutter run -d chrome
```

## 翻訳 / Translations

- `lib/l10n/app_ja.arb`: Japanese text
- `lib/l10n/app_en.arb`: English text and template
- `l10n.yaml`: Flutter localization generation settings
- `lib/app_const.dart`: shared dates, links, icons, and ordering

Edit both ARB files when adding text, then run `flutter gen-l10n`. Generated Dart files live in `lib/l10n/generated/` and are not committed.

The HTML loading, retry, and error messages in `web/index.html` also have both languages so visitors see the correct language before Flutter starts.

Flutter 3.50 uses the standalone `material_ui` package. The app explicitly combines `AppLocalizations.delegate` with `GlobalMaterialLocalizations.delegates` from that package, including Japanese navigation and accessibility labels.

## 検証と公開 / Validation and deployment

```sh
flutter analyze
flutter test
flutter build web --release --base-href "/flutter_my_profile_app/"
python3 tool/fingerprint_web.py build/web
```

Pull requests run analysis, localization tests, and a release Web build. A successful push to `main` also deploys the build to GitHub Pages. The published site is built from the source files, not from a checked-in build directory.

The deployment gives the compiled entrypoint a content-based URL so a new HTML page loads the matching app code even when an older JavaScript file is still cached. The URL uses a content-hash query parameter on the existing filename, so older entrypoint URLs continue to resolve after later deployments.
