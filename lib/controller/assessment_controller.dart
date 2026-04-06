import 'package:edsurance_app/model_class/module_list_model.dart';
import 'package:flutter/foundation.dart';
import '../core/utils/network_handler.dart';
import '../model_class/assessment_model.dart';
import '../service_class/assessment_service.dart';
import '../service_class/module_list_service.dart';
import '../shared_preference/shared_preference.dart';

class AssessmentController extends ChangeNotifier {
  List<AssessmentModel> _assessmentContent = [];
  List<String> _id = [];
  bool _isAssessment = false;
  List<ModuleListModel> _assessmentList = [];
  final NetworkHandler _networkHandler = NetworkHandler();
  bool _hasFetchedData = false;
  bool _isConnected = true;
  bool _isLoading = true;
  bool _isCompleted = false;

  String get completedKey => 'completed_assessments_${UserPreferences.email}';
  List<AssessmentModel> get assessmentContent => _assessmentContent;
  List<String> get id => _id;
  List<ModuleListModel> get assessmentList => _assessmentList;
  bool get isAssessment => _isAssessment;
  bool get hasFetchedData => _hasFetchedData;
  bool get isConnected => _isConnected;
  bool get isLoading => _isLoading;
  bool get isCompleted => _isCompleted;

  AssessmentController() {
    initConnectivity();
  }

  Future<void> assessmentContentList(String topicName, moduleName) async {
    try {
      _assessmentContent = await AssessmentService.assessmentService(topicName);

      _assessmentContent =
          _assessmentContent
              .where((value) => value.moduleName == moduleName)
              .toList();
      if (_assessmentContent.isNotEmpty &&
          _assessmentContent[0].result.isNotEmpty &&
          _assessmentContent[0].result.contains(_assessmentContent[0].id)) {
        completed();
        print(_assessmentContent);
      } else {
        _isAssessment = true;
      }
      notifyListeners();
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
  }

  Future<void> fetchAssessmentList() async {
    try {
      _assessmentList = await ModuleService.moduleService();
      if (_assessmentList.isNotEmpty) {
        _assessmentList =
            _assessmentList
                .where((value) => value.moduleType == 'Assessment')
                .toList();
        _assessmentList.sort((a, b) => a.moduleName.compareTo(b.moduleName));
      }
      if (kDebugMode) {
        print(_assessmentList);
      }
      _hasFetchedData = true;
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

  Future<void> initConnectivity() async {
    _isConnected = await _networkHandler.checkInitialConnection();
    if (_isConnected) {
      await fetchAssessmentList();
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
          await fetchAssessmentList();
        }
      },
      shouldFetch: !_hasFetchedData,
    );
  }

  void completed() {
    _isCompleted = true;
    notifyListeners();
  }

  void connectionCancel() {
    _networkHandler.cancel();
  }

  void clear() {
    _assessmentContent = [];
    _isAssessment = false;
    _isCompleted = false;
    notifyListeners();
  }
}
