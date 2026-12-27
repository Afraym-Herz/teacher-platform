import 'package:connectivity_plus/connectivity_plus.dart';

/// Tracks live internet availability. The app has no offline mode.
class ConnectivityService {
  ConnectivityService({Connectivity? connectivity})
      : _connectivity = connectivity ?? Connectivity();

  final Connectivity _connectivity;

  Stream<bool> watchIsOnline() => _connectivity.onConnectivityChanged
      .map((results) => _hasConnection(results))
      .distinct();

  Future<bool> isOnline() async {
    final results = await _connectivity.checkConnectivity();
    return _hasConnection(results);
  }

  bool _hasConnection(List<ConnectivityResult> results) =>
      results.any((result) => result != ConnectivityResult.none);
}

