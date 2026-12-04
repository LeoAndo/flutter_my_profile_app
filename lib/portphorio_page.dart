import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import 'app_const.dart';
import 'app_language.dart';
import 'l10n/generated/app_localizations.dart';
import 'repository.dart';

class PortphorioPage extends StatefulWidget {
  const PortphorioPage({super.key});

  @override
  State<PortphorioPage> createState() => _PortphorioPageState();
}

class _PortphorioPageState extends State<PortphorioPage> {
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(
        title: Text(
          strings.portfolio,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        actions: const [LanguageSwitcher()],
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(8, 16, 8, 16),
        child: _buildListView(
          portphorioRecentList(strings) +
              portphorioAndroidList(strings) +
              portphorioFlutterList(strings) +
              portphorioiOSList(strings) +
              portphorioXamarinList(strings) +
              portphorioKMPList(strings) +
              portphorioMonacaList(strings),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        tooltip: strings.backToTop,
        onPressed: () => _scrollController.animateTo(
          0,
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeOut,
        ),
        child: const Icon(Icons.arrow_upward, color: Colors.white),
      ),
    );
  }

  Widget _buildListView(List<Repository> items) {
    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.only(bottom: 80),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        final Uri toLaunch =
            Uri.tryParse(item.url, 0, item.url.length) ??
            Uri(scheme: "https", host: "github.com", path: "LeoAndo");
        return Card(
          elevation: 4,
          child: ListTile(
            leading: Row(
              mainAxisSize: MainAxisSize.min,
              children: item.icons.map((icon) => Icon(icon)).toList(),
            ),
            title: Text(item.title),
            subtitle: Text(item.description),
            onTap: () => _launchInWebViewOrVC(toLaunch),
          ),
        );
      },
    );
  }

  Future<void> _launchInWebViewOrVC(Uri url) async {
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      debugPrint('Could not launch $url');
    }
  }
}
