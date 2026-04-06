import 'package:flutter/foundation.dart';
import '../model_class/country_model.dart';
import '../service_class/board_service.dart';
import '../service_class/information_service.dart';
import '../shared_preference/shared_preference.dart';

class InformationController extends ChangeNotifier {
  bool _isInfo = false;
  String? _name;
  List<dynamic> _institutionList = [];
  List<CountryModel> _countryList = [];
  List<CountryModel> _stateList = [];
  List<CountryModel> _districtList = [];
  List<CountryModel> _cityList = [];
  List<dynamic> _classList = [];
  List<BoardService> _institutionBoardList = [];

  bool get isInfo => _isInfo;
  String? get name => _name;

  List<dynamic> get institutionList => _institutionList;

  List<CountryModel> get countryList => _countryList;

  List<CountryModel> get stateList => _stateList;

  List<CountryModel> get districtList => _districtList;

  List<CountryModel> get cityList => _cityList;

  List<BoardService> get institutionBoardList => _institutionBoardList;

  List<dynamic> get classList => _classList;

  Future<void> fetchInformation() async {
    try {
      _institutionList = await InformationService.institution();
      _countryList = await InformationService.country();

      _institutionBoardList = await InformationService.institutionBoard();

      _classList = await InformationService.classList();

      print('$_institutionList.......instituion list');
      print('$_countryList.......country list');
      print('$_institutionBoardList.......institution board list');
      print('$_classList.......classList list');
      if (_institutionList.isNotEmpty ||
          _countryList.isNotEmpty ||
          _institutionBoardList.isNotEmpty) {
        _isInfo = true;
        notifyListeners();
      }
    } catch (e) {
      if (kDebugMode) {
        print(
          '$e...............................................................',
        );
      }
    }
  }

  Future<void> fetchState(String name) async {
    try {
      final countryId =
          _countryList.where((element) => element.name == name).toList();
      if (countryId.isNotEmpty) {
        print('${countryId[0].id}...........countryid');
      }
      _stateList = await InformationService.state(countryId[0].id);
      print('$_stateList..........state');

      if (_stateList.isNotEmpty) {
        notifyListeners();
      }
    } catch (e) {
      print(e.toString());
    }
  }

  Future<void> fetchDistrict(String name) async {
    try {
      final stateId =
          _stateList.where((element) => element.name == name).toList();
      _districtList = await InformationService.district(stateId[0].id);
      print('$_districtList....district');
      if (_districtList.isNotEmpty) {
        _cityList = [];
        notifyListeners();
      }
    } catch (e) {
      print('$_districtList................district');
      print(e.toString());
    }
  }

  Future<void> fetchCity(String name) async {
    try {
      print(name);
      final districtId =
          _districtList.where((element) => element.name == name).toList();
      _cityList = await InformationService.city(districtId[0].id);
      print('$_cityList..........city');
      if (_cityList.isNotEmpty) {
        notifyListeners();
      }
    } catch (e) {
      print(e.toString());
    }
  }

  Future<void> userName(String name) async {
    await UserPreferences.saveUserName(userName: name);
    _name = name;
    notifyListeners();
  }

  void clear() {
    _isInfo = false;
    _name = null;
  }
}
