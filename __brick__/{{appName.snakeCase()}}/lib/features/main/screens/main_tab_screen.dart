import 'dart:ui';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:{{appName.snakeCase()}}/core/extensions/context_extensions.dart';
import 'package:{{appName.snakeCase()}}/features/home/screens/home_screen.dart';
import 'package:{{appName.snakeCase()}}/features/settings/screens/settings_screen.dart';
import 'package:{{appName.snakeCase()}}/localization/translations.g.dart';

enum NavigationTab { home, settings }

class MainTabScreen extends HookWidget {
  const MainTabScreen({this.tab = NavigationTab.home, super.key});

  final NavigationTab tab;

  static const routeName = 'main';

  static const Map<NavigationTab, Widget> _pages = {
    NavigationTab.home: HomeScreen(),
    NavigationTab.settings: SettingsScreen(),
  };

  Color _getPageColor(BuildContext context, NavigationTab tab) {
    return switch (tab) {
      NavigationTab.home => context.colorScheme.primary,
      NavigationTab.settings => context.colorScheme.secondary,
    };
  }

  int _getTitleLenght(BuildContext context, NavigationTab tab) {
    return switch (tab) {
      NavigationTab.home => t.navigation.tabs.home.length,
      NavigationTab.settings => t.navigation.tabs.settings.length,
    };
  }

  @override
  Widget build(BuildContext context) {
    final currentTab = useState(tab);

    return Scaffold(
      extendBody: true,
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(left: 24, right: 24),
          child: ClipRRect(
            borderRadius: const BorderRadius.all(Radius.circular(30)),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
              child: Container(
                padding: EdgeInsets.zero,
                decoration: BoxDecoration(
                  color: context.colorScheme.surfaceContainer.withValues(
                    alpha: 0.8,
                  ),
                  border: Border.all(
                    color: context.colorScheme.onSurface.withValues(alpha: 0.1),
                  ),
                  borderRadius: const BorderRadius.all(Radius.circular(30)),
                ),

                child: NavigationBar(
                  backgroundColor: Colors.transparent,
                  shadowColor: Colors.transparent,
                  selectedIndex: currentTab.value.index,
                  onDestinationSelected: (int index) {
                    currentTab.value = NavigationTab.values[index];
                  },
                  labelTextStyle: WidgetStateProperty.fromMap({
                    WidgetState.selected: TextStyle(
                      color: _getPageColor(context, currentTab.value),
                      fontSize: _getTitleLenght(context, currentTab.value) > 10
                          ? 12
                          : 14,
                    ),
                  }),
                  labelBehavior:
                      NavigationDestinationLabelBehavior.onlyShowSelected,
                  destinations: [
                    NavigationDestination(
                      icon: Icon(
                        Icons.home_outlined,
                        color: currentTab.value == NavigationTab.home
                            ? _getPageColor(context, currentTab.value)
                            : null,
                      ),
                      selectedIcon: Icon(
                        Icons.home,
                        color: _getPageColor(context, currentTab.value),
                      ),
                      label: t.navigation.tabs.home,
                    ),
                    NavigationDestination(
                      icon: Icon(
                        Icons.settings_outlined,
                        color: currentTab.value == NavigationTab.settings
                            ? _getPageColor(context, currentTab.value)
                            : null,
                      ),
                      selectedIcon: Icon(
                        Icons.settings,
                        color: _getPageColor(context, currentTab.value),
                      ),
                      label: t.navigation.tabs.settings,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
      body: _pages[currentTab.value],
    );
  }
}
