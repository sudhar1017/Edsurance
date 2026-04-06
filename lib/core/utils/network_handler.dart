import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';

class NetworkHandler {
  late final StreamSubscription<List<ConnectivityResult>> _subscription;

  Future<bool> checkInitialConnection() async {
    final result = await Connectivity().checkConnectivity();
    return result.any((r) => r != ConnectivityResult.none);
  }

  void listenToConnectivity({
    required void Function() onConnected,
    required bool shouldFetch,
  }) {
    _subscription = Connectivity().onConnectivityChanged.listen((resultList) {
      final isConnected = resultList.any((r) => r != ConnectivityResult.none);
      if (isConnected && shouldFetch) {
        onConnected();
      }
    });
  }

  void cancel() {
    _subscription.cancel();
  }
}
