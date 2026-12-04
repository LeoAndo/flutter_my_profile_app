import 'package:material_ui/material_ui.dart';

import 'info.dart';
import 'l10n/generated/app_localizations.dart';
import 'repository.dart';

// 公開リポジトリを作成日の新しい順に掲載（2026年12月2日時点）。
List<Repository> portphorioRecentList(AppLocalizations l10n) => [
  Repository(
      title: l10n.recentAndroidStudioTitle,
      description: l10n.recentAndroidStudioDescription,
      url:
          "https://github.com/LeoAndo/android-studio-empty-views-activity-templates",
      icons: [Icons.android_outlined]),
  Repository(
      title: l10n.recentHybridTeachingTitle,
      description: l10n.recentHybridTeachingDescription,
      url: "https://leoando.github.io/jec-25cm-hybrid-app/",
      icons: [Icons.web_outlined, Icons.flutter_dash_outlined]),
  Repository(
      title: l10n.recentKotlinTeachingTitle,
      description: l10n.recentKotlinTeachingDescription,
      url: "https://leoando.github.io/jec-25cm-kotlin/",
      icons: [Icons.android_outlined, Icons.school_outlined]),
  Repository(
      title: l10n.recentAndroidTeachingTitle,
      description: l10n.recentAndroidTeachingDescription,
      url: "https://leoando.github.io/jec-26cm-android-programming-1/",
      icons: [Icons.android_outlined, Icons.school_outlined]),
  Repository(
      title: l10n.recentJavaScannerTitle,
      description: l10n.recentJavaScannerDescription,
      url: "https://github.com/LeoAndo/JecJava26cmScannerDemo",
      icons: [Icons.code_outlined, Icons.school_outlined]),
  Repository(
      title: l10n.recentArbExcelTitle,
      description: l10n.recentArbExcelDescription,
      url: "https://github.com/LeoAndo/arb-excel-converter",
      icons: [Icons.web_outlined]),
];

List<Repository> portphorioAndroidList(AppLocalizations l10n) => [
  Repository(
      title: l10n.androidTrustedTimeTitle,
      description: l10n.androidTrustedTimeDescription,
      url: "https://github.com/LeoAndo/android-trustedtime-samples",
      icons: [Icons.android_outlined]),
  Repository(
      title: l10n.androidComposeMigrationTitle,
      description: l10n.androidComposeMigrationDescription,
      url: "https://github.com/LeoAndo/AndroidComposeMigrationDemo",
      icons: [Icons.android_outlined]),
  Repository(
      title: l10n.androidComposeGithubTitle,
      description: l10n.androidComposeGithubDescription,
      url: "https://github.com/LeoAndo/AndroidGithubSearch",
      icons: [Icons.android_outlined]),
  Repository(
      title: l10n.androidComposeQuizTitle,
      description: l10n.androidComposeQuizDescription,
      url: "https://github.com/LeoAndo/AndroidQuizApp",
      icons: [Icons.android_outlined]),
  Repository(
      title: l10n.androidViewsGithubTitle,
      description: l10n.androidViewsGithubDescription,
      url: "https://github.com/LeoAndo/android-engineer-codecheck",
      icons: [Icons.android_outlined]),
  Repository(
      title: l10n.androidStampRallyTitle,
      description: l10n.androidStampRallyDescription,
      url: "https://github.com/LeoAndo/android-onsen-stamp-rally-app",
      icons: [Icons.android_outlined]),
  Repository(
      title: l10n.androidRssKotlinTitle,
      description: l10n.androidRssKotlinDescription,
      url: "https://github.com/LeoAndo/YahooNewsRssKotlinSample",
      icons: [Icons.android_outlined]),
  Repository(
      title: l10n.androidRssJavaTitle,
      description: l10n.androidRssJavaDescription,
      url: "https://github.com/LeoAndo/YahooNewsRssJavaSample",
      icons: [Icons.android_outlined]),
  Repository(
      title: l10n.androidWeatherTitle,
      description: l10n.androidWeatherDescription,
      url: "https://github.com/LeoAndo/OpenWeatherMapKotlinSample",
      icons: [Icons.android_outlined]),
];

