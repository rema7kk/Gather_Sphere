import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';

class NetworkInfoService {
  /// Singleton instance of NetworkInfo.
  static final NetworkInfoService _instance = NetworkInfoService._internal();

  /// Singleton instance of Connectivity.
  final Connectivity _connectivity = Connectivity();

  /// Private constructor for singleton pattern.
  NetworkInfoService._internal();

  /// Factory constructor to return the same instance.
  factory NetworkInfoService() => _instance;

  /// Checks if the device is connected to any network (WiFi, Mobile, Ethernet).
  Future<bool> get isConnected async {
    final connectivityResults = await _connectivity.checkConnectivity();
    return connectivityResults.contains(ConnectivityResult.wifi) || connectivityResults.contains(ConnectivityResult.mobile);
  }

  /// A stream to listen for changes in connectivity status.
  Stream<List<ConnectivityResult>> get connectivityStream =>
      _connectivity.onConnectivityChanged;

  /// A stream to provide a boolean for internet connection status.
  Stream<bool> get connectionStatusStream => _connectivity.onConnectivityChanged
      .map((result) =>
          result.contains(ConnectivityResult.wifi) ||
          result.contains(ConnectivityResult.mobile) ||
          result.contains(ConnectivityResult.ethernet))
      .distinct();
}
