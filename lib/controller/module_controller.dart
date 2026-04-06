import 'package:edsurance_app/model_class/bot_model.dart';
import 'package:edsurance_app/model_class/module_list_model.dart';
import 'package:edsurance_app/service_class/module_list_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';

import '../animation/eddy_animation.dart';
import '../core/utils/network_handler.dart';
import '../model_class/banner_model.dart';
import '../model_class/complementary_model.dart';
import '../service_class/banner_service.dart';

class ModuleListController extends ChangeNotifier {
  List<ModuleListModel> _modules = [];
  List<ModuleListModel> _meeting = [];
  List<ModuleListModel> _seeAll = [];
  List<BannerModel> _banner = [];
  BotModel? _bot;
  List<ComplementaryListModel> _complementary = [];
  bool _noData = false;
  bool _noSeeAll = true;
  bool _noMeeting = true;
  bool _noModule = false;
  bool _noAll = false;

  final NetworkHandler _networkHandler = NetworkHandler();
  bool _hasFetchedData = false;
  bool _isConnected = true;
  bool _isLoading = true;

  List<ModuleListModel> get meeting => _meeting;
  bool get noData => _noData;
  bool get noSeeAll => _noSeeAll;
  List<ModuleListModel> get modules => _modules;
  List<ModuleListModel> get seeAll => _seeAll;
  List<BannerModel> get banner => _banner;
  List<ComplementaryListModel> get complementary => _complementary;
  bool get noMeeting => _noMeeting;
  bool get hasFetchedData => _hasFetchedData;
  bool get isConnected => _isConnected;
  bool get isLoading => _isLoading;
  BotModel? get bot => _bot;
  bool get noModule => _noModule;
  bool get noAll => _noAll;

  Future<void> fetchModuleList({int? page}) async {
    print('........modulelist');
    try {
      if (page != null) {
        _noMeeting = true;

        _modules = await ModuleService.moduleService();
        if (kDebugMode) {
          print('module data......$_modules');
        }
        if (_modules.isNotEmpty) {
          _noModule = false;
          _meeting =
              _modules
                  .where((value) => value.moduleType == 'Live Interaction')
                  .toList();
          _meeting.sort((a, b) => a.moduleName.compareTo(b.moduleName));
          _modules.sort((a, b) => a.moduleName.compareTo(b.moduleName));

          _modules =
              _modules
                  .where((value) => value.moduleType != 'Live Interaction')
                  .toList();
          _modules =
              _modules
                  .where((value) => _modules.indexOf(value) < page)
                  .toList();

          if (kDebugMode) {
            print('modules...........${_modules[0].moduleName}');
          }
          if (kDebugMode) {
            print('meeting...........${_meeting[0].moduleName}');
          }
        } else {
          _noData = false;
          _noModule = true;
        }
      } else {
        _seeAll = await ModuleService.moduleService();
        print(_seeAll.length);
        if (_seeAll.isEmpty) {
          _noAll = true;
        }
      }

      _hasFetchedData = true;
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchBannerList() async {
    print('.............banner');

    try {
      _banner = await BannerService.bannerService();

      print('.....................${banner[0].image}...........image');
      notifyListeners();
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
  }

  Future<void> fetchSearchModuleList(String data, searchFrom) async {
    try {
      if (searchFrom == 'module') {
        if (data == 'Live Interaction') {
          _noMeeting = false;
        } else if (data == 'Video') {
          _modules = await ModuleService.moduleSearchService(data);

          _modules =
              _modules.where((value) => value.moduleType == 'Video').toList();

          _modules.sort((a, b) => a.moduleName.compareTo(b.moduleName));
          _noMeeting = true;

          _noData = _modules.isEmpty;
        } else {
          _modules = await ModuleService.moduleSearchService(data);

          _modules.sort((a, b) => a.moduleName.compareTo(b.moduleName));
          _noMeeting = true;

          _noData = _modules.isEmpty;
        }
      } else {
        _seeAll = await ModuleService.moduleSearchService(data);
        if (_seeAll.isEmpty) {
          _noSeeAll = false;
        } else {
          _noSeeAll = true;
        }
      }

      notifyListeners();
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
  }

  Future<void> fetchComplementaryList() async {
    print('........fetchComplementaryList');
    try {
      _complementary = await ModuleService.complementaryService();

      if (_complementary.isNotEmpty) {

        notifyListeners();
      }
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
  }

  Future<void> initConnectivity(BuildContext context) async {
    _isConnected = await _networkHandler.checkInitialConnection();
    if (_isConnected) {
      await fetchBannerList();
      await fetchModuleList(page: 6);

      await fetchBot(context);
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
          await fetchBannerList();
          await fetchModuleList(page: 6);

          await fetchBot(context);
        }
      },
      shouldFetch: !_hasFetchedData,
    );
  }

  Future<void> fetchBot(BuildContext context) async {
    try {
      _bot = await ModuleService.botService();

      Future.delayed(
        Duration(seconds: 1),
        () => EddyOverlay.show(
          context,
          message:
              bot != null
                  ? '${_bot!.title}, ${bot!.description}'
                  : "EDSURANCE with Unlimited Educational Resources Everywhere,Anytime!",
        ),
      );
      notifyListeners();
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
  }

  void connectionCancel() {
    _networkHandler.cancel();
  }

  void clear() {
    _modules = [];

    notifyListeners();
  }
}
