import 'package:edsurance_app/model_class/alert_model.dart';
import 'package:edsurance_app/model_class/module_list_model.dart';
import 'package:edsurance_app/service_class/alert_service.dart';
import 'package:edsurance_app/service_class/meeting_service.dart';
import 'package:flutter/foundation.dart';

import '../core/utils/network_handler.dart';
import '../model_class/meeting_model.dart';
import '../service_class/module_list_service.dart';


class AlertController extends ChangeNotifier {
  List<AlertModel> _alert = [];
  List<ModuleListModel> _alertModules = [];
  final NetworkHandler _networkHandler = NetworkHandler();
  bool _hasFetchedData = false;
  bool _isConnected = true;
  bool _isLoading = true;
  bool _isAlert = false;

  List<ModuleListModel> get alertModules => _alertModules;
  List<AlertModel> get alert => _alert;
  bool get hasFetchedData => _hasFetchedData;
  bool get isConnected => _isConnected;
  bool get isLoading => _isLoading;
  bool get isAlert => _isAlert;

  Future<void> fetchAlert() async {
    try {
      final modules = await ModuleService.moduleService();
      if (modules.isNotEmpty) {
        print(modules);
        _alertModules =
            modules.where((value) => value.moduleType == 'Alert').toList();
        if (kDebugMode) {
          print('alertmodules...........$_alertModules');
        }

        if (kDebugMode) {
          print('modules...........${modules[0].moduleName}');
        }
      }

      _hasFetchedData = true;

      if (kDebugMode) {
        print(modules);
      }
      notifyListeners();
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    } finally {
      _isLoading = false;
      print('module notify......');
      notifyListeners();
    }
  }

  Future<void> fetchAlertList(String name, type) async {
    try {
      _alert = await AlertService.alertService(name, type);
      if (_alert.isNotEmpty) {
        _isAlert = true;
      } else {
        _isAlert = false;
      }
      if (kDebugMode) {
        print(_alert);
      }
      notifyListeners();
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
  }

  void clear() {
    _alert = [];
    notifyListeners();
  }

  Future<void> initConnectivity() async {
    _isConnected = await _networkHandler.checkInitialConnection();
    if (_isConnected) {
      await fetchAlert();
    } else {
      _isConnected = false;
      notifyListeners();
    }

    _networkHandler.listenToConnectivity(
      onConnected: () async {
        if (!_hasFetchedData) {
          _isConnected = true;
          _isLoading = true;
          notifyListeners();
          await fetchAlert();
        }
      },
      shouldFetch: !_hasFetchedData,
    );
  }

  void connectionCancel() {
    _networkHandler.cancel();
  }
}
