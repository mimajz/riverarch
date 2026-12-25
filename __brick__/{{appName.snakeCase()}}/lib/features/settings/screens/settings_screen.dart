import 'package:material_ui/material_ui.dart';
import 'package:{{appName.snakeCase()}}/localization/translations.g.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(t.navigation.tabs.settings)),
      body: const Center(child: Text('Settings')),
    );
  }
}
