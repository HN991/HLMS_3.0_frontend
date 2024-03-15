class UserModel {
  final int id;
  final String username;
  final String? firstname;
  final String? lastname;
  final String fullname;
  final String email;
  final String department;
  final String? institution;
  final int firstaccess;
  final int lastaccess;
  final String auth;
  final bool suspended;
  final bool confirmed;
  final String lang;
  final String theme;
  final String timezone;
  final int mailformat;
  final String description;
  final int descriptionformat;
  final String profileimageurlsmall;
  final String profileimageurl;
  // final List<PreferenceModel> preferences;

  UserModel({
    required this.id,
    required this.username,
    required this.firstname,
    required this.lastname,
    required this.fullname,
    required this.email,
    required this.department,
    required this.institution,
    required this.firstaccess,
    required this.lastaccess,
    required this.auth,
    required this.suspended,
    required this.confirmed,
    required this.lang,
    required this.theme,
    required this.timezone,
    required this.mailformat,
    required this.description,
    required this.descriptionformat,
    required this.profileimageurlsmall,
    required this.profileimageurl,
    // required this.preferences,
  });

  UserModel.fromJSon(Map<String, dynamic> json)
      : id = json['id'] as int,
        username = json['username'],
        firstname = json['firstname'],
        lastname = json['lastname'],
        fullname = json['fullname'],
        email = json['email'],
        department = json['department'],
        institution = json['institution'],
        firstaccess = json['firstaccess'],
        lastaccess = json['lastaccess'],
        auth = json['auth'],
        suspended = json['suspended'],
        confirmed = json['confirmed'],
        lang = json['lang'],
        theme = json['theme'],
        timezone = json['timezone'],
        mailformat = json['mailformat'],
        description = json['description'],
        descriptionformat = json['descriptionformat'],
        profileimageurlsmall = json['profileimageurlsmall'],
        profileimageurl = json['profileimageurl'];

  // Named constructor
  UserModel.fromUserModel(UserModel userModel)
      : id = userModel.id,
        username = userModel.username,
        firstname = userModel.firstname,
        lastname = userModel.lastname,
        fullname = userModel.fullname,
        email = userModel.email,
        department = userModel.department,
        institution = userModel.institution,
        firstaccess = userModel.firstaccess,
        lastaccess = userModel.lastaccess,
        auth = userModel.auth,
        suspended = userModel.suspended,
        confirmed = userModel.confirmed,
        lang = userModel.lang,
        theme = userModel.theme,
        timezone = userModel.timezone,
        mailformat = userModel.mailformat,
        description = userModel.description,
        descriptionformat = userModel.descriptionformat,
        profileimageurlsmall = userModel.profileimageurlsmall,
        profileimageurl = userModel.profileimageurl;
  // preferences
}

class CoreUserGetUsersModel extends UserModel {
  CoreUserGetUsersModel(UserModel userModel) : super.fromUserModel(userModel);
}

class CoreUserGetCourseUserProfilesUserlistModel extends UserModel {
  final List<dynamic> roles;
  // final List<Enrolledcourse> enrolledcourses;
  CoreUserGetCourseUserProfilesUserlistModel({
    required this.roles,
    // required this.enrolledcourses,
    required UserModel userModel,
  }) : super.fromUserModel(userModel);
}
