import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../theme/theme_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});
  Future<void> openUrl(String url) async {
    final uri = Uri.parse(url);

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("Settings"), centerTitle: true),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            "Application",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 20),

          Card(
            child: SwitchListTile(
              value: themeProvider.isDarkMode,
              secondary: const Icon(Icons.dark_mode),
              title: const Text("Dark Mode"),
              subtitle: const Text("Enable or disable dark theme"),
              onChanged: (_) {
                themeProvider.toggleTheme();
              },
            ),
          ),

          const SizedBox(height: 25),

          const Text(
            "Information",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 15),

          Card(
            child: Column(
              children: const [
                ListTile(
                  leading: Icon(Icons.info_outline),
                  title: Text("Version"),
                  subtitle: Text("1.0.0"),
                ),
                Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.flutter_dash),
                  title: Text("Framework"),
                  subtitle: Text("Flutter"),
                ),
                Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.storage),
                  title: Text("Database"),
                  subtitle: Text("Hive"),
                ),
                Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.person),
                  title: Text("Developer"),
                  subtitle: Text("عبدالقوي السالمي"),
                ),
              ],
            ),
          ),

          const SizedBox(height: 25),

          const Text(
            "Links",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 15),

          Card(
            child: Column(
              children: [
                ListTile(
                  leading: const Icon(Icons.code),
                  title: const Text("GitHub"),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 18),
                  onTap: () {
                    openUrl("https://github.com/AbdulqawiDev");
                  },
                ),
                const Divider(height: 1),
                ListTile(
                  leading: const Icon(Icons.language),
                  title: const Text("Portfolio"),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 18),
                  onTap: () {
                    openUrl("https://abdulqawidev.github.io/portfolio/");
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 30),

          FilledButton.icon(
            onPressed: () {
              Share.share('''
🚀 DevVault

A Flutter application for managing software projects.

Developer:
عبدالقوي السالمي

GitHub:
https://github.com/AbdulqawiDev

Portfolio:
https://abdulqawidev.github.io/portfolio/
''');
            },
            icon: const Icon(Icons.share),
            label: const Text("Share DevVault"),
          ),

          const SizedBox(height: 40),
          Center(
            child: Column(
              children: const [
                Icon(Icons.flutter_dash, size: 50, color: Colors.blue),

                SizedBox(height: 12),

                Text(
                  "DevVault",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),

                SizedBox(height: 6),

                Text("Version 1.0.0", style: TextStyle(color: Colors.grey)),

                SizedBox(height: 10),

                Text(
                  "Made with Flutter ❤️",
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
