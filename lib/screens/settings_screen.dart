import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/theme_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Provider.of<ThemeProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('App Theme'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Theme', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SwitchListTile(
              activeThumbColor: Colors.black,
              activeTrackColor: Colors.teal,
              inactiveThumbColor: Colors.teal,
              inactiveTrackColor: Colors.black,
              title: const Text('Dark mode'),
              value: theme.isDark,
              onChanged: (v) => theme.toggleTheme(v),
            ),
            ListTile(
              title: Center(
                  child: const Text(
                'Use system theme',
                style: TextStyle(color: Colors.teal, fontSize: 20, fontWeight: FontWeight.bold),
              )),
              onTap: () => theme.setSystem(),
            )
          ],
        ),
      ),
    );
  }
}
