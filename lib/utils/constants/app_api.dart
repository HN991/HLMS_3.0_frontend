import 'package:hslms/common/config/app_packages.dart' show SessionProvider;

class AppApi {
  // Base URL
  static const String baseUrl = 'https://hslmsnew.headstartcloud.com';

  // Token
  static const String token = '0461c4f8dd1f94f353a77e03fd21bbb3';
  //SessionProvider sessionProvider =SessionProvider();
  //static String token = sessionProvider.getToken().toString();

 // static String userId = sessionProvider.getuserId().toString();

  // API endpoints
  // User related
  static String coreUserGetUsers =
      'core_user_get_users&criteria[0][key]=id&criteria[0][value]=2';

  static const String coreUserGetCourseUserProfilesUserlist =
      'core_user_get_course_user_profiles&userlist[0][userid]=2&userlist[0][courseid]=2';

  // Full URL
  static String getFullUrl(String endpoint) {
    return '$baseUrl/webservice/rest/server.php?wstoken=$token&moodlewsrestformat=json&wsfunction=$endpoint';
  }
}