List<Repository> portphorioFlutterList(AppLocalizations l10n) => [
  Repository(
      title: l10n.flutterGithubTitle,
      description: l10n.flutterGithubDescription,
      url: "https://github.com/LeoAndo/flutter_github_search",
      icons: [Icons.flutter_dash_outlined]),
];

List<Repository> portphorioiOSList(AppLocalizations l10n) => [
  Repository(
      title: l10n.iosSwiftuiGithubTitle,
      description: l10n.iosSwiftuiGithubDescription,
      url: "https://github.com/LeoAndo/SwiftUIGithubSearch",
      icons: [Icons.apple_outlined]),
];

List<Repository> portphorioXamarinList(AppLocalizations l10n) => [
  Repository(
      title: l10n.mauiGithubTitle,
      description: l10n.mauiGithubDescription,
      url: "https://github.com/LeoAndo/MauiGithubSearch",
      icons: [Icons.android_outlined, Icons.apple_outlined]),
  Repository(
      title: l10n.xamarinSamplesTitle,
      description: l10n.xamarinSamplesDescription,
      url: "https://github.com/LeoAndo/xamarin-forms-app-templates",
      icons: [Icons.android_outlined, Icons.apple_outlined]),
];
List<Repository> portphorioKMPList(AppLocalizations l10n) => [
  Repository(
      title: l10n.kmpSharedUiTitle,
      description: l10n.kmpSharedUiDescription,
      url: "https://github.com/LeoAndo/KMP-App-Template",
      icons: [Icons.android_outlined, Icons.apple_outlined]),
  Repository(
      title: l10n.kmpSharedLogicTitle,
      description: l10n.kmpSharedLogicDescription,
      url: "https://github.com/LeoAndo/KMMGithubSearch",
      icons: [Icons.android_outlined, Icons.apple_outlined]),
];
List<Repository> portphorioMonacaList(AppLocalizations l10n) => [
  Repository(
      title: l10n.monacaMovieSearchTitle,
      description: l10n.monacaMovieSearchDescription,
      url: "https://github.com/LeoAndo/MonacaMovieTitleSearchApp",
      icons: [Icons.web_outlined]),
];

List<Info> schoolWorkList(AppLocalizations l10n) => [
  Info(
    title: l10n.teaching2026Title,
    content: l10n.teaching2026Content,
    kikan: "2026/04/01 - 2027/03/31",
    position: l10n.teaching2026Role,
    icons: [
      Icons.android_outlined,
      Icons.apple_outlined,
      Icons.flutter_dash_outlined
    ],
  ),
  Info(
    title: l10n.teaching2025Title,
    content: l10n.teaching2025Content,
    kikan: "2025/04/01 - 2026/03/31",
    position: l10n.teaching2025Role,
    icons: [
      Icons.android_outlined,
      Icons.apple_outlined,
      Icons.flutter_dash_outlined
    ],
  ),
  Info(
    title: l10n.teaching2024Title,
    content: l10n.teaching2024Content,
    kikan: "2024/04/01 - 2025/03/31",
    position: l10n.teaching2024Role,
    icons: [
      Icons.android_outlined,
      Icons.apple_outlined,
      Icons.flutter_dash_outlined
    ],
  ),
  Info(
    title: l10n.teaching2023Title,
    content: l10n.teaching2023Content,
    kikan: "2023/04/01 - 2024/03/31",
    position: l10n.teaching2023Role,
    icons: [
      Icons.android_outlined,
      Icons.apple_outlined,
      Icons.flutter_dash_outlined
    ],
  ),
  Info(
    title: l10n.teaching2022Title,
    content: l10n.teaching2022Content,
    kikan: "2022/04/01 - 2023/03/31",
    position: l10n.teaching2022Role,
    icons: [
      Icons.android_outlined,
      Icons.apple_outlined,
      Icons.flutter_dash_outlined,
    ],
  ),
  Info(
    title: l10n.teaching2021Title,
    content: l10n.teaching2021Content,
    kikan: "2021/04/01 - 2022/03/31",
    position: l10n.teaching2021Role,
    icons: [Icons.android_outlined],
  ),
  Info(
    title: l10n.teaching2020Title,
    content: l10n.teaching2020Content,
    kikan: "2020/10/01 - 2021/03/31",
    position: l10n.teaching2020Role,
    icons: [Icons.android_outlined, Icons.apple_outlined],
  ),
];

