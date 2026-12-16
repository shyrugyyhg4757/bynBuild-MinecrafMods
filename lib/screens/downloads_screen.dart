import 'package:android_intent_plus/android_intent.dart';
import 'package:flutter/material.dart';
import '../data.dart';

class DownloadLink {
  final String title;
  final String subtitle;
  final String url;
  final IconData icon;
  const DownloadLink({required this.title, required this.subtitle, required this.url, required this.icon});
}

// Mobile only. Launchers are open-source projects on GitHub; Bedrock is the official Google Play page.
const kDownloadLinks = [
  DownloadLink(
    title: 'ماينكرافت جوال (بيدروك)',
    subtitle: 'صفحة اللعبة الرسمية في Google Play',
    url: 'https://play.google.com/store/apps/details?id=com.mojang.minecraftpe',
    icon: Icons.sports_esports,
  ),
  DownloadLink(
    title: 'PojavLauncher',
    subtitle: 'لانشر جافا مفتوح المصدر للجوال - GitHub',
    url: 'https://github.com/PojavLauncherTeam/PojavLauncher',
    icon: Icons.rocket_launch,
  ),
  DownloadLink(
    title: 'Zalith Launcher 2',
    subtitle: 'لانشر جافا للجوال مفتوح المصدر - GitHub',
    url: 'https://github.com/ZalithLauncher/ZalithLauncher2',
    icon: Icons.rocket_launch,
  ),
  DownloadLink(
    title: 'FoldCraftLauncher',
    subtitle: 'لانشر جافا للجوال مفتوح المصدر - GitHub',
    url: 'https://github.com/FCL-Team/FoldCraftLauncher',
    icon: Icons.rocket_launch,
  ),
];

class DownloadsScreen extends StatelessWidget {
  const DownloadsScreen({super.key});

  Future<void> _open(BuildContext context, String url) async {
    try {
      await AndroidIntent(action: 'action_view', data: url).launch();
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('ما قدر يفتح الرابط')));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('التحميل والروابط')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          for (final l in kDownloadLinks)
            Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ListTile(
                contentPadding: const EdgeInsets.all(14),
                leading: CircleAvatar(
                  backgroundColor: kGreen,
                  child: Icon(l.icon, color: Colors.white),
                ),
                title: Text(l.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text(l.subtitle),
                trailing: const Icon(Icons.open_in_new, color: kGreen),
                onTap: () => _open(context, l.url),
              ),
            ),
        ],
      ),
    );
  }
}
