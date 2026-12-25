import 'package:material_ui/material_ui.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:{{appName.snakeCase()}}/config/app_router_routes.dart';
import 'package:{{appName.snakeCase()}}/core/extensions/context_extensions.dart';
import 'package:{{appName.snakeCase()}}/features/main/controllers/init_controller.dart';

class InitScreen extends ConsumerWidget {
  const InitScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDarkMode = context.isDark;

    ref.listen(initControllerProvider, (previous, next) {
      if (!next.hasValue || next.value == null) return;

      // if (next.value!.hasProfile) {
      const MainTabRoute().go(context);
      // } else {
      //   const OnboardingRoute().go(context);
      // }
    });

    // return Image.asset(
    //   isDarkMode
    //       ? Assets.assetsSplashSplashDark
    //       : Assets.assetsSplashSplashLight,
    //   fit: BoxFit.fill,
    // );
    return const Center(child: CircularProgressIndicator());
  }
}
