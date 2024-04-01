class UserModel {
  final int id;
  final String username;
  final String fullname;
  final String email;
  final String department;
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
  final String city;
  final String country;
  final String profileimageurlsmall;
  final String profileimageurl;
  // final List<PreferenceModel> preferences;
  // final List<Role>? roles; // Optional
  final List<Enrolledcourse>? enrolledcourses; // Optional

  UserModel({
    required this.id,
    required this.username,
    required this.fullname,
    required this.email,
    required this.department,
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
    required this.city,
    required this.country,
    required this.profileimageurlsmall,
    required this.profileimageurl,
    this.enrolledcourses,
  });

  UserModel.fromJson(Map<String, dynamic> json)
      : id = json['id'] as int,
        username = json['username'],
        fullname = json['fullname'],
        email = json['email'],
        department = json['department'],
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
        city = json['city'],
        country = json['country'],
        profileimageurlsmall = json['profileimageurlsmall'],
        profileimageurl = json['profileimageurl'],
        enrolledcourses = (json['enrolledcourses'] as List<dynamic>?)
            ?.map((enrolledcourse) => Enrolledcourse(
                  id: enrolledcourse['id'] as int,
                  fullname: enrolledcourse['fullname'],
                  shortname: enrolledcourse['shortname'],
                ))
            .toList();
}

class Enrolledcourse {
  final int id;
  final String fullname;
  final String shortname;

  Enrolledcourse({
    required this.id,
    required this.fullname,
    required this.shortname,
  });
}
