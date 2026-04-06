import 'package:edsurance_app/model_class/topic_list_model.dart';
import 'package:flutter/foundation.dart';

import '../model_class/complementary_singlelist_model.dart';
import '../service_class/topic_list_service.dart';

class TopicController extends ChangeNotifier {
  List<TopicListModel> _topicList = [];

  List<ComplementaryTopicModel> _complimentaryTopicList = [];

  List<TopicListModel> _searchTopicList = [];

  bool _isTopic = true;
  bool _isData = true;
  bool _isSearch = false;

  List<TopicListModel> get topicList => _topicList;
  List<ComplementaryTopicModel> get complementaryTopicList =>
      _complimentaryTopicList;
  List<TopicListModel> get searchTopicList => _searchTopicList;
  bool get isTopic => _isTopic;
  bool get isData => _isData;
  bool get isSearch => _isSearch;

  Future<void> fetchTopicList({
    required String name,
     String? type,
    String? complementary,
  }) async {
    _isSearch = false;
    try {
      if (complementary == null) {
        _isTopic = true;

        _topicList = await TopicListService.topicList(name);
        if (_topicList.isNotEmpty) {
          _isData = true;
        } else {
          _isData = false;
        }
      } else {
        _isTopic = false;

        _complimentaryTopicList = await TopicListService.complementaryTopicList(
          name,
          type!,
        );

        if (_complimentaryTopicList.isNotEmpty) {
          _isData = true;
        } else {
          _isData = false;
        }
      }

      notifyListeners();
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
  }

  void searchTopic(String search) {
    _searchTopicList =
        _topicList
            .where(
              (element) => element.topicTitle.toLowerCase().contains(
                search.toLowerCase(),
              ),
            )
            .toList();
    if (_searchTopicList.isEmpty) {
      _isSearch = true;
    } else {
      _isSearch = false;
    }
    notifyListeners();
  }

  void searchClear() {
    _searchTopicList = [];
    _isSearch = false;
    notifyListeners();
  }

  void clear() {
    _topicList = [];
    _isData = true;
    notifyListeners();
  }
}
