import '../../model_class/profile_edit_model.dart';
import '../../service_class/profile_edit_service.dart';
import '../../shared_preference/shared_preference.dart';

class StudentProfile {
  static StudentProfileModel? _studentProfile;
  static bool _isProfileLoaded = false;
  static String _firstName = '';
  static String _lastName = '';
  static String? _number;
  static StudentProfileModel? get studentProfile => _studentProfile;
  static bool get isProfileLoaded => _isProfileLoaded;
  static String get firstName => _firstName;
  static String get lastName => _lastName;
  static String? get number => _number;

  static Future<void> fetchStudentProfile() async {
    try {
      _studentProfile = await ProfileService.profileEdit();
      print('${studentProfile!.institutionSection}....................section');
      print('${studentProfile!.institutionClass}....................class');
      _isProfileLoaded = true;
    } catch (e) {
      print(e);
    }
  }

  static void fetchName({required String name, String? last}) {
    _firstName = name;
    _lastName = last ?? "";
  }

  static void fetchNumber({required String number}) {
    UserPreferences.phoneNumber(number);
    _number = number;
  }

  static void clear() {
    _studentProfile = null;
    _isProfileLoaded = false;
  }
}
