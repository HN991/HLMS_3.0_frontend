class CoreUserGetUsersModel {
  final int id;
  final String username;
  final String firstname;
  final String lastname;
  final String fullname;
  final String email;
  final String department;
  final String institution;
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

  CoreUserGetUsersModel({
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
}
