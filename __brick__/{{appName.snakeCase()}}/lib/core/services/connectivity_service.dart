import 'dart:io';
import 'package:{{appName.snakeCase()}}/config/config.dart';

/// Service for checking network connectivity status
class ConnectivityService {
  /// Check if device has internet connectivity
  static Future<bool> hasInternetConnection() async {
    try {
      // Try to reach a reliable host to confirm actual internet access
      final result = await InternetAddress.lookup(Config.connectivityCheckUrl);
      return result.isNotEmpty && result[0].rawAddress.isNotEmpty;
    } catch (e) {
      return false;
    }
  }

  /// Check if device is connected to WiFi
  static Future<bool> isConnectedToWifi() async {
    // For now, just check if we have internet access
    // In a real app, you might want to use connectivity_plus package
    return hasInternetConnection();
  }

  /// Check if device is connected to mobile data
  static Future<bool> isConnectedToMobile() async {
    // For now, just check if we have internet access
    return hasInternetConnection();
  }

  /// Get current connectivity status as a simple enum
  static Future<ConnectivityStatus> getConnectivityStatus() async {
    final hasInternet = await hasInternetConnection();
    return hasInternet
        ? ConnectivityStatus.connected
        : ConnectivityStatus.disconnected;
  }

  /// Stream of connectivity changes (simplified)
  static Stream<ConnectivityStatus> get connectivityStream async* {
    while (true) {
      yield await getConnectivityStatus();
      await Future<void>.delayed(const Duration(seconds: 5));
    }
  }
}

/// Simple connectivity status enum
enum ConnectivityStatus { connected, disconnected }
