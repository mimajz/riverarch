import 'package:material_ui/material_ui.dart';
import 'package:{{appName.snakeCase()}}/localization/translations.g.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(t.common.appName)),
      body: const Center(child: Text('Home')),
    );
  }
}
