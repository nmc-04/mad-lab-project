import 'package:flutter/material.dart';
import '../../core/constants/strings.dart';
import '../../services/local_storage_service.dart';
import '../../main.dart'; // To access themeNotifier

/// Simple Settings screen
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  late bool _soundEnabled;
  late bool _darkMode;

  @override
  void initState() {
    super.initState();
    _soundEnabled = LocalStorageService.getSoundEnabled();
    _darkMode = LocalStorageService.getDarkMode();
  }

  void _toggleSound(bool value) async {
    setState(() => _soundEnabled = value);
    await LocalStorageService.setSoundEnabled(value);
  }

  void _toggleDarkMode(bool value) async {
    setState(() => _darkMode = value);
    await LocalStorageService.setDarkMode(value);
    themeNotifier.value = value ? ThemeMode.dark : ThemeMode.light;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'General',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Card(
              child: SwitchListTile(
                title: const Text(AppStrings.sound),
                value: _soundEnabled,
                onChanged: _toggleSound,
                secondary: Icon(_soundEnabled ? Icons.volume_up : Icons.volume_off),
              ),
            ),
            const SizedBox(height: 8),
            Card(
              child: SwitchListTile(
                title: const Text(AppStrings.darkMode),
                value: _darkMode,
                onChanged: _toggleDarkMode,
                secondary: const Icon(Icons.dark_mode),
              ),
            ),
            const SizedBox(height: 32),
            const Text(
              'About',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Icon(
                      Icons.sports_esports,
                      color: Theme.of(context).primaryColor,
                      size: 40,
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      AppStrings.appName,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      AppStrings.aboutText,
                      textAlign: TextAlign.center,
                      style: TextStyle(height: 1.5),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
