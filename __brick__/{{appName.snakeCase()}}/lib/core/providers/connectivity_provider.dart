import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:{{appName.snakeCase()}}/core/services/connectivity_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'connectivity_provider.g.dart';

@Riverpod(keepAlive: true)
Stream<ConnectivityStatus> connectivityStatus(Ref ref) {
  return ConnectivityService.connectivityStream;
}
