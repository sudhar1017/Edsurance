import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';

import '../model_class/notification_model.dart';
import '../service_class/notification_service.dart';
import '../shared_preference/shared_preference.dart';

class NotificationController extends ChangeNotifier {
  List<NotificationModel> _notification = [];
  List<NotificationModel> _today = [];
  List<NotificationModel> _previous = [];

  bool _isNotification = false;
  bool _notificationView = false;
  bool _isToday = true;
  bool _isClick = false;

  List<NotificationModel> get today => _today;
  List<NotificationModel> get previous => _previous;

  List<NotificationModel> get notification => _notification;
  bool get isNotification => _isNotification;
  bool get notificationView => _notificationView;
  bool get isToday => _isToday;
  bool get isClick => _isClick;

  DateTime fetchDate(NotificationModel date) {
    print(date.date);
    DateTime responseOnly;
    if (date.date.contains('-')) {
      final responseDate = DateFormat('dd-MM-yy').parse(date.date);
      responseOnly = DateTime(
        responseDate.year,
        responseDate.month,
        responseDate.day,
      );
    } else {
      final responseDate = DateFormat('dd/MM/yy').parse(date.date);
      responseOnly = DateTime(
        responseDate.year,
        responseDate.month,
        responseDate.day,
      );
    }

    return responseOnly;
  }

  Future<void> fetchNotification() async {
    try {
      _notification = await NotificationService.notificationService();
      final value = await NotificationService.notificationSupportService();
      if (value.isNotEmpty) {
        _notification.addAll(value);
      }
      print('${_notification.length}.........length');
      print(
        '${await UserPreferences.checkNotificationCount()}......checklength',
      );
      if (_notification.length >
          await UserPreferences.checkNotificationCount()) {
        await UserPreferences.saveNotificationCount(_notification.length);
        _notificationView = true;
        await UserPreferences.saveNotificationState(true);
        _isClick = await UserPreferences.checkNotificationStatus();
        notifyListeners();
      } else {
        _isClick = await UserPreferences.checkNotificationStatus();
        if (_isClick && _notification.length > 0) {
          _notificationView = true;
          _isClick = true;
        } else {
          _notificationView = false;
          _isClick = false;
        }
        notifyListeners();
      }
      if (_notification.isNotEmpty) {
        final today = DateTime.now();
        final todayOnly = DateTime(today.year, today.month, today.day);

        _today =
            _notification.where((value) {
              final responseOnly = fetchDate(value);
              return responseOnly == todayOnly;
            }).toList();
        if (_today.isNotEmpty) {
          _isToday = true;
        } else {
          _isToday = false;
        }
        print(_today.length);

        _previous =
            _notification.where((value) {
              final responseOnly = fetchDate(value);
              return responseOnly != todayOnly;
            }).toList();
        print(_previous[0].date);
        print(DateTime(today.day, today.month, today.year));
        print(_notification);

        notifyListeners();
      } else {
        _isNotification = true;
        notifyListeners();
      }
    } catch (e) {
      print('$e..................error');
    }
  }
}
