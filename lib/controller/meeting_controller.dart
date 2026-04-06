import 'package:edsurance_app/service_class/meeting_service.dart';
import 'package:flutter/foundation.dart';

import '../model_class/meeting_model.dart';

class MeetingController extends ChangeNotifier {
  List<MeetingListModel> _meeting = [];
  bool _isMeeting = false;

  List<MeetingListModel> get meeting => _meeting;
  bool get isMeeting => _isMeeting;
  Future<void> fetchMeetingList(String name, type) async {
    try {
      _meeting = await MeetingService.meetingService(name, type);

      print('$_meeting.........meeting');

      if(_meeting.isNotEmpty){
        _isMeeting = true;
      }else{
        _isMeeting = false;
      }

      notifyListeners();
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    }
  }

  void clear() {
    _meeting = [];
    notifyListeners();
  }
}
