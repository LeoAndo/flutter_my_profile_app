import 'app_const.dart';
import 'info.dart';
import 'l10n/generated/app_localizations.dart';

enum ExperienceCategory {
  development,
  teaching;

  String title(AppLocalizations strings) => switch (this) {
        development => strings.developmentExperience,
        teaching => strings.teachingExperience,
      };

  List<Info> entries(AppLocalizations strings) => switch (this) {
        development => devList(strings),
        teaching => schoolWorkList(strings),
      };
}