List<Info> devList(AppLocalizations l10n) => [
  Info(
    title: l10n.projectCompanyDTitle,
    content: l10n.projectCompanyDContent,
    kikan: "2025/09/01 - 2026/10/31",
    position: l10n.projectCompanyDRole,
    icons: [Icons.flutter_dash_outlined],
  ),
  Info(
    title: l10n.projectOjtTitle,
    content: l10n.projectOjtContent,
    kikan: "2023/02/01 - 2026/05/31",
    position: l10n.projectOjtRole,
    icons: [Icons.flutter_dash_outlined],
  ),
  Info(
    title: l10n.projectLogisticsTerminalTitle,
    content: l10n.projectLogisticsTerminalContent,
    kikan: "2022/09/01 - 2023/01/31",
    position: l10n.projectLogisticsTerminalRole,
    icons: [Icons.android_outlined],
  ),
  Info(
    title: l10n.projectAutomotiveResearchTitle,
    content: l10n.projectAutomotiveResearchContent,
    kikan: "2022/4/1 - 2022/07/31",
    position: l10n.projectAutomotiveResearchRole,
    icons: [Icons.android_outlined, Icons.apple_outlined],
  ),
  Info(
    title: l10n.projectBarbershopTitle,
    content: l10n.projectBarbershopContent,
    kikan: "2020/1/20 - 2021/11/30",
    position: l10n.projectBarbershopRole,
    icons: [Icons.android_outlined],
  ),
  Info(
    title: l10n.projectMangaTitle,
    content: l10n.projectMangaContent,
    kikan: "2019/06/01 - 2019/12/31",
    position: l10n.projectMangaRole,
    icons: [Icons.android_outlined],
  ),
  Info(
    title: l10n.projectDiningTitle,
    content: l10n.projectDiningContent,
    kikan: "2018/07/01 - 2019/05/31",
    position: l10n.projectDiningRole,
    icons: [Icons.android_outlined],
  ),
  Info(
    title: l10n.projectAndroidTvTitle,
    content: l10n.projectAndroidTvContent,
    kikan: "2017/06/01 - 2018/06/30",
    position: l10n.projectAndroidTvRole,
    icons: [Icons.android_outlined, Icons.tv_outlined],
  ),
  Info(
    title: l10n.projectLogisticsFrameworkTitle,
    content: l10n.projectLogisticsFrameworkContent,
    kikan: "2016/06/01 - 2017/05/31",
    position: l10n.projectLogisticsFrameworkRole,
    icons: [Icons.android_outlined],
  ),
  Info(
    title: l10n.projectFinancialTitle,
    content: l10n.projectFinancialContent,
    kikan: "2016/01/01 - 2016/05/31",
    position: l10n.projectFinancialRole,
    icons: [Icons.money],
  ),
  Info(
    title: l10n.projectSocialTitle,
    content: l10n.projectSocialContent,
    kikan: "2014/01/01 - 2015/12/31",
    position: l10n.projectSocialRole,
    icons: [Icons.android_outlined, Icons.apple],
  ),
  Info(
    title: l10n.projectEmbeddedSmartphoneTitle,
    content: l10n.projectEmbeddedSmartphoneContent,
    kikan: "2012/12/01 - 2013/10/31",
    position: l10n.projectEmbeddedSmartphoneRole,
    icons: [Icons.android_outlined, Icons.smartphone_outlined],
  ),
  Info(
    title: l10n.projectFxTitle,
    content: l10n.projectFxContent,
    kikan: "2011/10/01 - 2012/12/31",
    position: l10n.projectFxRole,
    icons: [Icons.android_outlined],
  ),
];
