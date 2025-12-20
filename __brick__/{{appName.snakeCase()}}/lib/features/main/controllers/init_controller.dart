import 'package:{{appName.snakeCase()}}/features/main/controllers/init_state.dart';
// import 'package:{{appName.snakeCase()}}/features/notifications/services/notification_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'init_controller.g.dart';

@riverpod
class InitController extends _$InitController {
  @override
  FutureOr<InitState> build() async {
    // final profile = await ref.watch(profileRepositoryProvider).getProfile();
    // final notificationService = ref.watch(notificationServiceProvider);
    // await notificationService.initialize();
    // return InitState(hasProfile: profile != null);
    return const InitState(hasProfile: false);
  }
}
