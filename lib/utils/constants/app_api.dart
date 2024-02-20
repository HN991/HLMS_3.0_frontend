class AppApi {
  // Base URL
  static const String baseUrl = 'https://hslmsnew.headstartcloud.com';

  // Token
  static const String token = '0461c4f8dd1f94f353a77e03fd21bbb3';

  // API endpoints
  static const String coreUserGetUsers =
      'core_user_get_users&criteria[0][key]=id&criteria[0][value]=2';

  static const String coreCourseGetCoursesByField =
      'core_course_get_courses_by_field&value=1';

  // Full URL
  static String getFullUrl(String endpoint) {
    return '$baseUrl/webservice/rest/server.php?wstoken=$token&moodlewsrestformat=json&wsfunction=$endpoint';
  }
}
