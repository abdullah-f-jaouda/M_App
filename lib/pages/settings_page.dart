import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/settings_provider.dart';
import '../providers/user_provider.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});
  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    return Scaffold(
      appBar: AppBar(title: Text('settings'.tr())),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'preferences'.tr(),
            style: Theme.of(context).textTheme.titleLarge
                ?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 12),
          Card(
            child: SwitchListTile(
              secondary: const Icon(Icons.dark_mode_outlined),
              title: Text('dark_mode'.tr()),
              value: settings.darkMode,
              onChanged: settings.setDarkMode,
            ),
          ),
          const SizedBox(height: 20),
          Text('language'.tr(), style: Theme.of(context).textTheme.titleLarge),
          Card(
            child: RadioGroup<String>(
              groupValue: settings.locale.languageCode,
              onChanged: (value) async {
                if (value == null) {
                  return;
                }
                final locale = Locale(value);
                settings.setLocale(locale);
                await context.setLocale(locale);
              },
              child: const Column(
                children: [
                  RadioListTile<String>(value: 'en', title: Text('English')),
                  RadioListTile<String>(value: 'ar', title: Text('العربية')),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Card(
            child: ListTile(
              leading: const Icon(Icons.logout),
              title: Text('logout'.tr()),
              onTap: () async {
                final auth = context.read<UserProvider>();
                await auth.logout();
                if (context.mounted && auth.user == null) {
                  Navigator.of(context).popUntil((route) => route.isFirst);
                }
              },
            ),
          ),
        ],
      ),
    );
  }
}
